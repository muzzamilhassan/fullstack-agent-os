# FullStack Agent OS

A cross-agent skill library and delivery pipeline for fullstack engineers. Author once, install everywhere: **Claude Code, OpenAI Codex, Cursor, Google Antigravity, Gemini CLI**, GitHub Copilot, opencode, Windsurf, Cline, Zed, Amp and more — built on the open [Agent Skills standard](https://agentskills.io) (`SKILL.md`) and [AGENTS.md](https://agents.md).

Give any agent one line — *"I am building X"* — and the pipeline runs: research → PRD → plain-English feature specs (EARS) → dependency-ordered tasks → **feature-by-feature build** (each feature with a plain-English QA file, generated before coding, executed with evidence after) → convergence check → deploy guide (manual + AI-automated).

## Install

From inside your project folder:

### Option A — one command (skills into ~20 agents automatically)
```bash
npx skills add <your-github-user>/fullstack-agent-os
```
The Vercel skills CLI detects your installed agents and links/copy skills into each one's directory.

### Option B — full installer (skills + agents + instructions + command adapters)
```powershell
# Windows (PowerShell)
& "C:\path\to\fullstack-agent-os\install\install.ps1"
```
```bash
# macOS / Linux
bash /path/to/fullstack-agent-os/install/install.sh
```
Installs into the current directory:
- skills → `.claude/skills/` **and** `.agents/skills/` (the universal path every modern agent reads; Claude Code reads only `.claude/skills/`)
- role agents → `.claude/agents/` (Cursor reads these natively)
- `AGENTS.md` → project root (if absent) — the universal instructions file
- `CLAUDE.md` → 3-line pointer (if absent)
- `.gemini/commands/*.toml` + `.github/prompts/*.prompt.md` → slash-command wrappers for the two pipeline skills (Gemini CLI and Copilot)

### Option C — manual
Copy `skills/*` into `.claude/skills/` and `.agents/skills/`, copy `agents/*` into `.claude/agents/`, copy `AGENTS.md` to your project root. Done.

## Update

```bash
cd /path/to/fullstack-agent-os && git pull
```
Then re-run the installer (it merges, never deletes your local changes). Or `npx skills update` if you used Option A.

## What's inside

```
skills/     SKILL.md folders — open-spec format only, so every agent can parse them
  pipeline/   new-project, build-feature, converge-check   ← the orchestrators
  lifecycle/  grill-me, to-spec, to-prd, to-tickets, research, writing-plans,
              executing-plans, using-git-worktrees, legacy-onboard,
              debt-inventory, refactor-slice
  quality/    qa-file-generator, qa-run, tdd, systematic-debugging,
              verification-before-completion, code-review, testing-advanced
  meta/       spec-traceability, standards-discover
  backend/    database-design, auth-product, cicd-platforms, deploy-planner,
              scale-playbook
  frontend/   premium-frontend, design-tokens, layout-and-spacing, typography,
              color-and-contrast, component-library, motion, app-states, responsive,
              accessibility-engineering, rtl-arabic, visual-review-loop (+ Playwright
              screenshot script), figma-to-code
agents/     role agents (Claude format): researcher, product-manager, architect,
            implementer, qa-engineer, code-reviewer
templates/  RESEARCH, PRD, FEATURE-SPEC (EARS), QA-FILE, DEPLOY, ADR, GLOSSARY
install/    install.ps1 / install.sh / manifest.json
docs/       per-agent notes (hooks & MCP are NOT portable — per-tool recipes live here)
```

## The two pipelines

**`/new-project <one-line idea>`** — 8 gated phases, each leaving a file you can review (and that any agent can resume from):

| # | Phase | Artifact | Gate |
|---|---|---|---|
| 0 | Research (parallel web agents) | `product/RESEARCH.md` | you approve |
| 1 | Standards + project AGENTS.md | `product/STANDARDS.md` | you approve |
| 2 | PRD (end state, not journey) | `product/PRD.md` | you approve |
| 3 | Feature list + EARS specs | `specs/*.md` | you approve |
| 4 | Dependency-ordered tasks | `tasks/TASKS.md` | auto |
| 5 | Build loop — ONE feature at a time (spec → QA file → TDD → review → evidence) | code + `qa/*.md` | per feature |
| 6 | Convergence (every criterion ↔ test ↔ code) | QA summary | auto |
| 7 | Deploy plan | `deploy/DEPLOY.md` | you approve |
| 8 | Retrospective | `docs/retro.md` | — |

Say **"autopilot"** and the gates become logged decisions instead of stops.

**`/build-feature <name>`** — the single-feature inner loop: load context → plan (skip if tiny) → worktree → **QA file first** → TDD implement → two-axis review → execute QA with evidence → update task status → report.

## For existing projects

`new-project` is for greenfield. For legacy code, run the onboard flow: extract real standards into `product/STANDARDS.md`, inventory debt (dead code → shared modules), pin existing behavior with `CONTINUE TO` EARS criteria + tests, then refactor in small reviewed slices. (Dedicated skills for this arrive in phase 4 of the build plan.)

## Provenance & license

- Adopted skills are adapted from MIT-licensed repos and credited in each SKILL.md's `metadata.source`: obra/superpowers, mattpocock/skills (aihero.dev), addyosmani/agent-skills, anthropics/skills.
- Authored skills (the pipelines, templates, agents, installer) are yours.
- Repo license: MIT.

## Docs

- [BLUEPRINT](../BLUEPRINT.md) (in the workspace folder) — full design + research links
- `docs/per-agent-notes.md` — hooks/MCP per-tool recipes
- `docs/update-guide.md` — versioning and update policy
