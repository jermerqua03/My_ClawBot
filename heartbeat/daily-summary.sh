#!/bin/bash

# Get weather in Kirkland
weather=$(curl -s 'https://wttr.in/Kirkland?format=3')

# Get urgent emails from last 24h
emails=$(gog gmail search 'is:urgent newer_than:1d' --max 5)

# Get today's calendar events
start=$(date -I)
end=$(date -I)
events=$(gog calendar events primary --from "$start" --to "$end")

# Assemble summary
summary="Good morning Jeremy! Here's your daily summary:\n\nWeather: $weather\n\nUrgent Emails:\n$emails\n\nToday's Calendar Events:\n$events"

echo -e "$summary"
# You can replace the echo with a messaging command when integrated with your messaging system
