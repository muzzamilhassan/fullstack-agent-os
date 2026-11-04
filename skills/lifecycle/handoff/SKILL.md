---
name: handoff
description: "Compact the current conversation into a handoff document for another agent or fresh session to pick up. Use when the user says \"handoff\", \"save this for the next session\", \"compact this conversation\", or when wrapping up work that another session will continue."
license: MIT
metadata:
  source: mattpocock/skills (adapted)
  category: lifecycle
---

Write a handoff document summarising the current conversation so a fresh agent can continue the work. Save to the temporary directory of the user's OS (`$TMPDIR`, else `/tmp`; `%TEMP%` on Windows) - not the current workspace.

Include a "suggested skills" section in the document, naming which skills the next agent should use.

Do not duplicate content already captured in other artifacts (specs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly. If they didn't, ask what the next session will focus on before writing.
