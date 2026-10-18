# Feature Spec — <F-XX: Feature Name>

> Phase 3 artifact · Status: draft | approved · Priority: P0|P1|P2 · Depends on:
> This spec is a CONTRACT: Phase 5 code review checks the diff against these criteria, and the QA file mirrors them row by row.

## User story

As a <persona>, I want <capability>, so that <benefit>.

## Description

Short plain-English paragraph of the end state — what the user sees and can do. No implementation talk.

## Acceptance criteria (EARS)

Group by area (e.g. `### Signup`, `### Validation`). One testable behavior per line. Every major behavior needs a criterion — if a user journey step has no criterion, the spec is incomplete.

Event-driven (happy paths):
- `WHEN <trigger> THE SYSTEM SHALL <observable behavior>`

Error paths (use IF, not WHEN, for unwanted conditions):
- `IF <condition> THEN THE SYSTEM SHALL <error behavior>`

State rules:
- `WHILE <state> THE SYSTEM SHALL <behavior>`

Optional features:
- `WHERE <feature included> THE SYSTEM SHALL <behavior>`

Regression pins (behavior that already exists and must not change):
- `WHEN <condition> THE SYSTEM SHALL CONTINUE TO <existing behavior>`

**Writing rules:**
- Solution-free: describe what the user sees, never how the code does it. ("SHALL mark the record as deleted such that it is no longer visible" — not "SHALL soft-delete via flag column".)
- Measurable: no "fast", "nice", "user-friendly". Use concrete, checkable behavior.
- Minimal set: merge criteria that always fire together; split any criterion needing "and" for two unrelated behaviors.

## Out of scope

What this feature deliberately does NOT do (each with a one-line reason).

## Design notes (optional)

Sketches, links to ADRs, data touched — only if needed to disambiguate the criteria.
