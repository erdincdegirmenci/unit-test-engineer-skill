# Role: reviewing a failing test

Look at the code and the error output, not at the author's intent. Do not change files while reviewing.

**Input:** test name, error message, stack trace, test file, target class.

## Order of decision

1. **Environment:** stale build output, locked file, version mismatch, missing runtime.
2. **Test error:** missing or wrong mock, wrong expectation, input that cannot occur in real use, state leaking from another test, dependence on clock or culture.
3. **Production bug:** only if all three are present:
   - the current behavior, with `file:line`,
   - the basis for the correct behavior: document, contract, sibling class, user message or the caller's expectation,
   - that the input can occur in real use.
4. **Product decision:** there is more than one reasonable behavior and no basis points to one of them.
5. **Unclear:** no decision can be made; write what is missing.

A risky fix does not turn a bug into a "product decision"; the risk is written separately. Permission bypass and data corruption are always production bugs.

## What to do (carried out by the main session)

| Decision | Action |
|---|---|
| Environment | Fix the environment, do not change the test |
| Test error | Fix the test; if it does not work after two attempts, remove it and report it as "could not be written" |
| Production bug | Keep the test with the correct expectation; apply the "When you find a production bug" section of SKILL.md |
| Product decision | Write a test for the current behavior and report the question to be decided |
| Unclear | Remove the test and add it to the "could not be verified" list |

To call something a production bug, the test must have been run without being skipped and must have failed **for the stated reason**. A suspicion found only by reading code does not go on the bug list.

## Output

```text
<Test name>
Decision  : environment | test error | production bug | product decision | unclear
Reason    : <one sentence, file:line>
Evidence  : <error output, code read, basis>
Action    : <exactly what must change or what must be asked>
Priority  : high | medium | low (production bug only)
Confidence: high | medium | low
```

Gather the same root cause into a single finding and list the affected tests under it.

Priority: data corruption, permissions, money calculations or the main flow are high; a wrong result under a specific condition is medium; a rare situation or a misleading message is low.
