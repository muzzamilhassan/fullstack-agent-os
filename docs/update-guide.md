# Update Guide

## Updating the library (your machine)

```bash
cd /path/to/fullstack-agent-os
git pull
```

Then re-run the installer in each project (merge is safe: it overwrites library-owned files and keeps everything else, including your project's own skills and your edits to AGENTS.md — the installer never replaces an existing AGENTS.md or CLAUDE.md).

If you installed with `npx skills add`, use `npx skills update` instead.

## Versioning

- The library follows semver in `install/manifest.json`.
- Patch: skill text fixes. Minor: new skills/templates. Major: changes to the document layout (`specs/`, `qa/`, ...) or pipeline phases — majors list a migration note in the release message.

## Adopted skills and upstream

Adopted skills are vendored (copied once, credited in `metadata.source`). Upstream repos will keep evolving; we do NOT auto-track them. To refresh an adopted skill:

1. Diff ours vs upstream (links in each SKILL.md's metadata).
2. Re-apply the adaptation rules (open-spec frontmatter only, no plugin namespaces, our save paths).
3. Keep the `metadata.source` credit line.

## Contributing a new skill

1. Copy the folder structure of an existing skill.
2. Frontmatter: `name` (matches folder, lowercase-hyphen) + `description` (what it does AND when to use it, with trigger keywords). Nothing else — open-spec fields only.
3. Body under ~250 lines; deeper material goes in `references/` next to SKILL.md.
4. Run a real project through it before committing.
