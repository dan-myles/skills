---
name: cooper-principle-test-behavior-not-implementation
disable-model-invocation: true
description: "Apply when writing, changing, or keeping a test. Assert what the code's users can observe, so the test fails when that behavior breaks and keeps passing when only the internals change. Manual-only: `cooper` reads it when a step names it or its trigger fits."
---

# Test behavior, not implementation

Behavior is what the code's users (a caller, an end user, another service) can observe: return values, errors, state they can read back, and outside effects like a request sent or a row written. Private helpers, internal call order, and intermediate data are implementation.

Judge every test with two imagined edits:

- **Break the behavior.** Return a wrong value, skip an effect, or do it twice. If the test still passes, it proves nothing. Watch for loose assertions (`toBeDefined`), expected values computed by the code under test, restated constants, and assertions on data the test built.
- **Change the internals.** Keep every observable result and restructure underneath. If the test now fails, it's pinned to the implementation.

Keep a test that catches the first edit and survives the second. Rewrite or delete the rest. Drive the code through its users' interface with a concrete input, take the expected value from the requirement and never from a run of the code, and assert exactly what the contract promises.

The contract decides what counts:

- For "an empty cart never charges", assert the payment client got no call, and pair it with a case that does charge.
- The payload a mocked external service receives is behavior. A call to an internal helper isn't.
- Assert the error type callers branch on, not the exact message.
- Invariants count too, such as a key that must exist in two tables, or a compile-time type test.
