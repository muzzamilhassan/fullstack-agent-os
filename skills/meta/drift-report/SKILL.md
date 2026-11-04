---
name: drift-report
description: Runs drift detection across every design document in the repository — specs in specs/, ADRs in docs/adr/, plans in docs/plans/, reference docs in docs/, and READMEs — verifying each document's claims against the actual code in apps/ and packages/ and writing one actionable inconsistency report. Use after refactors, before releases, when docs and code feel out of sync, or when the user mentions doc drift, documentation drift, spec consistency, a docs audit, or a README audit.
license: Apache-2.0
metadata:
  source: google/elephant-goldfish-model (adapted)
  category: meta
---

# Drift Report

Detects drift between the documented system and the real one. The agent
reviews every design document and checks its claims against the actual code.
The output is a single actionable report of inconsistencies — nothing is
fixed; the report is the deliverable.

## Guidance

- **Rigor:** high. Search for reasons the docs and code disagree; do not
  search for reasons they agree.
- **Read liberally:** drift hides in details. Read entire documents and the
  code paths they reference, not summaries.
- **Sequential processing:** process documents one at a time, in order,
  appending each document's findings to the report before moving on. Do not
  batch. A long session must never end with findings still unwritten.

## Tasks

1. Check the user's input and ask for clarification if needed. Then follow
   these steps closely, without skipping any.
2. List all design documents in the repository: specs under `specs/`, ADRs
   under `docs/adr/`, plans under `docs/plans/`, other docs under `docs/`,
   plus READMEs at the repo and package roots.
3. Start at the first document in the list. For each one:
   1. **Contextualize** — what part of the system the document claims to
      describe.
   2. **Locate** — find the source under `apps/` and `packages/` that
      implements (or should implement) the documented behavior.
   3. **Verify** — check each significant claim: commands, flags, defaults,
      file and module names, API signatures, configuration keys,
      architecture and data-flow descriptions, limits and quotas.
   4. **Detect drift** — outdated claims; removed, renamed, or moved
      features still documented; shipped behavior missing from docs;
      contradictions with ADRs or sibling documents.
   5. **Filter noise** — omit anything clearly correct or harmless. Focus
      on actionable drift a maintainer would fix.
   6. **Append** the findings for that document to the report file, then
      move to the next document.

## Report format

Write all findings to a single `{YYYY-MM-DD}_DRIFT_REPORT.md` in the
repository root, using exactly this structure per finding:

```markdown
## {document path}

### {drift finding — short title}
{description with file:line references to both the document and the code}
```

One `## {document path}` section per reviewed document, in the order
reviewed. A document with no findings still gets its section with an
explicit "No drift found" line — in this report, silence must mean "not
reviewed yet", never "all clear".

## Notes

- Cross-document contradictions count as drift too (a spec says X, an ADR
  says not-X); report both locations.
- If a claim cannot be verified because the referenced code is genuinely
  absent, report it as drift — that is exactly the inconsistency this skill
  exists to surface.
- Do not fix anything as part of this skill. Fixes are a separate,
  user-approved task.
