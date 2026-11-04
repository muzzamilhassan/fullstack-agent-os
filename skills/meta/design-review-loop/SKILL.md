---
name: design-review-loop
description: Runs an antagonistic multi-agent review loop over a design document, spec, ADR, plan, or README — fresh-context reviewer subagents audit the document in phases (zoom-out, comprehension, design critique, structural, style, implementation readiness), findings are consolidated and contested, approved fixes are applied, and the loop repeats until the document converges. Use before writing a plan from a spec, after major design changes, or when the user asks to review design docs, audit a spec, run a spec consistency or design critique pass, or do a README audit.
license: Apache-2.0
metadata:
  source: google/elephant-goldfish-model (adapted)
  category: meta
---

# Design Review Loop

Multi-agent review of one design document, run as a loop. Isolated
fresh-context reviewers attack the document; a persistent resolver judges
their findings and applies only approved fixes; the loop repeats until the
document converges. Reviewers never accumulate context between rounds; the
resolver never loses it. That asymmetry is the point — every round, reviewers
see the document the way a new engineer would, for the first time.

## Inputs (gather at start; ask for anything missing)

| Input | Required | Meaning |
|-------|----------|---------|
| `target` | Yes | File or directory to review. Design docs live in `specs/`, `docs/`, ADRs in `docs/adr/`, plans in `docs/plans/`; READMEs at repo or package roots are equally valid targets. |
| `semantic-target` | No | A sub-section, requirement set, or concern to focus on (default: full document). |
| `reviewers` | Yes | One or more reviewer persona briefs (see below) — inline text or a path to a file holding the brief. |
| `standards` | Yes | A qualitative standards rubric the reviewers audit against — inline or a path to a rubric file. |
| `context-files` | No | Reading list reviewers receive: related ADRs, sibling specs, relevant source under `apps/` and `packages/`, prior review reports. |

## Default reviewer personas

When the caller does not supply reviewers, build the swarm from these
personas, one subagent each, listed in resolution priority order:

1. **Zoom-out reviewer** — reads first for the big picture: does the document
   state what is being built and why, is the overall shape right, are the
   right problems attacked. No nitpicks at this altitude.
2. **Comprehension reviewer** — reads as a new engineer who must implement
   tomorrow; every ambiguity, undefined term, and jumped inference is a
   finding.
3. **Design critic** — attacks the decisions: missing alternatives,
   unjustified trade-offs, unexamined failure modes, scope creep.
4. **Structural reviewer** — completeness and ordering of sections; missing
   non-goals, rollout, testing, or operations content.
5. **Style reviewer** — plain English, active voice, no marketing language,
   consistent terminology.
6. **Implementation-readiness reviewer** — cross-checks claims against the
   code in `apps/` and `packages/` and existing ADRs; flags promises the
   codebase cannot keep.

Run the swarm in parallel; the resolver processes findings in the order above
so structural problems are settled before wording.

## Execution workflow

### Step 1: Intake and configuration

1. Resolve all inputs above. If `reviewers` or `standards` are missing,
   propose the defaults and confirm before starting.
2. Confirm `target` exists. If it is a directory, list its documents and
   confirm the concrete file(s) to review this run.
3. Restate the loop configuration (round cap, reviewers, standards) in one
   short paragraph before spawning anything.

### Step 2: Sharpening loop

Run rounds until converged (rules in 2.4). Each round has four phases.

#### 2.1 Unconditional target resolution

The resolver (you, holding full context) resolves the review target before
any reviewer is spawned — every round, no exceptions:

- Read the current state of `target` end to end.
- If `semantic-target` is set, map it to concrete sections and note the
  mapping in the round brief.
- Assemble the reviewer packet: target content (or section list + paths),
  the standards rubric, the persona briefs, and the `context-files` list.
- Never hand a reviewer a stale or partial target because you read it in a
  previous round. Re-read every round.

#### 2.2 Review swarm execution

- Spawn **one fresh subagent per reviewer persona**. Each subagent starts
  with zero memory of prior rounds: only the packet from 2.1 plus its
  persona brief. This is what keeps the review antagonistic — reviewers
  cannot grow fond of the document.
- **Hierarchical dispatch** (preferred): one dispatcher subagent receives
  the packet and all persona briefs, spawns the reviewer subagents, and
  returns one consolidated findings report. Use it when reviewers share
  most of their packet; it keeps your own context small.
- **Direct dispatch** (fallback): spawn reviewer subagents yourself when
  reviewers need distinctly different packets.
- Each reviewer returns findings in exactly this format:

  ```
  ## {reviewer persona}

  ### {finding title}
  {description with file:line references into the target}
  Severity: critical | major | minor
  ```

- Severity meanings: **critical** — the document would mislead
  implementation; **major** — a decision or section is unjustified or
  missing; **minor** — clarity, style, wording.
- **Failed reviewer rule:** if a reviewer subagent returns nothing usable,
  respawn it once with a leaner packet. If it fails again, record it as an
  unresolved review gap in the round report and continue — never silently
  drop a reviewer.
- Reviewers judge only; they never edit the document.

#### 2.3 Aggregated resolution hand-off

The resolver receives the consolidated findings and assigns each exactly one
action:

- **CONTEST** — the finding is wrong, duplicates another, or conflicts with
  a decision recorded elsewhere (cite the ADR/spec line). Contested
  findings are logged with the reason and are not applied. When a finding
  rests on a factual claim about the code, verify the claim in `apps/` or
  `packages/` before accepting or contesting it.
- **PROPOSE FIX** — the finding stands. Write the concrete fix: exact
  replacement text, the section to add or delete, or a restructure
  instruction.

Then:

1. Write a round report `review-round-{N}.md` next to the target (or in
   `docs/` when the target sits outside a docs folder): findings table, the
   CONTEST / PROPOSE FIX decision for each, and open questions for the user.
2. **Decision gate:** present the proposed fixes to the user (or the
   orchestrating agent) as an approve/reject list. Apply **only** approved
   fixes, editing `target` directly. A finding without a decision is not an
   approval — hold it for the next round.
3. Contested and rejected findings stay logged with their reasons; they must
   not silently reappear next round unless new evidence arrives.

#### 2.4 Iteration check

After fixes are applied, decide whether to run another round:

- Findings settled in earlier rounds (fixed, contested, rejected) are
  recorded and excluded from the next round's brief.
- **Clean round** = no new critical or major findings. One clean round ends
  the loop. A minor-only round may also end the loop if the user agrees the
  remaining items are not worth another round.
- Hard cap: **5 rounds**. At the cap, stop and report remaining findings
  even if unresolved.
- **Churn check:** if a round produces findings that contradict a previous
  round's applied fixes, stop and surface the conflict to the user instead
  of oscillating.
- **Turn-taking:** when the same persona keeps raising the same class of
  finding, assign a different persona to re-examine that area rather than
  rerunning the identical brief.

### Step 3: Output boundary

The loop produces exactly:

1. The reviewed `target` with approved fixes applied.
2. The round reports (findings, decisions, unresolved gaps).
3. A final summary: rounds run, findings by severity and outcome (fixed /
   contested / rejected / open), and any questions for the user.

Nothing else. Do not write derived artifacts — no rewritten spec, no new
ADR, no plan. That is other skills' work.

## Conduct rules (for you and every reviewer)

- Plain English, short sentences, no filler.
- Critique before praise; no glazing. "Looks good" must name what was
  checked.
- Every finding is falsifiable: a file:line reference into the target or
  context files, or it does not count.
- Stress-test the design: what breaks first, what is assumed, what is left
  unspecified.
- Reviewers produce report artifacts only — no drive-by edits to code or
  other docs.
