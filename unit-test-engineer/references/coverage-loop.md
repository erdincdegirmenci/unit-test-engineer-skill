# Coverage loop

Raises a project's unit test coverage in measured rounds. Here coverage is for **finding gaps**; it is not a quality score, so do not write worthless tests to raise the percentage. No measurement, no loop: if coverage cannot be collected, stop, say why and suggest the single target flow.

## Inputs

| Input | Default |
|---|---|
| Project or module | Required; ask if unclear |
| Target line coverage | None, and not asked for; used only if the user gave one |
| Maximum rounds | 3 |

## A. Preparation

1. **Branch:** if you are on a default branch (`main`, `master`, `develop`), say so; if the user wants, open a new branch following the project's conventions.
2. **State folder:** outside the repository, in the temp folder: `unit-test-engineer/<repo>-<branch>-<project>/`. If it contains `state.md`, continue from where you left off. After every step, record the round, measurements, finished groups and findings.
3. **Starting record:** save the output of `git status --porcelain`. These changes belong to the user; do not touch them.
4. **Project profile:** `project-discovery.md`. All agents get the same profile.
5. **If there is no test project,** apply step 2 of SKILL.md.

## B. Baseline measurement

Run the command in the "Coverage" section of the language file with a **new, empty** results folder, then run the script in this skill's folder:

```powershell
& <skill-folder>/scripts/coverage.ps1 -Path <results folder> -Include "*Orders.Core*" -OutFile <state folder>/baseline.json
```

- It reads Cobertura, JaCoCo XML, LCOV and Go `coverprofile`. `-Include` and `-Exclude` filter by file path.
- If PowerShell is not available or the format is different, do the same calculation from the tool's report and write down the method.
- Use the **same command and the same filter** at the start and at the end. Do not compare with the Sonar or IDE percentage.
- Record tests that fail at the start; do not fix them, report them.

## C. Round

### C1. Scan

Start with the files that have the most uncovered lines; skip generated code, excluded code and code already marked "not testable". Group files that need to be handled together: roughly 300-800 uncovered lines per group, at most 5 groups per round. Line count is not the only priority: business rules, money, permissions and saving data come first.

Start one scan agent per group (`role-scan.md`).

### C2. Plan

Work out the groups to write, the test files, the estimated gain, the need for shared helpers and what is out of scope.

**Get approval in the first round.** The plan must state clearly: packages and projects to be added, how "Known bug" tests will be left, whether the fault-catching check will be done at the close (it changes production files temporarily), the round limit, the number of agents. Do not write to the repository before approval. Later rounds continue in the same scope without approval; if the scope will grow, ask again.

### C3. Write

If shared helpers are needed, write them yourself first, build, and see that the existing tests pass. Then start one writing agent per group (`role-write.md`); their files must not overlap.

### C4. Run

Builds and test runs happen only in the main session and **one at a time**. Fix build errors yourself; drop from the round any file that does not build after two attempts. If no tests ran at all, that is not a success.

### C5. Review failures

Group the failing tests by class, start an **independent** review agent for each group (`role-failure-analysis.md`) and carry out its decision. If the evidence for a decision is missing, do not accept it.

### C6. Measure and decide

Measure again into a new folder:

```powershell
& <skill-folder>/scripts/coverage.ps1 -Path <new folder> -Include "*Orders.Core*" -Baseline <state folder>/baseline.json -OutFile <state folder>/round1.json
```

Do not move to the next round while there are new, unexplained failing tests. Stop when one of these is true: the goal is reached; the round gained less than 1 point; the remaining code is not testable; the round limit is reached.

## D. Close

1. Run the project's unit tests three times. If the results vary, there are flaky tests; fix them.
2. If approved, do the fault-catching check: `mutation-check.md`.
3. If CI uses another language version or there are additional target platforms, build with those too.
4. Compare the output of `git status` and `git diff --stat` with the start. Production code must be unchanged. Do not touch changes of unknown origin; ask.
5. Write the "Loop report" from `report-templates.md`.

## Using agents

- Start general-purpose agents. In the brief, include the absolute path of the role file, the project profile and only the files for that job. Also give the writing agent the paths of `test-design.md` and the language file. At most 4 agents at a time.
- If the job is small (at most 2 groups), do the scanning and writing yourself; still give the review to an independent agent.
- If there is no subagent tool, carry out the roles yourself in turn and say so in the report.
- When the agents finish, check for unexpected file changes.
