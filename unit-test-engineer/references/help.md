# Help

Show the user the text below. If the user wrote in another language, translate it; do not translate the command names.

## Short help

Unit Test Engineer: writes unit tests that fit your project's conventions, runs them and raises test coverage.
Usage: `/unit-test-engineer <class>`. For all commands: `/unit-test-engineer help`

## Text to show

**Unit Test Engineer** learns your project, asks you to approve the plan, writes and runs the unit tests, and reports the bugs it finds with evidence.

**Supported:** .NET, Java / Spring Boot, JavaScript / TypeScript, Python, mobile, Go, Rust, C++, PHP, Ruby, Delphi. For other languages, it follows the project's tests and the official documentation.

| Command | What it does | Changes files? |
|---|---|---|
| `/unit-test-engineer help` | Shows this help | No |
| `/unit-test-engineer status` | Shows the project's test setup and what is missing | No |
| `/unit-test-engineer plan <target>` | Drafts the scenarios or the coverage plan | No |
| `/unit-test-engineer setup` | Proposes and installs a test setup if there is none | With your approval |
| `/unit-test-engineer <class>` | Writes and runs the tests for one class | Yes, test files |
| `/unit-test-engineer coverage <project>` | Measures to find untested code and fills in the tests in rounds | Yes, test files |

Example: `/unit-test-engineer plan OrderService`

**If this is your first time**

1. Run `status` to see that your project is recognized correctly.
2. Run `plan` for a small class.
3. Have the tests for that class written.
4. If the result is good, try a single round with `coverage`.

**You do not need to memorize commands.** You can also write: "Write unit tests for OrderService", "Fill in the missing tests for my changes", "Fill in the missing tests in Orders.Core".

**Good to know**

- It asks for your approval before writing tests, installing packages and changing production code. In the coverage loop, only the first plan is approved.
- It does not commit or push.
- If a test finds a bug, it does not change the expectation; it reports the bug. Tests skipped as "Known bug" appear in the report's bug list.
- You do not need to give a percentage for `coverage`; it stops by itself when the gains get small. If you have a goal, add it at the end: `60%`.
- If you approve, it puts temporary faults into the code to measure whether the tests catch them, and reverts each one immediately.
- `coverage` can use several agents; it takes longer and uses more tokens than a single class.
- It does not write integration, UI or load tests.
- If you write your team's own rules in the `CLAUDE.md` or `AGENTS.md` file in your repository, it follows them.
