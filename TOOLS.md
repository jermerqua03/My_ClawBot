# TOOLS.md - Local Environment Notes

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
