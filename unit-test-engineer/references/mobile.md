# Mobile

A unit test does not need a device or emulator. Tests that walk through screen flows are out of scope.

## Android

- `src/test/` holds local tests, `src/androidTest/` device tests; use the first.
- Test ViewModel, use case and repository logic. For coroutines, `runTest`, `Dispatchers.setMain` and `resetMain` at the end; for Flow, Turbine if the project has it.
- For code tied to an Android class, Robolectric if the project has it; otherwise suggest an abstraction.

```text
./gradlew :app:testDebugUnitTest --tests "*LoginViewModelTest"
```

If there are flavors, the task name changes. For coverage, use the JaCoCo or Kover XML task defined in the project; if there is none, put it in the plan. If the setup is missing, suggest JUnit and, if needed, MockK and `kotlinx-coroutines-test`.

## iOS

- `import XCTest` or `import Testing` (`@Test`, `#expect`); follow what the project uses. For mocking, a protocol and a handwritten fake.
- It needs macOS and Xcode. If they are not available, write the test and say it has not been run.

```text
xcodebuild test -scheme <Scheme> -destination 'platform=iOS Simulator,name=<Device>' -enableCodeCoverage YES -resultBundlePath <folder>/result.xcresult
xcrun xccov view --report --json <folder>/result.xcresult
```

`coverage.ps1` does not read `xccov` output; take the file percentages from this report. If there is no test target, suggest creating it in Xcode; do not edit the project file by hand.

## Flutter

`test` for logic, `testWidgets` for widgets; for mocking, the project's `mocktail` or `mockito`.

```text
flutter test test/order_service_test.dart
flutter test --coverage
```

The report is `coverage/lcov.info`; copy the result to the state folder before measuring again. Files that are not imported are left out of the report.

## React Native

Also read `javascript-typescript.md`. Jest and `@testing-library/react-native`; mock native modules in the Jest setup file. For Expo, the `jest-expo` preset.
