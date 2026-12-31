<#
  Reads coverage reports and shows line coverage per file.
  Formats: Cobertura XML, JaCoCo XML, LCOV (*.info), Go coverprofile (*.out).
  Multiple reports are merged: a line counts as covered if it ran in any of them.
  Read-only; writes JSON if -OutFile is given. Messages are ASCII for PowerShell 5.1.

  ./coverage.ps1 -Path C:\temp\r0 -Include "*Orders.Core*" -OutFile C:\temp\baseline.json
  ./coverage.ps1 -Path C:\temp\r1 -Include "*Orders.Core*" -Baseline C:\temp\baseline.json
#>
param(
    [Parameter(Mandatory = $true)][string]$Path,
    [string[]]$Include = @(),
    [string[]]$Exclude = @(),
    [int]$Top = 20,
    [string]$Baseline,
    [string]$OutFile
)

$ErrorActionPreference = 'Stop'
$files = @{}

function Add-Line([string]$File, [int]$Number, [bool]$Hit) {
    $name = $File.Replace('\', '/')
    if (-not $script:files.ContainsKey($name)) { $script:files[$name] = @{} }
    $lines = $script:files[$name]
    if ($Hit -or -not $lines.ContainsKey($Number)) { $lines[$Number] = $Hit }
}

function Read-Cobertura($Doc) {
    $sources = @($Doc.SelectNodes('/coverage/sources/source') | ForEach-Object { $_.InnerText.Trim() } | Where-Object { $_ })
    foreach ($class in $Doc.SelectNodes('/coverage/packages/package/classes/class')) {
        $name = $class.GetAttribute('filename')
        if ($name -notmatch '^([A-Za-z]:|[\\/]|https?:)') {
            $root = $null
            if ($sources.Count -eq 1) { $root = $sources[0] }
            else { $root = $sources | Where-Object { Test-Path -LiteralPath ($_.TrimEnd('\', '/') + '/' + $name) } | Select-Object -First 1 }
            if ($root) { $name = $root.TrimEnd('\', '/') + '/' + $name }
        }
        foreach ($line in $class.SelectNodes('lines/line')) {
            Add-Line $name ([int]$line.GetAttribute('number')) ($line.GetAttribute('hits') -ne '0')
        }
    }
}

function Read-Jacoco($Doc) {
    foreach ($source in $Doc.SelectNodes('//package/sourcefile')) {
        $parts = @()
        if ($source.ParentNode.ParentNode.LocalName -eq 'group') { $parts += $source.ParentNode.ParentNode.GetAttribute('name') }
        $parts += $source.ParentNode.GetAttribute('name')
        $parts += $source.GetAttribute('name')
        $name = ($parts | Where-Object { $_ }) -join '/'
        foreach ($line in $source.SelectNodes('line')) {
            Add-Line $name ([int]$line.GetAttribute('nr')) ([int]$line.GetAttribute('ci') -gt 0)
        }
    }
}

function Read-Lcov([string]$File) {
    $name = $null
    foreach ($text in [IO.File]::ReadLines($File)) {
        if ($text.StartsWith('SF:')) { $name = $text.Substring(3) }
        elseif ($name -and $text.StartsWith('DA:')) {
            $values = $text.Substring(3).Split(',')
            Add-Line $name ([int]$values[0]) ($values[1] -ne '0')
        }
        elseif ($text -eq 'end_of_record') { $name = $null }
    }
}

function Read-GoProfile([string]$File) {
    foreach ($text in [IO.File]::ReadLines($File)) {
        if ($text -match '^(.+):(\d+)\.\d+,(\d+)\.\d+ \d+ (\d+)$') {
            $name = $Matches[1]; $first = [int]$Matches[2]; $last = [int]$Matches[3]; $hit = $Matches[4] -ne '0'
            for ($i = $first; $i -le $last; $i++) { Add-Line $name $i $hit }
        }
    }
}

$candidates = @(Get-ChildItem -LiteralPath $Path -Recurse -File | Where-Object {
    $_.Extension -in '.xml', '.info', '.out' -and $_.FullName -notmatch '[\\/]In[\\/]' })
$read = @()
foreach ($candidate in $candidates) {
    $kind = $null
    if ($candidate.Extension -eq '.xml') {
        $doc = New-Object System.Xml.XmlDocument
        $doc.XmlResolver = $null
        try { $doc.Load($candidate.FullName) } catch { Write-Warning "Could not read: $($candidate.FullName): $($_.Exception.Message)"; continue }
        if ($doc.SelectSingleNode('/coverage/packages')) { Read-Cobertura $doc; $kind = 'Cobertura' }
        elseif ($doc.DocumentElement.LocalName -eq 'report' -and $doc.SelectSingleNode('//package/sourcefile')) { Read-Jacoco $doc; $kind = 'JaCoCo' }
    }
    elseif ($candidate.Extension -eq '.info') { Read-Lcov $candidate.FullName; $kind = 'LCOV' }
    elseif ((Get-Content -LiteralPath $candidate.FullName -TotalCount 1) -match '^mode: ') { Read-GoProfile $candidate.FullName; $kind = 'Go' }
    if ($kind) { $read += "$kind  $($candidate.FullName)" }
}
if ($read.Count -eq 0) { throw "No coverage report found: $Path" }

$rows = @(foreach ($name in $files.Keys) {
    if ($Include.Count -and -not ($Include | Where-Object { $name -like $_.Replace('\', '/') })) { continue }
    if ($Exclude | Where-Object { $name -like $_.Replace('\', '/') }) { continue }
    $lines = $files[$name]
    if ($lines.Count -eq 0) { continue }
    $missing = @($lines.Keys | Where-Object { -not $lines[$_] } | Sort-Object)
    [pscustomobject]@{
        File = $name; Covered = $lines.Count - $missing.Count; Total = $lines.Count
        Percent = [math]::Round(100.0 * ($lines.Count - $missing.Count) / $lines.Count, 1)
        Missing = $missing.Count; MissingLines = $missing -join ','
    }
})
if ($rows.Count -eq 0) { throw 'No files match the filter; check the -Include and -Exclude values.' }
$rows = @($rows | Sort-Object @{ Expression = 'Missing'; Descending = $true }, File)

$covered = ($rows | Measure-Object Covered -Sum).Sum
$total = ($rows | Measure-Object Total -Sum).Sum
$percent = [math]::Round(100.0 * $covered / $total, 2)

"Reports read: $($read.Count)"
$read | ForEach-Object { "  $_" }
"Total: $percent% ($covered/$total lines, $($rows.Count) files)"

if ($Baseline) {
    $old = Get-Content -LiteralPath $Baseline -Raw -Encoding UTF8 | ConvertFrom-Json
    if ((@($old.Include) -join '|') -ne ($Include -join '|') -or (@($old.Exclude) -join '|') -ne ($Exclude -join '|')) {
        Write-Warning 'The filter differs from the baseline; the difference is not comparable.'
    }
    if ($old.Total -ne $total) { Write-Warning "Total line count changed: $($old.Total) -> $total" }
    "Baseline: $($old.Percent)% ($($old.Covered)/$($old.Total)); difference: $([math]::Round($percent - $old.Percent, 2)) points"
}

"Files with the most uncovered lines:"
$rows | Select-Object -First $Top Missing, Percent, Covered, Total, File | Format-Table -AutoSize | Out-String -Width 250

if ($OutFile) {
    [pscustomobject]@{ Percent = $percent; Covered = $covered; Total = $total; Include = $Include; Exclude = $Exclude; Files = $rows } |
        ConvertTo-Json -Depth 4 | Out-File -LiteralPath $OutFile -Encoding utf8
    "Details: $OutFile"
}
