# Per-Agent Notes — hooks, MCP, and tool-specific behavior

Skills, role agents, and `AGENTS.md` are portable. **Hooks and MCP are NOT** — every tool uses a different file, event set, and casing. Verified 2026-10-18; re-check each tool's docs when you touch these.

## Where skills/agents/instructions live (reference)

| Tool | Skills (project) | Agents | Instructions |
|------|------------------|--------|--------------|
| Claude Code | `.claude/skills/` (does NOT read `.agents/skills/`) | `.claude/agents/` | `CLAUDE.md`, falls back to `AGENTS.md` (v2.1.277+) |
| Codex CLI | `.agents/skills/` | — | `AGENTS.md` (32 KiB default cap — keep it lean) |
| Cursor | `.cursor/skills/` or `.agents/skills/` (also reads `.claude/skills/`) | reads `.claude/agents/` natively | `AGENTS.md` + optional `.cursor/rules/*.mdc` |
| Antigravity | `.agents/skills/` | `.agents/agents/` | `AGENTS.md`; rules need `trigger:` frontmatter |
| Gemini CLI | `.gemini/skills/` or `.agents/skills/` | — | `GEMINI.md` (can add AGENTS.md via `context.fileName`) |
| Copilot | `.github/skills/` or `.agents/skills/` | `.github/agents/` | `.github/copilot-instructions.md` + AGENTS.md |
| opencode | `.opencode/skills/` or `.agents/skills/` | `.opencode/agents/` | `AGENTS.md` |
| Windsurf | `.devin/skills/` (fallback `.windsurf/skills/`) | — | `AGENTS.md`, `.devin/rules/` |
| Cline | `.cline/skills/` (also `.claude/skills/`) | — | `.clinerules/`, reads AGENTS.md |
| Zed | `.agents/skills/` (flat only) | — | first-match list incl. `AGENTS.md` |
| Amp | `.agents/skills/` | — | `AGENTS.md` |

## Git guardrails (hooks) — per-tool recipes

Recommended: block `push --force` to main, `reset --hard` on main, `clean` without confirmation. Exit code 2 = block (Claude Code, Cursor, Codex, Windsurf, Copilot).

**Claude Code** — `.claude/settings.json`:
```json
{ "hooks": { "PreToolUse": [ { "matcher": "Bash", "hooks": [ { "type": "command", "command": "node .agents-scripts/guard-git.js" } ] } ] } }
```
**Cursor** — `.cursor/hooks.json`: `{ "version": 1, "hooks": { "beforeShellExecution": [ { "command": "node .agents-scripts/guard-git.js" } ] } }`
**Codex** — `.codex/hooks.json` or `[hooks]` in `config.toml` (same event style as Claude).
**Copilot** — `.github/hooks/*.json` (`version: 1`, `preToolUse`).
**Gemini CLI** — `hooks` key in `.gemini/settings.json` (`BeforeTool`). **Antigravity** — `.agents/hooks.json` (`PreToolUse`, camelCase JSON).
**opencode/Cline** — JS/TS plugins, not JSON (`.opencode/plugins/`, `~/.cline/plugins/`).

Write one shared guard script (e.g. `.agents-scripts/guard-git.js`) that inspects the command on stdin/stdarg and exits 2 on dangerous patterns — then point each tool's config at it.

## MCP servers — same shape, different files

| Tool | File |
|------|------|
| Claude Code | `.mcp.json` (project root) |
| Cursor | `.cursor/mcp.json` |
| Gemini CLI | `mcpServers` in `.gemini/settings.json` |
| Antigravity | `.agents/mcp_config.json` |
| Codex | `mcp_servers` tables in `config.toml` |
| Copilot | `.mcp.json` + `.github/mcp.json` |
| opencode | `"mcp"` key in `opencode.json` |
| Zed | `"context_servers"` in `settings.json` |

Recommended for frontend work (premium-frontend pack, phase 3): Playwright MCP for interactive browser steps; scripted Playwright CLI for the visual-review-loop (more token-efficient).

## Behavior quirks that matter

- **Codex 32 KiB AGENTS.md cap:** keep root AGENTS.md lean; details belong in skills (loaded on demand).
- **Antigravity rules** need `trigger:` frontmatter and 24 KB/file limit; workflows were deprecated Oct 2026 — use skills, never workflows.
- **Zed** skills folders are flat (no nested references).
- **Cline:** global skills beat project skills on name clash — keep names unique.
- **GLM/Kimi/MiniMax/Qwen** plans run inside Claude Code/Cline/etc. via `ANTHROPIC_BASE_URL` — they inherit everything this library installs; nothing extra needed.
- **Aider:** no skills support; it still benefits from `AGENTS.md` via `read:` in `.aider.conf.yml`.
