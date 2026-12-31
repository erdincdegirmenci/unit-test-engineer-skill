# Fault-catching check

Puts small faults into the code one at a time and measures whether the tests catch them. Production files change **temporarily**: do this only if the user approved it (in the loop, this is asked when the first plan is approved). Without approval, skip it and write "not done" in the report.

## Ready-made tool

If Stryker (.NET, JavaScript), PIT (Java) or mutmut (Python) is already installed in the project, run it on the target files only. If not, do not add it; follow the steps below.

## Choose the faults

At most **12** faults. Choose them from business rule, money, permission and data-saving code that the new tests protect. Each must be a single line and must compile:

| Type | Example |
|---|---|
| Boundary | `>` instead of `>=` |
| Condition | `\|\|` instead of `&&`, the opposite condition |
| Calculation | `-` instead of `+`, changing a rate |
| Result | `false` instead of `true`, an empty list |
| Missing work | Removing a save or validation call |

Write the list **first**, with the test you expect to catch each fault. Do not choose a fault that does not change behavior (an equivalent one). Do not make a change that deletes files, reaches a real system or could loop forever.

## Apply

1. Record the current result of the relevant tests. A test that already fails does not count as catching a fault.
2. Save an exact copy of the file and its hash in the state folder. Write "to revert: <file>" in `state.md`; if the job is interrupted, this is reverted first.
3. Put in one fault, **build** and run the relevant tests. Set a time limit.
4. Restore the file from the copy immediately and compare its hash. Do not use `git checkout` or `git restore`: they delete the user's uncommitted changes.
5. Set the restored file's modification time to now. If it keeps an old date, the compiler may miss the change and use the faulty output.
6. Move on to the next fault. Faults are tried one at a time, only in the main session.
7. At the end, build again, run all unit tests and verify that the `git diff` output is the same as at the start.

## Evaluate

| Result | Meaning |
|---|---|
| Caught | At least one test that passed before failed because of this fault |
| Missed | The tests passed: write the missing scenario and try the same fault once more |
| Invalid | It did not compile, timed out or did not change behavior; do not count it |

In the report, write "**10 of 12 faults were caught**", give the first and last results separately, and list the missed ones with their locations. This result applies only to the chosen faults; do not say "the tests find 83% of bugs".
