#!/bin/bash
# NBA Live Score Monitor
TELEGRAM_ID="8674842948"
GAME_ID=401866754

while true; do
  SCORE=$(curl -s "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/scoreboard" | python3 -c "
import sys, json
d = json.load(sys.stdin)
for e in d.get('events', []):
    if 'Suns' in e.get('name','') or 'Trail Blazers' in e.get('name',''):
        status = e.get('status', {})
        detail = status.get('type', {}).get('detail', '')
        state = status.get('type', {}).get('state')
        comps = e.get('competitions', [{}])[0]
        competitors = comps.get('competitors', [])
        score_line = ' vs '.join([f\"{c['team']['abbreviation']} {c.get('score','?')}\" for c in competitors])
        print(f'{state}|{score_line} | {detail}')
" 2>/dev/null)

  STATE=$(echo "$SCORE" | cut -d'|' -f1)
  DISPLAY=$(echo "$SCORE" | cut -d'|' -f2-)

  BOOKER=$(curl -s "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/summary?event=$GAME_ID" | python3 -c "
import sys, json
d = json.load(sys.stdin)
for team in d.get('boxscore', {}).get('players', []):
    for cat in team.get('statistics', []):
        labels = cat.get('labels', [])
        for athlete in cat.get('athletes', []):
            if 'Booker' in athlete.get('athlete', {}).get('displayName', ''):
                s = dict(zip(labels, athlete.get('stats', [])))
                print(f\"Booker: {s.get('PTS','?')} pts | {s.get('3PT','?')} 3PT | +/-: {s.get('+/-','?')}\")
" 2>/dev/null)

  MSG="🏀 $DISPLAY
📊 $BOOKER"

  openclaw message send --channel telegram -t "$TELEGRAM_ID" -m "$MSG"

  if [ "$STATE" = "post" ]; then
    openclaw message send --channel telegram -t "$TELEGRAM_ID" -m "🏁 Game over!"
    break
  fi

  sleep 180
done
