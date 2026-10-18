# FullStack Agent OS installer (Windows PowerShell)
# Usage:  & "C:\path\to\fullstack-agent-os\install\install.ps1" [-Target "C:\path\to\your-project"]
# Default target: the current directory. Merge = overwrites library-owned files, keeps everything else.

param(
    [string]$Target = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$LibRoot = Split-Path -Parent $PSScriptRoot   # repo root = parent of install/

function Copy-Merged([string]$Src, [string]$Dst) {
    if (-not (Test-Path $Dst)) { New-Item -ItemType Directory -Path $Dst -Force | Out-Null }
    Copy-Item -Path (Join-Path $Src "*") -Destination $Dst -Recurse -Force
}

function Copy-IfAbsent([string]$Src, [string]$Dst) {
    if (-not (Test-Path $Dst)) { Copy-Item -Path $Src -Destination $Dst }
}

Write-Host ""
Write-Host "FullStack Agent OS installer" -ForegroundColor Cyan
Write-Host "  library: $LibRoot"
Write-Host "  target : $Target"
Write-Host ""

# ---- 1. Skills -> .claude/skills (Claude Code) AND .agents/skills (everyone else) ----
# Flattened: skills/<category>/<name>/  ->  <dest>/<name>/  so every agent sees /<name>, not /<category>:<name>
function Copy-SkillsFlattened([string]$SrcRoot, [string]$DstRoot) {
    if (-not (Test-Path $DstRoot)) { New-Item -ItemType Directory -Path $DstRoot -Force | Out-Null }
    Get-ChildItem -Path $SrcRoot -Directory | ForEach-Object {
        Get-ChildItem -Path $_.FullName -Directory | ForEach-Object {
            $dest = Join-Path $DstRoot $_.Name
            if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest -Force | Out-Null }
            Copy-Item -Path (Join-Path $_.FullName "*") -Destination $dest -Recurse -Force
        }
    }
}
foreach ($dest in @(".claude\skills", ".agents\skills")) {
    Copy-SkillsFlattened -SrcRoot (Join-Path $LibRoot "skills") -DstRoot (Join-Path $Target $dest)
    Write-Host "  skills  -> $dest" -ForegroundColor Green
}

# ---- 2. Role agents -> .claude/agents (Claude Code; Cursor reads these natively) ----
Copy-Merged -Src (Join-Path $LibRoot "agents") -Dst (Join-Path $Target ".claude\agents")
Write-Host "  agents  -> .claude\agents" -ForegroundColor Green

# ---- 3. Universal instructions ----
Copy-IfAbsent -Src (Join-Path $LibRoot "AGENTS.md") -Dst (Join-Path $Target "AGENTS.md")
Write-Host "  AGENTS.md (kept your existing one if present)" -ForegroundColor Green

# ---- 4. CLAUDE.md pointer (Claude Code reads AGENTS.md natively since v2.1.277) ----
Copy-IfAbsent -Src (Join-Path $LibRoot "install\CLAUDE-pointer.md") -Dst (Join-Path $Target "CLAUDE.md")
Write-Host "  CLAUDE.md pointer (if absent)" -ForegroundColor Green

# ---- 5. Gemini CLI slash commands (TOML) for the pipeline skills ----
$pipelineSkills = @("new-project", "build-feature")
$geminiDir = Join-Path $Target ".gemini\commands"
New-Item -ItemType Directory -Path $geminiDir -Force | Out-Null
foreach ($name in $pipelineSkills) {
    $skillMd = Join-Path $Target ".agents\skills\$name\SKILL.md"
    if (Test-Path $skillMd) {
        $desc = (Select-String -Path $skillMd -Pattern '^description:\s*(.+)$' | Select-Object -First 1).Matches.Groups[1].Value
        $toml = @"
description = "$desc"
prompt = """
Read and follow the '$name' skill at .agents/skills/$name/SKILL.md (also at .claude/skills/$name/SKILL.md). Apply it to this request, keeping AGENTS.md non-negotiables:
{{args}}
"""
"@
        [System.IO.File]::WriteAllText((Join-Path $geminiDir "$name.toml"), $toml, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host "  gemini  -> .gemini\commands\$name.toml" -ForegroundColor Green
    }
}

# ---- 6. GitHub Copilot prompt files for the pipeline skills ----
$promptsDir = Join-Path $Target ".github\prompts"
New-Item -ItemType Directory -Path $promptsDir -Force | Out-Null
foreach ($name in $pipelineSkills) {
    $skillMd = Join-Path $Target ".agents\skills\$name\SKILL.md"
    if (Test-Path $skillMd) {
        $desc = (Select-String -Path $skillMd -Pattern '^description:\s*(.+)$' | Select-Object -First 1).Matches.Groups[1].Value
        $prompt = @"
---
description: $desc
---

Read and follow the '$name' skill at .agents/skills/$name/SKILL.md (also at .claude/skills/$name/SKILL.md). Apply it to this request, keeping AGENTS.md non-negotiables. The user's request that invoked this prompt contains the arguments.
"@
        [System.IO.File]::WriteAllText((Join-Path $promptsDir "$name.prompt.md"), $prompt, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host "  copilot -> .github\prompts\$name.prompt.md" -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "Done. Open any agent in this project and say: " -NoNewline
Write-Host "'I am building ...'" -ForegroundColor Yellow
Write-Host "Update anytime: git pull in the library, then re-run this script (merge is safe)." -ForegroundColor DarkGray
