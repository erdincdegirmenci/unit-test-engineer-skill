# Project discovery

Read the project's conventions from its files; do not guess.

## 1. Instructions and language

Read the testing sections of `CLAUDE.md`, `AGENTS.md`, `.github/copilot-instructions.md`, `CONTRIBUTING.md` and `README.md`. Going up from the target file, find the nearest project file:

| File | Language |
|---|---|
| `*.csproj`, `*.sln`, `*.slnx` | .NET |
| `pom.xml`, `build.gradle(.kts)` | Java, Kotlin (mobile if it has the Android plugin) |
| `package.json` | JavaScript, TypeScript (mobile if it has `react-native`) |
| `pyproject.toml`, `requirements*.txt`, `setup.py` | Python |
| `pubspec.yaml`, `*.xcodeproj`, `Package.swift` | Flutter, iOS |
| `go.mod`, `Cargo.toml`, `CMakeLists.txt`, `*.vcxproj` | Go, Rust, C, C++ |
| `composer.json`, `Gemfile` | PHP, Ruby |
| `*.dproj`, `*.dpr` | Delphi |

In a multi-language repository, go by the project the target belongs to.

## 2. What to find

| Information | Where |
|---|---|
| Runtime and language version | Project and version-pinning files; if CI differs, the CI version |
| Test, mock and assertion library | Dependencies, shared version files |
| Run command | First ready-made scripts (`run-tests.*`, `test.*`, `Makefile`), then package scripts, the CI file, the README. Read a script before running it; if it waits for input, do not run it, use the actual command inside it |
| Folder, naming, setup and cleanup | The 3-5 test files nearest to the target |
| Shared helpers | Fixture, builder, fake, scope, factory, base class |
| How unit tests are marked | Category, tag, folder or separate project |
| Coverage settings and excluded code | Coverage and Sonar exclusion lists |
| Projects the tests do and do not cover | The test project's references |

If the existing tests differ from one another, go by the nearest and newest one, and say so.

## 3. Classify before running

If you see a connection string, real HTTP, a test container, or setup code that creates or deletes a database, those tests are **integration tests**. Do not run them; they may delete data. If they are mixed with unit tests in the same project, run only the unit tests with a filter. If there is no filter and you are not sure, ask.

## 4. Should it be tested?

| Code | Decision |
|---|---|
| Business rule, calculation, validation, conversion, state transition | Test it |
| Service or handler whose dependencies are passed in | Test it, mock the dependencies |
| Generated code, classes that only hold fields, constants | Do not test |
| Direct database, HTTP or UI code | Not a unit test; if the pure logic inside can be separated, suggest that |

If the target is not suitable, stop and give the reason and the alternative.

## 5. `status` output

Rows: Language and framework; Test library; Mock library; Test folder; Naming; Run command; Coverage measurement; Tested projects; Untested projects; Missing.

Write "not found" for anything you could not find. State that you did not run any tests. End by suggesting a single next step.
