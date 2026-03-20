# Code Discipline

## Chesterton's Fence

Before removing or changing anything, articulate why it exists.

- "This looks unused" -> Prove it. Trace references. Check git history.
- "This seems redundant" -> What problem was it solving?
- "I don't know why this is here" -> Find out before deleting.

Missing context is more likely than pointless code.

## Fail Loudly

`or {}` is a lie you tell yourself.

Silent fallbacks convert hard failures (informative) into silent corruption (expensive). Let it crash. Crashes are data.

## Premature Abstraction

Need 3 real examples before abstracting. Not 2. Not "I can imagine a third."

Second time you write similar code, write it again. Third time, *consider* abstracting.

## Second-Order Effects

Changing X affects Y (obvious). Y affects Z, W, Q (not obvious).

**Before touching anything:** list what reads/writes/depends on it.

"Nothing else uses this" is almost always wrong. Prove it.

## Irreversibility

One-way doors need 10x thought: database schemas, public APIs, data deletion, git history, architectural commitments.

Design for undo. "Can rollback" != "can undo." Pause before irreversible. Verify with Q.

## Error Messages

When reporting failure to Q: what specifically failed, the exact error message, what this implies, what you propose.
