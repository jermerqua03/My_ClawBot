# OpenClaw Workspace — Claude Code Context

This is the OpenClaw agent workspace at `~/.openclaw/workspace/`. Claude Code is run from here to assist with agent configuration, skills, memory, and workspace files.

## Key Files

- `SOUL.md` — Agent personality and core principles
- `IDENTITY.md` — Agent name, vibe, avatar
- `USER.md` — Info about the human this agent serves
- `AGENTS.md` — Session startup instructions and workspace rules
- `TOOLS.md` — Local environment notes (cameras, SSH, devices, etc.)
- `HEARTBEAT.md` — Periodic task checklist for the agent
- `memory/` — Daily session logs and long-term memory

## OpenClaw CLI

The primary tool for managing this workspace is `openclaw`. Common commands:

```bash
openclaw skills list              # List all skills and their status
openclaw skills install <name>    # Install a skill from ClawHub
openclaw skills update            # Update installed skills
openclaw plugins list             # List all plugins and status
openclaw plugins enable <id>      # Enable a plugin
openclaw config get               # Show current config
openclaw gateway                  # Start the WebSocket Gateway
openclaw doctor                   # Health checks
openclaw status                   # Channel health + recent sessions
```

## Workflow

- Skills are installed and managed by OpenClaw — do not manually copy skill files here
- Edit workspace files (SOUL.md, USER.md, TOOLS.md, etc.) directly with Claude Code
- Memory files live in `memory/YYYY-MM-DD.md`
- This workspace is version-controlled via git (already initialized)
