# SKILL MAP — every skill, when it runs, and how they connect

> The one-page answer to: "a project is starting — from where, and which skill when?"

---

## 0. The 10-second decision table

| You say… | The OS runs | When |
|---|---|---|
| "I am building X" (new) | **`new-project`** | Brand-new product, from the idea |
| "Fix this bug" | **`systematic-debugging`** | Any bug, any time |
| "Build feature X" (single) | **`build-feature`** | One feature into an existing project |
| "Onboard this existing codebase" | **`legacy-onboard`** | Taking over an existing repo |
| "Clean up / pay down debt" | **`debt-inventory`** → `refactor-slice` | Existing codebase cleanup |
| "Is my project done / consistent?" | **`converge-check`** | Before calling a release done |
| "Research X" | **`research`** | Any question needing sources |

Everything else is pulled in *by* these orchestrators — the tree below shows exactly when.

---

## 1. MASTER TREE — the whole system on one map

```mermaid
flowchart TD
    START{{"How does work arrive?"}}

    START -->|"new idea / new repo"| A["🟦 new-project<br/>(8 gated phases)"]
    START -->|"existing codebase"| B["🟫 legacy-onboard"]
    START -->|"one bug"| C["🔴 systematic-debugging"]
    START -->|"one feature"| D["🟩 build-feature<br/>(inner loop)"]
    START -->|"cleanup / debt"| E["🟨 debt-inventory"]

    A --> R["Phase 0 · research"]
    A --> S["Phase 1 · standards"]
    A --> P["Phase 2 · PRD"]
    A --> SP["Phase 3 · feature specs"]
    A --> T["Phase 4 · task graph"]
    A --> BL["Phase 5 · build loop<br/>→ runs build-feature per feature"]
    A --> CV["Phase 6 · converge-check"]
    A --> DP["Phase 7 · deploy-planner"]
    A --> RT["Phase 8 · retro"]

    R -.->|skill| research
    S -.->|skill| standards-discover
    P -.->|skill| to-prd
    SP -.->|skills| to-spec
    SP -.->|skills| grill-me
    SP -.->|skills| brainstorming
    T -.->|skills| to-tickets
    T -.->|skills| writing-plans
    BL -.->|skill| build-feature
    CV -.->|skills| spec-traceability
    CV -.->|skills| drift-report
    DP -.->|skill| deploy-planner
    RT -.->|skill| retro

    B --> B1[baseline health<br/>+ real conventions]
    B1 -.->|skill| standards-discover
    B --> B2[debt list] -.->|skill| debt-inventory
    B2 --> B3["refactor slices<br/>→ refactor-slice"]

    E --> E1[ranked debt list] --> B3

    C --> C1[root cause<br/>→ fix with evidence]

    D --> INNER
```

---

## 2. THE INNER LOOP — `build-feature` (the heart)

Every feature, new or old, goes through these 8 steps. This is where most skills live.

```mermaid
flowchart TD
    S0["0 · Spec check<br/>specs/<feature>.md exists?"] -->|no| S0A["to-spec → user approves"]
    S0 -->|yes| S1
    S0A --> S1["1 · Plan<br/>writing-plans (skip if tiny)"]
    S1 --> S2["2 · Worktree<br/>using-git-worktrees"]
    S2 --> S3["3 · QA file FIRST<br/>qa-file-generator"]
    S3 --> S4["4 · Implement test-first<br/>tdd + implement-spec"]

    S4 --> UI{"UI work?"}
    UI -->|yes| FE["premium-frontend<br/>+ design-tokens · typography · layout<br/>· color · component-library · motion<br/>· app-states · responsive"]
    FE --> S4B["backend needs? → database-design<br/>auth? → auth-product"]
    UI -->|no| S4B

    S4B --> S5["5 · Two-axis review<br/>code-review (+ design-critic agent for UI)"]
    S5 --> S6["6 · Execute QA file<br/>qa-run + visual-review-loop"]
    S6 -->|FAIL| FIX["fix → re-run failed rows<br/>+ regression rows"] --> S6
    S6 -->|all PASS| S7["7 · Close out<br/>finish branch · tick TASKS<br/>update FEATURES.md + QA-REPORT.md"]
    S7 --> S8["8 · Feature report<br/>+ PROPER STOP"]
```

**Skills pulled in during step 4, by need:**

| Need | Skill |
|---|---|
| Fresh subagent per task | `subagent-driven-development` |
| Independent tasks in parallel (worktrees) | `dispatching-parallel-agents` |
| Work too big for one session | `wayfinder` |
| End a session cleanly | `handoff` |
| API design decisions | `api-and-interface-design` |
| Auth/permissions | `auth-product` |
| Schema/migrations | `database-design` |
| Hand-drawn look needed? Never — icons | `component-library` (icon-library rule) |

---

## 3. FRONTEND QUALITY — what runs for any UI surface

```mermaid
flowchart LR
    PF["premium-frontend<br/>(orchestrator: token plan → self-critique)"] --> DT[design-tokens]
    PF --> TY[typography]
    PF --> CO[color-and-contrast]
    PF --> LA[layout-and-spacing]
    PF --> CL[component-library]
    PF --> MO[motion]
    PF --> AS[app-states]
    PF --> RE[responsive]
    PF --> AE[accessibility-engineering]
    PF --> RA[rtl-arabic]
    PF --> FC[figma-to-code]
    PF --> VRL["visual-review-loop<br/>MANDATORY before done"]
    VRL --> DC[design-critic agent]
```

---

## 4. THE SUPPORT LAYER — skills that run between features

```mermaid
flowchart TD
    AFTER[Between features / releases]

    AFTER --> ARC["improve-codebase-architecture<br/>find deepening opportunities"]
    AFTER --> TEST["testing-advanced<br/>visual regression · contract · load · flaky"]
    AFTER --> TRI["triage<br/>burn down the issue queue"]
    AFTER --> OBS["observability-and-instrumentation<br/>logging · metrics · alerts"]
    AFTER --> SEC["security-and-hardening<br/>auth · secrets · OWASP pass"]
    AFTER --> SCALE["scale-playbook<br/>when real signals appear"]
    AFTER --> CI["cicd-platforms<br/>pipeline + deploy automation"]

    AFTER --> DRIFT["drift-report<br/>docs vs code consistency"]
    AFTER --> DRL["design-review-loop<br/>multi-phase design-doc review"]
    AFTER --> WB["writing-skills<br/>when a new skill is needed"]
    AFTER --> WFA["writing-for-agents<br/>when docs are FOR agents"]
```

---

## 5. THE META LAYER — skills about the OS itself

| Skill | Runs when |
|---|---|
| `skill-creator` (pattern) | Adding a new skill to the OS |
| `writing-skills` | Same job, superpowers doctrine |
| `writing-for-agents` | Writing docs/files that agents consume |
| `project-scaffold` | New project scaffold structure + toolchain |
| `spec-traceability` | Proving criterion ↔ test ↔ code coverage |
| `drift-report` | Proving docs still match reality |

---

## 6. THE ROLE AGENTS — who the pipelines spawn

| Agent | Spawned by | Does |
|---|---|---|
| `researcher` | new-project Phase 0 | cited web research |
| `product-manager` | Phase 2–3 | PRD + EARS specs |
| `architect` | risky design work | structure + ADRs |
| `implementer` | build-feature Step 4 | one task, test-first |
| `qa-engineer` | build-feature Step 6 | executes QA file with evidence |
| `code-reviewer` | build-feature Step 5 | two-axis review |
| `design-critic` | visual-review-loop | screenshots vs brief, APPROVE/REVISE |

---

## 7. The golden path (read this if nothing else)

```
"I am building X"
  → new-project
    → research (3 agents) ────────────── ✋ you approve
    → standards ──────────────────────── ✋ you approve
    → PRD ────────────────────────────── ✋ you approve
    → specs (EARS) ───────────────────── ✋ you approve
    → task graph
    → FOR EACH FEATURE:
        build-feature
          → QA file (before code) → TDD build → review
          → QA executed with evidence → report → ✋ you approve
    → converge-check (everything ↔ specs)
    → deploy-planner ─────────────────── ✋ you approve
```

Every ✋ is a hard stop with a report. Everything between stops is skills doing their jobs — the tree above says which.
