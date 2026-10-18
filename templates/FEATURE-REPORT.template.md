# Feature Report — <F-XX: Feature Name>

> Project: <name> · Date: YYYY-MM-DD · Written for the user, in plain English. Status: ✅ DONE (or: done except noted items)

## What this feature does (plain English)

2–4 sentences from the user's point of view.

## How it works, step by step

Numbered user journey through the feature (what the user sees and taps, in order).

## How it was built

- Key files (paths) and what each contains
- Important decisions made during the build
- Commits (short list)

## QA guide — verify it yourself (plain English)

Step-by-step checks anyone can follow, each with the expected result:

| # | Do this | Expect this |
|---|---------|-------------|
| 1 |  |  |

(Every row maps to a criterion in `specs/<feature>.md` and a row in `qa/<feature>-qa.md`.)

## Diagram

```mermaid
flowchart TD
    U[User action] --> S[System behavior]
    S --> R[Result]
```

## Evidence

- Test suite: `<summary line>`
- Screenshots: paths
- QA file: X/Y rows PASS

## What's next

- Next feature (from TASKS.md) and why it comes next
- Open decisions for the user, if any
