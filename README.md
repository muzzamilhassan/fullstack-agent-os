# FullStack Agent OS

**One operating system for AI coding agents.** Install it into any project, tell any agent *"I am building X"*, and the same professional pipeline runs everywhere: research → PRD → plain-English specs → feature-by-feature build → QA with evidence → deploy plan.

Works with **Claude Code, OpenAI Codex, Cursor, Google Antigravity, Gemini CLI, GitHub Copilot, opencode, Windsurf, Cline, Zed, Amp** and more — built on the open [Agent Skills](https://agentskills.io) standard (`SKILL.md`) and [AGENTS.md](https://agents.md).

```mermaid
flowchart LR
    I["One line: I am building X"] --> P[Pipeline takes over]
    P --> R[Research · competitors + stack]
    P --> D[PRD + feature specs in plain English]
    P --> B[Build features ONE at a time]
    B --> Q[QA file per feature · tests · evidence]
    Q --> DP[Deploy guide manual + agent]
    P -.-> U[(You approve at every gate)]
```

---

## What's inside

| Piece | Count | What it gives the agent |
|---|---|---|
| Skills | 55 | research, specs (EARS), TDD, debugging, code review, QA generator, accessibility, RTL/Arabic, CI/CD, database design, scaling… |
| Role agents | 7 | researcher, product manager, architect, implementer, QA engineer, code reviewer, design critic |
| Templates | 9 | research report, PRD, feature spec, QA file, deploy guide, ADR, glossary, phase report, feature report |
| Pipelines | 2 | `/new-project` (8 gated phases) · `/build-feature` (the inner loop) + `/scale`-style path for existing code |
| Installer | 1 | puts the right files in the right place for every agent |

**Rules it enforces on every agent:** verify before claiming done (evidence, not "should work") · one feature at a time · plain-English EARS spec before code · a QA file per feature · hard stop + report after every phase and feature · no secrets in code · phone-first UI.

---

## ✅ Using it in a NEW project (step by step)

**You need:** Node 24+, pnpm (`npm i -g pnpm`), and any of the supported agents.

### Step 1 — Get the OS
```bash
git clone https://github.com/muzzamilhassan/fullstack-agent-os.git
```

### Step 2 — Create your project folder and install
```bash
mkdir my-new-app && cd my-new-app
git init
& "C:\path\to\fullstack-agent-os\install\install.ps1"     # Windows
bash /path/to/fullstack-agent-os/install/install.sh       # macOS / Linux
```
This copies 55 skills into `.claude/skills/` **and** `.agents/skills/`, 7 role agents into `.claude/agents/`, and writes `AGENTS.md` — the universal instructions every agent reads.

### Step 3 — Open your agent and give it ONE line
Open Claude Code / Codex / Cursor / Antigravity in this folder and say:
> I am building a small recipe organizer web app

The agent finds the `new-project` pipeline and starts **Phase 0: research** (parallel web research on competitors and tech stacks).

### Step 4 — Approve at the gates
The pipeline stops for your decision after every phase. Each stop shows you one artifact:
research → standards → PRD → feature specs (EARS) → task graph → **build loop** → convergence → deploy plan.

In the build loop, **each feature runs the same inner loop**: plan → QA file (plain English, written *before* code) → test-first implementation → two-axis code review → QA executed with evidence → a feature report you can read.

**Autopilot:** say `run on autopilot` and the gates become logged decisions instead of stops.

### Step 5 — Keep track
- `docs/FEATURES.md` — every feature, its status, and links to its plain-English guide
- `qa/QA-REPORT.md` — the manual test pack for a human QA tester (grows per feature)
- `docs/feature-reports/<id>-done.md` — step-by-step guide + QA steps per feature
- `docs/phase-reports/PHASE-N-done.md` — what happened each phase, with diagrams

---

## 🔧 Using it in an EXISTING project

Same install, different first move. The OS never rewrites your project — it learns it first.

### Step 1 — Install into the project
Run the same installer **inside your existing repo** (it merges; it never deletes your files, and it will not overwrite an existing `AGENTS.md`).

### Step 2 — Let the agent learn your codebase (no changes made)
> Onboard this existing project: follow the legacy-onboard skill. Run the build and tests to record baseline health, extract the conventions the code actually follows into product/STANDARDS.md, write the project AGENTS.md and docs/GLOSSARY.md, and list what you found in docs/BASELINE.md. Do not change any code.

### Step 3 — Inventory the debt
> Run debt-inventory: find dead code (verify zero references), duplicated logic that should become shared modules, and hotspot files. Write docs/DEBT.md ranked by risk × change frequency.

### Step 4 — Work the plan safely
> Take the first item from docs/DEBT.md and run refactor-slice: pin the current behavior with tests first, then refactor in small reviewed commits.

Everything else (new features, CI/CD via `cicd-platforms`, database changes via `database-design`, scaling via `scale-playbook`) now runs through the same skills — with your codebase's real conventions, not invented ones.

---

## 👥 How anyone can use it in their own repo

1. **Clone this OS repo** anywhere on your machine:
   ```bash
   git clone https://github.com/muzzamilhassan/fullstack-agent-os.git
   ```
2. **Install into any project** (new or existing) with the installer for your OS — see Step 2 above.
3. **Open any supported agent** in that project. The skills are auto-discovered; `AGENTS.md` gives it the pipeline.
4. **Say what you want** using normal words — the routing table in `AGENTS.md` maps your sentence to the right skill (e.g. "build X" → build-feature, "debug this" → systematic-debugging, "research Y" → research).
5. **Update anytime**: `git pull` inside the OS clone, then re-run the installer (merge is safe). Or, if the repo is public, `npx skills add muzzamilhassan/fullstack-agent-os` installs the skills into ~20 agents automatically.

> Private repo note: `npx skills add` from GitHub works best with public repos. For a private OS, clone + installer (Option B) is the reliable path.

---

## What gets installed where

| Installed | Path | Who reads it |
|---|---|---|
| Skills | `.claude/skills/` **and** `.agents/skills/` | Claude Code / everyone else |
| Role agents | `.claude/agents/` | Claude Code (Cursor reads them natively) |
| Instructions | `AGENTS.md` at project root | Codex, Cursor, Antigravity, Copilot, opencode, Zed, Windsurf, Kimi, Jules, Claude (fallback) |
| Pointer | `CLAUDE.md` (if absent) | Claude Code |
| Slash commands | `.gemini/commands/*.toml`, `.github/prompts/*.prompt.md` | Gemini CLI, Copilot |

Hooks and MCP are **not** auto-installed (they differ per tool) — per-tool recipes live in `docs/per-agent-notes.md`.

---

## The skills (highlights)

| Area | Skills |
|---|---|
| Pipeline | new-project · build-feature · converge-check |
| Lifecycle | grill-me · to-spec · to-prd · to-tickets · research · writing-plans · executing-plans · using-git-worktrees · legacy-onboard · debt-inventory · refactor-slice · brainstorming · implement-spec · wayfinder · handoff · triage · finishing-a-development-branch · subagent-driven-development · dispatching-parallel-agents |
| Quality | qa-file-generator · qa-run · tdd · systematic-debugging · verification-before-completion · code-review · testing-advanced · improve-codebase-architecture |
| Backend | database-design · auth-product · cicd-platforms · deploy-planner · scale-playbook |
| Frontend | premium-frontend + 12 sub-skills (design tokens, typography, accessibility, RTL/Arabic, visual-review-loop…) |
| Meta | spec-traceability · standards-discover · design-review-loop · drift-report · writing-skills · writing-for-agents · retro |

Adopted skills are adapted from open-source repos and credited in each `SKILL.md` (obra/superpowers, mattpocock/skills, google/elephant-goldfish-model — Apache-2.0, addyosmani/agent-skills, anthropics/skills).

---

## Repo structure

```
skills/        the 41 skills (open-spec SKILL.md — every agent can parse them)
agents/        7 role agents
templates/     9 document templates the pipelines fill in
install/       install.ps1 · install.sh · manifest.json
docs/          per-agent notes (hooks/MCP) · update guide
```

## Requirements

Node 24+ · pnpm (for projects that use the monorepo scaffold) · any supported agent · Playwright only when you use the visual-review-loop (`npx playwright install chromium`).

## License

MIT. Adopted skills remain credited to their authors in each SKILL.md.
