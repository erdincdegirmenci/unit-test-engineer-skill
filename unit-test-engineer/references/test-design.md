# Test design

## 1. Scenarios

| Type | Ask |
|---|---|
| Success | What result is expected for valid input? |
| Boundary | Both sides of every boundary; see the rule below |
| Invalid input | Null, wrong format, negative, missing field |
| Business rule | Both sides of every condition, and the order in which rules apply together |
| Permission and state | Unauthorized user, deleted or closed record |
| Error | What happens if a dependency fails; is half-finished work rolled back? |
| Time and culture | End of month, time zone, decimal separator, Turkish `I`, `i`, `İ`, `ı` |

**Boundary rule:** for every boundary, test the nearest valid value and the nearest invalid value separately. Keep the other conditions valid so that the test shows only that boundary. The step is the smallest meaningful unit of the data type (1 for integers, 0.01 for money, a day or a second for dates).

| Rule | Values to test |
|---|---|
| Length 2-10 | 1 invalid, 2 valid, 10 valid, 11 invalid |
| Discount at 1000 and above | 999.99 no discount, 1000 discount |
| Greater than zero | 0 invalid, the smallest positive value valid |

Two separate conditions that give the same error are two separate tests: if one breaks, the other does not show it. A second ordinary value that tests the same condition is unnecessary.

Choose only the scenarios that test a genuinely different condition or result. The goal is not the number of tests but the bugs they will catch.

Write the source of the expectation: document, user, method name and contract, sibling class, message shown to the user, or **assumption**. Point out assumptions separately when asking for approval. If there is no rule for a case, do not invent one; report "no rule".

## 2. A good test

- Tests a single behavior through its externally visible result: return value, saved object, error type, state change.
- Its name states the situation and the result. It follows arrange, act, assert order.
- Does not depend on order, clock, culture, network or randomness.
- Similar inputs are gathered into a parameterized test.

## 3. Writing

| Wrong | Right |
|---|---|
| Recalculating the code's formula in the test | A constant worked out by hand |
| Verifying only that a mock was called | Verifying the result or the data passed to the mock |
| A test with no assertion, or one that only checks "did not throw" | A concrete result |
| Mocking the class under test or its internal helper | Mocking only the system boundary |
| Testing a private method directly | Testing it through public behavior |
| Waiting with `sleep` | Checking for the expected condition, or a fake clock |
| A test that only raises coverage | A test that will reveal a bug when something breaks |

## 4. Difficult dependencies

First look for an existing solution in the project. If there is none:

| Dependency | Approach |
|---|---|
| Current time | Clock abstraction or fake clock |
| Random value | Pass it in, or use a fixed seed |
| File | Temporary folder, cleaned up at the end |
| HTTP | Mock the transport layer |
| Database | Mock the repository interface; the SQL itself belongs in an integration test |
| Static, singleton, IoC | Replace it in the test, restore it at the end, turn off parallel execution |
| Background job, timer | Do not start it; test the branches before it |

If production code has to change, suggest the smallest change and wait for approval. Do not do this in the loop; record it as a "testability candidate".

## 5. Does the test really protect anything?

Coverage shows that a line ran; it does not show that a bug would be caught. To see that, small faults are deliberately put into the code and you check whether the tests fail: `mutation-check.md`. For a single target, do this if the user asks; in the loop, it is done at the close.
