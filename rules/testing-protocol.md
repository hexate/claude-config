# Testing Protocol

*Make each test pay rent before writing the next.*

**One test at a time. Run it. Watch it pass. Then the next.**

Violations:
- Writing multiple tests before running any
- Seeing a failure and moving to the next test
- `.skip()` because you couldn't figure it out

**Before marking ANY test todo complete:**
```
VERIFY: Ran [exact test name] -- Result: [PASS/FAIL/DID NOT RUN]
```

If DID NOT RUN, cannot mark complete.
