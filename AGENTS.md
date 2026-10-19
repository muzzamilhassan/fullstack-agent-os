# FullStack Agent OS — Project Instructions

This project uses the **FullStack Agent OS** skill library (installed in `.claude/skills/` and `.agents/skills/`). Skills are auto-discovered by your agent. Follow the routing table below and the non-negotiables always.

## Routing — what to run when

| User says something like... | Run this skill |
|---|---|
| "I'm building X", "new project", "I have an idea" | `new-project` |
| "build / add / implement feature X" | `build-feature` |
| "write a spec", "turn this into a spec" | `to-spec` |
| "write a PRD", "product requirements" | `to-prd` |
| "break this into tickets / tasks" | `to-tickets` |
| "research X", "find out about X" | `research` |
| "plan the implementation", "how do we build this" | `writing-plans` |
| "execute the plan", "start on the plan" | `executing-plans` |
| "TDD", "test first", "write tests" | `tdd` |
| "debug this", "this is broken", any bug report | `systematic-debugging` |
| "review this code", "check this PR/diff" | `code-review` |
| Before claiming ANY work is done | `verification-before-completion` |
| "worktree", "parallel work", "isolate this" | `using-git-worktrees` |
| "generate the QA file / test plan for this feature" | `qa-file-generator` |
| "run the QA / verify this feature works" | `qa-run` |
| "are we done", "what's left", convergence / coverage check | `converge-check` (uses `spec-traceability`) |
| "flaky tests", "visual regression", "load testing", testing strategy | `testing-advanced` |
| UI / design / frontend / "make it look good" — any visual work | `premium-frontend` (finish with `visual-review-loop`) |
| RTL, Arabic, bilingual layout | `rtl-arabic` |
| accessibility / a11y / WCAG | `accessibility-engineering` |
| implement a Figma design | `figma-to-code` |
| "existing project", "take over this codebase", onboarding | `legacy-onboard` |
| "tech debt", "dead code", "cleanup", "deduplicate" | `debt-inventory` (execute via `refactor-slice`) |
| "refactor" (behavior-preserving change) | `refactor-slice` |
| "capture/document this project's standards" | `standards-discover` |
| database / schema / migrations design | `database-design` |
| auth, login, permissions, OAuth, multi-tenant | `auth-product` |
| CI/CD, pipeline, GitHub Actions, builds | `cicd-platforms` |
| deploy, production, "how do we ship this" | `deploy-planner` |
| scale, performance, slow app, traffic | `scale-playbook` |

If a named skill is not installed, continue with the process described in this file and tell the user which skill was missing.

## Non-negotiables (apply to ALL work, even without a skill)

1. **Verify before done.** Never say "done", "fixed", or "working" without showing running evidence — test output, build output, or a screenshot. No "should work".
2. **One feature at a time.** Finish, test, and get sign-off on the current feature before starting the next one.
3. **Specs before code.** Every feature has `specs/<feature>.md` with acceptance criteria in EARS format (below), written in plain English BEFORE implementation. The user approves the spec first.
4. **QA in plain English.** Every feature gets `qa/<feature>-qa.md`: each criterion → exact verification steps a human can follow → evidence (test name, screenshot, log line). Generated before coding, executed after.
5. **Tests pin behavior.** No refactor or cleanup without a passing test that covers the behavior being touched (`CONTINUE TO` criteria). Old behavior must keep working.
6. **Simple senior code.** Public logic lives in one shared module, not copy-pasted. Dead code is deleted, not commented out. No speculative abstractions (YAGNI). Match the file you are editing.
7. **Files are the state.** Progress lives in the document layout below, not in chat memory. Update the file, then report. Any agent (or a fresh session) must be able to continue from the files alone.
8. **Professional UI primitives only.** Icons come from the project's installed icon library (e.g. lucide-react) — never hand-drawn or AI-invented inline SVG paths. UI controls come from the project's component system. One icon family per project, consistent size/stroke.

## EARS — plain-English acceptance criteria format

Every feature's `specs/<feature>.md` uses these forms, one testable behavior per line:

- `WHEN <trigger> THE SYSTEM SHALL <behavior>` — event-driven happy paths
- `IF <condition> THEN THE SYSTEM SHALL <error behavior>` — error paths
- `WHILE <state> THE SYSTEM SHALL <behavior>` — state rules
- `WHERE <optional feature included> THE SYSTEM SHALL <behavior>` — optional features
- `WHEN <condition> THE SYSTEM SHALL CONTINUE TO <existing behavior>` — regression pins for behavior that must not change

Write criteria solution-free: say what the user sees, not how the code does it.

## Project document layout (created by `new-project`, extended by every phase)

```
product/RESEARCH.md      competitor + tech-stack research with sources
product/PRD.md           end-state product requirements
product/STANDARDS.md     THIS project's conventions (code style, testing, errors, git)
specs/<feature>.md       EARS acceptance criteria per feature
tasks/TASKS.md           dependency-ordered task graph with status
qa/<feature>-qa.md       plain-English QA checklist + evidence per feature
deploy/DEPLOY.md         manual deploy steps + agent-automated deploy steps + rollback
docs/plans/              implementation plans
docs/adr/                architecture decision records
docs/GLOSSARY.md         the project's naming truth
```

## Working rules

- Do what was asked, nothing more. If you notice adjacent problems, list them in the report instead of fixing them unasked.
- Fresh context beats long context: when the host tool can spawn subagents, delegate research and review; otherwise do it inline.
- Long phases are run as separate short sessions when the user prefers — the files above carry the state between sessions.
- The user may say **"autopilot"**: then the approval gates inside pipeline skills become logged decisions instead of stops, and everything else stays the same.
