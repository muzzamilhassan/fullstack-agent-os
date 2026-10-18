#!/usr/bin/env bash
# FullStack Agent OS installer (macOS / Linux)
# Usage: bash /path/to/fullstack-agent-os/install/install.sh [target-dir]
# Default target: current directory. Merge = overwrites library-owned files, keeps everything else.

set -euo pipefail

LIB_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-$PWD}"

copy_merged() { # src dst
    mkdir -p "$2"
    cp -R "$1"/. "$2"/
}

copy_if_absent() { # src dst
    [ -e "$2" ] || cp "$1" "$2"
}

echo ""
echo "FullStack Agent OS installer"
echo "  library: $LIB_ROOT"
echo "  target : $TARGET"
echo ""

# ---- 1. Skills -> .claude/skills (Claude Code) AND .agents/skills (everyone else) ----
# Flattened: skills/<category>/<name>/  ->  <dest>/<name>/  so every agent sees /<name>, not /<category>:<name>
copy_skills_flattened() { # src_root dst_root
    mkdir -p "$2"
    for cat_dir in "$1"/*/; do
        for skill_dir in "$cat_dir"*/; do
            [ -d "$skill_dir" ] || continue
            name="$(basename "$skill_dir")"
            mkdir -p "$2/$name"
            cp -R "$skill_dir". "$2/$name"/
        done
    done
}
for dest in ".claude/skills" ".agents/skills"; do
    copy_skills_flattened "$LIB_ROOT/skills" "$TARGET/$dest"
    echo "  skills  -> $dest"
done

# ---- 2. Role agents -> .claude/agents (Claude Code; Cursor reads these natively) ----
copy_merged "$LIB_ROOT/agents" "$TARGET/.claude/agents"
echo "  agents  -> .claude/agents"

# ---- 3. Universal instructions ----
copy_if_absent "$LIB_ROOT/AGENTS.md" "$TARGET/AGENTS.md"
echo "  AGENTS.md (kept your existing one if present)"

# ---- 4. CLAUDE.md pointer ----
copy_if_absent "$LIB_ROOT/install/CLAUDE-pointer.md" "$TARGET/CLAUDE.md"
echo "  CLAUDE.md pointer (if absent)"

# ---- 5. Gemini CLI slash commands (TOML) for the pipeline skills ----
mkdir -p "$TARGET/.gemini/commands"
for name in new-project build-feature; do
    skill_md="$TARGET/.agents/skills/$name/SKILL.md"
    if [ -f "$skill_md" ]; then
        desc="$(grep -m1 '^description:' "$skill_md" | sed 's/^description:[[:space:]]*//')"
        cat > "$TARGET/.gemini/commands/$name.toml" <<EOF
description = """$desc"""
prompt = """
Read and follow the '$name' skill at .agents/skills/$name/SKILL.md (also at .claude/skills/$name/SKILL.md). Apply it to this request, keeping AGENTS.md non-negotiables:
{{args}}
"""
EOF
        echo "  gemini  -> .gemini/commands/$name.toml"
    fi
done

# ---- 6. GitHub Copilot prompt files for the pipeline skills ----
mkdir -p "$TARGET/.github/prompts"
for name in new-project build-feature; do
    skill_md="$TARGET/.agents/skills/$name/SKILL.md"
    if [ -f "$skill_md" ]; then
        desc="$(grep -m1 '^description:' "$skill_md" | sed 's/^description:[[:space:]]*//')"
        cat > "$TARGET/.github/prompts/$name.prompt.md" <<EOF
---
description: "$desc"
---

Read and follow the '$name' skill at .agents/skills/$name/SKILL.md (also at .claude/skills/$name/SKILL.md). Apply it to this request, keeping AGENTS.md non-negotiables. The user's request that invoked this prompt contains the arguments.
EOF
        echo "  copilot -> .github/prompts/$name.prompt.md"
    fi
done

echo ""
echo "Done. Open any agent in this project and say: 'I am building ...'"
echo "Update anytime: git pull in the library, then re-run this script (merge is safe)."
