#!/bin/bash

# Get today's calendar events
start=$(date -I)
end=$(date -I)
events=$(gog calendar events primary --from "$start" --to "$end")
echo "$events"