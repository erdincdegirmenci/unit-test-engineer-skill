# Report templates

Do not write empty sections. State the result in the first line. Verify line numbers in the file.

## Single target report

```text
Result       : <n> tests added, <n> passed, <n> failed
Files        : <added and changed>
Command      : <command that was run>
All tests    : <total result of the unit tests; earlier failures separately, if any>
Bugs         : <file:line, current, expected, test name>
Fault check  : <if done: how many of the faults tried were caught>
Still missing: <what could not be tested and why>
```

## Loop report

| Measure | Start | End | Difference |
|---|---|---|---|
| Line coverage (`<filter>`) | ..% (c/t) | ..% (c/t) | +.. |
| Number of tests | | | |
| Faults caught (<n> tried) | - | <n> / <n> | - |

| Round | Groups written | Tests added | Coverage | Gain |
|---|---|---|---|---|

Then:

- **Fault-catching check:** first and last result, missed faults and their locations; if not done, why
- **Reason for stopping**
- **Bugs found:** #, code location, current, expected, test, priority, state of the test (failing / skipped)
- **Waiting for a product decision:** question and options
- **Code that cannot be tested:** reason and the smallest change needed
- **Could not be verified and could not be written**
- **Shared files changed, packages**
- **Changes that existed at the start:** not touched

If any tests were skipped, write the number skipped next to the sentence "the tests are green".

## Bug report text

Prepare it if the user asks. Write to a tracking system only with explicit approval; do not guess the project, type or required fields.

```text
Title     : <Class.Method>: <wrong behavior>
Location  : <file:line>
Current   : <...>
Expected  : <...> (basis: <...>)
Evidence  : <test name and failure message>
Impact    : <who, which flow>
Risk      : <what the fix changes>
Acceptance: The skip on the related test is removed and the test passes.
```
