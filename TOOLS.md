# TOOLS.md - Local Environment Notes

## Scheduling (cron tool — NATIVE)

**Use the native `cron` tool directly. NEVER use exec to call `openclaw cron` from the shell — it will always fail.**

The `cron` tool is available natively in your toolset. Use it to create, list, and delete scheduled jobs.

Key parameters when creating a cron job:
- `name` — job name
- `cron` — cron expression e.g. `0 7 * * *` for 7am daily
- `tz` — always use `America/Los_Angeles` for Jeremy
- `message` — the agent prompt to run on schedule
- `announce` — set true to deliver result to Telegram
- `channel` — `telegram`
- `to` — Jeremy's Telegram ID: `8674842948`
- `session` — use `isolated` for scheduled jobs

Jeremy's Telegram ID: `8674842948`
Timezone: `America/Los_Angeles`

## GitHub (gh)

- **CLI:** `gh` (authenticated as jermerqua03)
- **Repos:** jermerqua03/My_ClawBot, jermerqua03/Prototype_Testing
- **CRITICAL: Only ever use account jermerqua03. Never reference or use jermerqua02.**

### Bug Review Workflow
When Jeremy reports a bug or asks to review GitHub issues:
1. Use `gh issue list --repo <owner/repo>` to fetch open issues
2. Use `gh issue view <number> --repo <owner/repo>` to read a specific issue
3. Summarize findings and send Jeremy a clear report via Telegram
4. If a fix is needed, tell Jeremy — code fixes go through Claude Code, not here

### Reporting Back
After reviewing issues, always send Jeremy:
- What the bug/issue is
- How critical it is
- Recommended next step (fix in Claude Code, needs more info, already resolved, etc.)

**Never push code or commit changes from here — hand off to the coding agent instead.**

### How to Fix Code — ONE COMMAND

When Jeremy asks to fix a bug or make a code change, run this single script:

```
/Users/jermerqua02/.openclaw/scripts/fix-issue.sh jermerqua03/<repo> <issue-number> "<issue description>"
```

**Example:**
```
/Users/jermerqua02/.openclaw/scripts/fix-issue.sh jermerqua03/Prototype_Testing 1 "Add subtitle Digital meets physical to CRMBZ brand"
```

This script handles everything automatically:
- Clones the repo to a safe temp directory
- Creates the branch
- Runs Claude Code (Sonnet) to make the fix
- Pushes the branch
- Creates a PR

**After it completes, report back to Jeremy:**
- Confirmation it ran
- Link to the PR on GitHub

## ESPN Live Sports API (no key required)

- **Scoreboard:** `https://site.api.espn.com/apis/site/v2/sports/{sport}/{league}/scoreboard`
- **Box score:** `https://site.api.espn.com/apis/site/v2/sports/{sport}/{league}/summary?event={gameId}`
- Sports/leagues: `basketball/nba`, `football/nfl`, `baseball/mlb`, `hockey/nhl`
- Real-time scores, box scores, player stats
- **Monitor script:** `/Users/jermerqua02/.openclaw/workspace/scripts/nba-monitor.sh`

## Google (gog)

- **CLI:** `gog` (gogcli v0.12.0)
- **Account:** jermerqua02@gmail.com
- **Services:** gmail, calendar, drive, contacts
- **Auth:** OAuth, configured and active
- **Usage:**
  - `gog gmail search 'newer_than:1d' --max 10`
  - `gog calendar events primary --from <iso> --to <iso>`
- `gog calendar create primary --summary "Title" --from "2026-04-04T15:00:00-07:00" --to "2026-04-04T16:00:00-07:00" --no-input`
- `gog calendar search "query"`
- `gog calendar delete primary <eventId> --force`
- Note: calendarId for Jeremy's primary calendar is `primary`. Timezone is America/Los_Angeles (-07:00).
  - `gog drive search "query" --max 10`
  - `gog contacts list --max 20`
- Set `GOG_ACCOUNT=jermerqua02@gmail.com` to avoid repeating `--account` on every command.
