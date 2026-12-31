# Go, Rust, C and C++

## Go

- Tests go in `*_test.go` in the same folder as the target; table-driven style and `t.Run`. `testify` only if the project has it. Small interfaces and handwritten fakes; `httptest`, `t.TempDir()`.
- The test setup comes with the language. Do not run tests tagged `//go:build integration`.

```text
go test ./orders -run TestPlace
go test ./... -coverprofile=<empty folder>/cover.out
```

`coverage.ps1` counts lines, `go tool cover` counts statements; the percentages differ slightly. Use the same one at the start and at the end.

## Rust

- Unit tests go in the same file in `#[cfg(test)] mod tests`; `tests/` is for integration. This changes the production file: say so when asking for approval.
- Traits and handwritten fakes; `mockall` if the project has it.

```text
cargo test place_rejects
cargo llvm-cov --lcov --output-path <empty folder>/lcov.info
```

`cargo-llvm-cov` is installed separately; if it is missing, give the command, do not install it.

## C and C++

- GoogleTest, Catch2, doctest, Boost.Test, CppUnitTest: `CMakeLists.txt`, `vcpkg.json`, `conanfile.*`, `.vcxproj`. For C, Unity or CMocka if the project has it.
- In GoogleTest, `ASSERT_*` for preconditions, `EXPECT_*` for the rest.

```text
ctest --test-dir build --output-on-failure -R OrderService
gcovr --cobertura <empty folder>/coverage.cobertura.xml
OpenCppCoverage --export_type=cobertura:<empty folder>\coverage.cobertura.xml -- <test.exe>
```

`gcovr` needs output built with GCC / Clang coverage flags; `OpenCppCoverage` is for Windows. If there is no test setup: GoogleTest in a CMake project, through the project's package manager or `FetchContent` with a pinned version.
