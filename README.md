# Unit Test Engineer – Claude Code Skill

[Türkçe](README.tr.md)

A unit testing skill for Claude Code. It learns your project's conventions, asks you to approve the scenarios, writes and runs the tests, and reports the bugs it finds with evidence.

## What makes it different?

- **It does not copy expected results from the code.** It derives them from the business rule and asks when the rule is unclear.
- **It does not change an expectation to make a test pass.** When it finds a bug, it reports the file and line.
- **Failing tests get an independent review.** The author of a test does not decide alone why it failed.
- **It can measure whether the tests catch bugs.** With your approval, it puts small faults into the code, checks the tests, and reverts each fault immediately.
- **It raises coverage by measuring.** It works in rounds and stops when the gains get small.

It never changes production code without approval, and it never commits or pushes.

## Install

Copy the `unit-test-engineer` folder into your skills folder:

| Scope | Folder |
|---|---|
| All your projects | `~/.claude/skills/unit-test-engineer` |
| One project | `<project>/.claude/skills/unit-test-engineer` |

PowerShell, from the root of this repository:

```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse unit-test-engineer "$HOME\.claude\skills\"
```

macOS / Linux:

```bash
mkdir -p ~/.claude/skills
cp -r unit-test-engineer ~/.claude/skills/
```

## Usage

| Command | What it does | Changes files? |
|---|---|---|
| `/unit-test-engineer help` | Shows help | No |
| `/unit-test-engineer status` | Shows the test setup and what is missing | No |
| `/unit-test-engineer plan <target>` | Drafts the scenarios or the coverage plan | No |
| `/unit-test-engineer setup` | Proposes and installs a test setup if there is none | With your approval |
| `/unit-test-engineer <class>` | Writes and runs the tests for one class | Test files |
| `/unit-test-engineer coverage <project>` | Fills in missing tests in rounds | Test files |

Plain language works too: "Write unit tests for OrderService".

For a first try, run `status`, then `plan` on a small class.

## Languages

There are guides for .NET, Java / Kotlin / Spring Boot, JavaScript / TypeScript, Python, Android, iOS, Flutter, React Native, Go, Rust, C / C++, PHP, Ruby and Delphi. For other languages, it follows the project's existing tests and the official documentation.

## Coverage script

[`coverage.ps1`](unit-test-engineer/scripts/coverage.ps1) reads Cobertura, JaCoCo, LCOV and Go reports, and shows line coverage per file and the change from a baseline. It also works without the skill:

```powershell
./unit-test-engineer/scripts/coverage.ps1 -Path ./TestResults -Include "*Orders.Core*"
```

Without PowerShell, the skill does the same calculation from the tool's own report.

## Limits

- It does not write integration, UI or load tests.
- The skill's instructions and the script's output are in English; the skill talks to you in the language you use.
- `coverage` can use several agents and costs more tokens than a single class.
- Review the generated tests before you merge them.

## License

[MIT](LICENSE)
