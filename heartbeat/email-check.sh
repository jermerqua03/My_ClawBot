#!/bin/bash

# Search Gmail for urgent emails from the last 24 hours
urgent_emails=$(gog gmail search 'is:urgent newer_than:1d' --max 5)
echo "$urgent_emails"