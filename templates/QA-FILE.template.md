# QA File — <F-XX: Feature Name>

> Generated in `build-feature` Step 3 — BEFORE code. Executed in Step 6 — AFTER code.
> How to use: walk top to bottom. Every row needs evidence. Any FAIL = fix and re-run the row. Done = every row PASS.

## Criteria checklist

| # | EARS criterion (verbatim from spec) | Type | Steps (plain English) | Expected | Actual | Evidence | Status |
|---|--------------------------------------|------|------------------------|----------|--------|----------|--------|
| 1 | WHEN … THE SYSTEM SHALL … | automated |  |  |  | test name + result |  |
| 2 | IF … THEN THE SYSTEM SHALL … | manual |  |  |  | screenshot/log |  |
| 3 |  | visual |  |  |  | screenshot path |  |

**Type key:** `automated` = test in the suite (name it) · `manual` = steps a human follows · `visual` = screenshot review (layout/spacing/state).

## Regression section

Behavior that must survive this feature unchanged:

| # | CONTINUE TO criterion / smoke walk | Steps | Expected | Evidence | Status |
|---|-------------------------------------|-------|----------|----------|--------|
| R1 |  |  |  |  |  |

## Final suite run

```
<paste the full test-suite summary line here>
```

## Sign-off

| Field | Value |
|-------|-------|
| Feature |  |
| Criteria passed | X / Y |
| Manual rows needing user eyeball | list |
| Executed by / date |  |
| User sign-off | ☐ |
