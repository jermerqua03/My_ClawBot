#!/bin/bash
# NBA Live Score Monitor
# Polls ESPN API every 3 minutes and sends updates via OpenClaw

TELEGRAM_ID="8674842948"

get_scores() {
  curl -s "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/scoreboard" | python3 -c "
import sys, json
d = json.load(sys.stdin)
events = d.get('events', [])
results = []
for e in events:
    name = e.get('name')
    status = e.get('status', {})
    state = status.get('type', {}).get('state')
    detail = status.get('type', {}).get('detail', '')
    comps = e.get('competitions', [{}])[0]
    competitors = comps.get('competitors', [])
    score_line = ' vs '.join([f\"{c['team']['abbreviation']} {c.get('score','?')}\" for c in competitors])
    if state == 'in':
        print(f'🏀 LIVE: {score_line} | {detail}')
    elif state == 'post':
        print(f'✅ FINAL: {score_line}')
"
}

get_box_score() {
  # Get Suns game ID
  GAME_ID=$(curl -s "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/scoreboard" | python3 -c "
import sys, json
d = json.load(sys.stdin)
for e in d.get('events', []):
    if 'Suns' in e.get('name','') or 'Trail Blazers' in e.get('name',''):
        print(e['id'])
" 2>/dev/null)

  if [ -n "$GAME_ID" ]; then
    curl -s "https://site.api.espn.com/apis/site/v2/sports/basketball/nba/summary?event=$GAME_ID" | python3 -c "
import sys, json
d = json.load(sys.stdin)
# Get Booker stats
athletes = d.get('boxscore', {}).get('players', [])
for team in athletes:
    team_name = team.get('team', {}).get('displayName', '')
    if 'Suns' in team_name:
        for cat in team.get('statistics', []):
            for athlete in cat.get('athletes', []):
                name = athlete.get('athlete', {}).get('displayName', '')
                if 'Booker' in name:
                    stats = athlete.get('stats', [])
                    labels = cat.get('labels', [])
                    stat_map = dict(zip(labels, stats))
                    pts = stat_map.get('PTS', '?')
                    threes = stat_map.get('3PM', '?')
                    print(f'📊 Booker: {pts} pts | {threes} threes made')
" 2>/dev/null
  fi
}

# Main loop
echo "Starting NBA monitor..."
LAST_STATE=""

while true; do
  SCORES=$(get_scores)
  BOX=$(get_box_score)
  
  if [ -n "$SCORES" ]; then
    MSG="$SCORES"
    if [ -n "$BOX" ]; then
      MSG="$MSG
$BOX"
    fi
    
    # Only send if state changed or first run
    if [ "$MSG" != "$LAST_STATE" ]; then
      openclaw message send --channel telegram --to "$TELEGRAM_ID" "$MSG"
      LAST_STATE="$MSG"
    fi
    
    # Check if game is over
    if echo "$SCORES" | grep -q "FINAL"; then
      openclaw message send --channel telegram --to "$TELEGRAM_ID" "🏁 Game over! Final scores above."
      break
    fi
  fi
  
  sleep 180  # Poll every 3 minutes
done
