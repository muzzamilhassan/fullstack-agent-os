# Deploy Guide — <Project Name>

> Phase 7 artifact · Platform: <e.g. Vercel + Neon Postgres / VPS + Docker>
> Written so a non-expert can follow it. Every command is copy-pasteable. Nothing assumed.

## 0. Environments & prerequisites

| Environment | URL | Purpose | Data |
|-------------|-----|---------|------|
| local | localhost:PORT | development | local |
| production | https://… | real users | real |

**Prerequisites:** accounts needed (with links), CLIs installed + logged in (`<verify command>`), secrets/keys and where each one lives.

## 1. One-time setup

Numbered, exact click-paths:
1. Create <service> account at <URL>
2. Create project/database: <exact clicks>
3. Set environment variables: <list each var name, where it goes, and how to generate its value — never paste secret values here>
4. DNS: <exact records, exact values> *(requires explicit user approval — an agent must never change DNS alone)*

## 2. Manual deploy (zero → running)

```bash
# 1. Get the code
git clone <repo> && cd <project>

# 2. Install
<install command>

# 3. Configure
cp .env.example .env   # fill values per §1.3

# 4. Migrate
<migration command>

# 5. Build + deploy
<build command>
<deploy command>
```

## 3. AI-agent automated deploy

The agent MAY run without asking:
- `<safe commands>` (build, test, migrate on staging)

The agent MUST get explicit user approval before:
- deploying to production
- running migrations that change/drop data
- anything touching DNS, billing, or secrets

**Guardrails (never, no exceptions):** no `git push --force` to main · no deleting databases/backups · no pasting secrets into logs or commits · no disabling HTTPS/auth "temporarily".

## 4. Verify (post-deploy)

| # | Check | How | Expected |
|---|-------|-----|----------|
| 1 | App loads | open URL | homepage renders |
| 2 | Health endpoint | `curl <url>/health` | 200 |
| 3 | Auth flow | sign up + sign in | works |
| 4 | Logs clean | `<log command>` | no errors |

## 5. Rollback (exact steps, written BEFORE first deploy)

1. `<rollback command or platform action>` — takes ~N minutes.
2. Database rollback: `<strategy — forward-fix preferred; when restore-from-backup applies>`.
3. When to roll back vs forward-fix: decision rule.

## 6. Update checklist (every future release)

- [ ] Tests green · [ ] Migrations reviewed · [ ] Deploy to staging → verify · [ ] Production deploy · [ ] §4 checks · [ ] Tag release `<versioning scheme>`
