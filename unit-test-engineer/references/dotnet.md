# .NET

**Recognizing it:** `TargetFramework(s)`, `LangVersion`, `Nullable`. Packages may be in `.csproj`, `packages.config`, `Directory.Build.props` or `Directory.Packages.props`. `xunit` / `xunit.v3`, `NUnit`, `MSTest`; `Moq`, `NSubstitute`, `FakeItEasy`.

## Running

```powershell
dotnet test <test.csproj> --filter "FullyQualifiedName~OrderServiceTests"
dotnet test <test.csproj>
```

`--filter` is for VSTest; in a project that uses Microsoft Testing Platform, check `dotnet test --help`. An old-style .NET Framework project needs Visual Studio's `MSBuild.exe` and `vstest.console.exe`; find them with `vswhere`.

## Coverage

```powershell
dotnet test <test.csproj> --results-directory <empty folder> --collect "XPlat Code Coverage"
dotnet test <test.csproj> --results-directory <empty folder> --collect "Code Coverage;Format=cobertura"
```

The first needs `coverlet.collector`; if the project does not have it, use the second. If the project has a `.runsettings` file, pass it with `--settings`: it contains the exclusions.

## Pitfalls

- An `async` test returns `Task`. Do not use `.Result` or `.Wait()`.
- A mock that was not set up can return `null` and cause a misleading `NullReferenceException`.
- Gather tests that touch static settings, IoC or a cache under the same `[Collection]` in xUnit, or `[NonParallelizable]` in NUnit; restore the state at the end.
- EF Core InMemory does not show real SQL behavior.
- `WebApplicationFactory` means an integration test. In WPF test the ViewModel, in WinForms the logic separated from the form; do not open windows.
- `#if` symbols vary with the configuration the test is built in; check which branch is compiled.
- Adding `InternalsVisibleTo` changes production code; ask for approval.
- An open IDE can lock a DLL. Do not close the program; tell the user.

## If there is no test setup

Use the library of another test project in the solution; if there is none, xUnit. Add a mock library only if needed.

1. **Access first:** try the package source. If you get a 401, do not change the source settings. If there is a compatible version in the folder shown by `dotnet nuget locals global-packages --list`, suggest it with its exact version number; otherwise stop and report it.
2. After approval:

```powershell
dotnet new xunit -n Project.Tests -o tests/Project.Tests
dotnet add tests/Project.Tests reference src/Project
dotnet sln add tests/Project.Tests
```

- The target version must be compatible with the project under test (such as `net8.0-windows`).
- If there is a `Directory.Packages.props`, write the version there.
- For an old-style project, suggest a separate SDK-style test project targeting `net48`, and first verify that it builds.
