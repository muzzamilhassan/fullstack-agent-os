---
name: build-feature
description: Implement ONE feature end-to-end through the inner delivery loop — load its EARS spec, write the implementation plan, generate the plain-English QA file before coding, implement test-first, run a two-axis code review, then execute the QA file with real evidence. Use when the user asks to build, add, or implement a feature, or when the new-project pipeline hands off a feature to build.
license: MIT
metadata:
  source: fullstack-agent-os (authored)
  category: pipeline
---

# Build Feature — the inner loop

One feature, fully done: specified → planned → QA'd (file first) → built test-first → reviewed → verified with evidence.

**Input:** `$ARGUMENTS` = feature id and/or name (e.g. `F-03` or `F-03-password-reset`).
**Context to load first:** `product/PRD.md`, `product/STANDARDS.md`, `specs/<feature>.md`, `tasks/TASKS.md` (feature's section), relevant `docs/adr/*.md`.

**Non-Claude agents:** where this file says "spawn a subagent" or "use a worktree", do the work inline / skip the worktree if unavailable. Everything else is identical.

## Step 0 — Spec check (hard gate)

- `specs/<feature>.md` exists? If not: create it now (user story + EARS criteria), run the clarify pass on it, and get user approval BEFORE any code. No spec, no code — ever.
- Feature depends on another feature (per TASKS.md) that is not done? Stop and say so.

## Step 1 — Plan (skip if tiny)

- Multi-file or unfamiliar work → run **`writing-plans`**: bite-sized 2–5-minute tasks, exact file paths, exact interfaces, exact tests. Save to `docs/plans/YYYY-MM-DD-<feature>.md`.
- Genuinely tiny (one file, one behavior, obvious test) → skip; note "plan skipped: trivial" in the report.

## Step 2 — Worktree (if git + parallel work)

- If other work is in flight or the user asked for isolation, create a worktree per **`using-git-worktrees`**. Otherwise work on a feature branch in place.

## Step 3 — QA file FIRST (before any code)

Generate `qa/<feature>-qa.md` from the spec:
1. One row per EARS criterion: the criterion verbatim → type (automated / manual / visual) → **exact verification steps in plain English** ("open /login, type a wrong password, press Sign in") → expected result → empty evidence + status columns.
2. Add a regression section: every `CONTINUE TO` criterion from the spec, plus one smoke walk of adjacent features touched by this one.
3. This file is the contract for "done". Write it now — the implementation will be checked against it.

## Step 4 — Implement test-first

Follow **`tdd`**, one criterion at a time:
1. RED: write the test that proves the next criterion (name tests after the criterion).
2. GREEN: smallest code that passes. Match `product/STANDARDS.md` patterns.
3. Commit per green (`<feature>: <criterion short-name>`), so review and rollback are surgical.
4. Follow the plan from Step 1; when reality disagrees with the plan, update the plan file, note it in the report, keep moving.
5. If you spot adjacent problems: fix ONLY if they block this feature; otherwise list them in the final report and add a backlog note to `tasks/TASKS.md`.

## Step 5 — Two-axis review

Run **`code-review`** on the feature's diff:
- **Standards axis:** does the code follow `product/STANDARDS.md`? (naming, error handling, structure, no dead code, shared logic not copy-pasted)
- **Spec axis:** does the code implement exactly what `specs/<feature>.md` says — nothing missing, nothing extra?
- Spawn a fresh-context reviewer if the host supports it; otherwise self-review against the two axes in a fresh read of the diff.
- Fix every finding before Step 6. Findings that are out of scope → backlog note.

## Step 6 — Execute the QA file with evidence

1. Walk `qa/<feature>-qa.md` top to bottom. For each row: run the automated test (quote name + result) or perform the manual/visual steps (screenshot where visual; `verification-before-completion` applies — screenshots of the real running app, not imagination).
2. Fill in Actual + Evidence + Status for every row.
3. Any FAIL: fix, re-run that row, re-run the tests it touched. Loop until every row is PASS.
4. Run the full test suite one final time — quote the summary line.

## Step 7 — Close out

1. Merge / close the worktree per the project's git conventions (finishing the branch: rebase or merge per STANDARDS.md; never force-push).
2. Update `tasks/TASKS.md`: feature tasks checked off, feature marked DONE with date.
3. Report:
   - Criteria: X/X pass (list any manual rows the user should eyeball)
   - Evidence: test suite summary, screenshots taken
   - Files touched (added/changed/deleted)
   - Commits (short list)
   - Backlog notes discovered (if any)
   - Next feature in dependency order
