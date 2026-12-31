# Delphi

**Recognizing it:** `DUnitX.TestFramework` is DUnitX, `TestFramework` is DUnit. Learn the version from `ProjectVersion` in the `.dproj` and from the team's documentation; do not use an unsupported language feature. Keep the file encoding: do not convert an ANSI `.pas` file to UTF-8.

```pascal
[TestFixture]
TOrderServiceTests = class
public
  [Test]
  [TestCase('Enough', '3,True')]
  [TestCase('NotEnough', '4,False')]
  procedure CanPlace_ChecksStock(const AQuantity: Integer; const AExpected: Boolean);
end;
```

Register it in the `initialization` section with `TDUnitX.RegisterTestFixture(TOrderServiceTests);`.

## Rules

- Test logic separately from the form and DataModule. If it is not separated, suggest a separate unit; do not do it without approval. Do not create a DataModule that opens a database connection in a test.
- Pass dependencies in as interfaces; use a handwritten fake, or Delphi Mocks if the project has it.
- Free the objects you create; do not mix interface and object references.

## Running

After loading the `rsvars.bat` environment:

```text
msbuild OrderTests.dproj /t:Build /p:Config=Debug /p:Platform=Win32
```

Then run the test program; verify in the `.dpr` file that the exit code is nonzero on failure. If there is no compiler, write the test and say it has not been run.

## Coverage

If a coverage tool is installed in the project (such as DelphiCodeCoverage) and there is a `.map` file, use its report. If not, do not start the `coverage` loop; suggest going class by class.

## If there is no test setup

DUnitX; DUnit for old versions. Suggest a separate console test project; describe the wizard in the IDE instead of producing the `.dproj` file by hand.
