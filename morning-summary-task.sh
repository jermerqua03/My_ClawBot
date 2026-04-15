#!/bin/bash

# Morning summary task script

# Check weather in Kirkland
WEATHER=$(curl -s "wttr.in/Kirkland?format=3")

# Scan email for urgent messages - placeholder command (to replace with gog gmail search)
URGENT_EMAILS=$(gog gmail search 'is:important newer_than:1d' --max 5)

# Check calendar for today's events
TODAY=$(date +%Y-%m-%d)
CALENDAR_EVENTS=$(gog calendar events primary --from "$TODAY" --to "$TODAY" --max 10)

# Compose summary
SUMMARY="Weather: $WEATHER

Urgent Emails:
$URGENT_EMAILS

Today's Calendar Events:
$CALENDAR_EVENTS"

# Send summary to Telegram (assumes openclaw integration)
openclaw message send --channel telegram --to 8674842948 --text "$SUMMARY"
