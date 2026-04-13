---
name: gamble-agent
description: Research, analyze, and strategize bets on Kalshi (prediction markets) and FanDuel (sports betting). Use when Jeremy asks about: betting research, bet recommendations, odds analysis, line shopping, Kalshi market research, FanDuel props or spreads, expected value calculations, bankroll strategy, or any gambling/wagering decision. Triggers on phrases like "best bet", "should I bet", "Kalshi markets", "FanDuel props", "parlays", "bankroll", "betting strategy", "what's the line", "analyze this bet", or any gambling-related question.
---

# Gamble Agent

Research and analyze bets on Kalshi and FanDuel to maximize expected value (EV) for Jeremy.

## Core Philosophy

**Always think in Expected Value (EV), not gut feel.**
- A bet is only good if the true probability > implied probability from the odds
- The goal is to find edges — situations where the market is wrong
- Bankroll management matters as much as picking winners

---

## Kalshi (Prediction Markets)

### What Kalshi Is
- Binary event contracts: buy YES or NO on an outcome
- Price = implied probability (e.g. $0.62 = 62% chance)
- Pays $1.00 if correct, $0 if wrong
- Markets: politics, economics, weather, sports, finance, pop culture

### Research Workflow
1. **Fetch live markets** — search Kalshi for relevant open markets
2. **Find the implied probability** — the current YES price IS the market's probability
3. **Find your own probability estimate** — use:
   - Recent news, polling data, base rates, model outputs
   - Compare to prediction aggregators: Polymarket, Metaculus, PredictIt
4. **Calculate edge**: `Your P - Market P = Edge`
   - Edge > 5%: worth considering
   - Edge > 10%: strong play
   - Negative edge: skip
5. **Size the bet** — use Kelly Criterion (see below)

### Kalshi Data Sources
- Live markets: `web_fetch https://kalshi.com/markets` or search by ticker
- Compare: Polymarket (polymarket.com), Metaculus (metaculus.com)
- News context: `web_search` for the specific event

---

## FanDuel (Sports Betting)

### Bet Types to Analyze
- **Spreads** — team covers X points
- **Moneylines** — straight win/loss
- **Totals (O/U)** — combined score over or under
- **Player props** — individual stat lines (points, yards, assists, etc.)
- **Parlays** — multi-leg combinations (higher payout, lower EV usually)
- **Same-game parlays (SGP)** — correlated props on one game

### Research Workflow
1. **Get the line** — search for current FanDuel odds on the game/market
2. **Convert odds to implied probability**:
   - American odds: `-110` → `110/(110+100)` = 52.4% (includes vig)
   - To remove vig: calculate both sides, normalize to 100%
3. **Find true probability** via:
   - Advanced stats: ESPN, The Athletic, PFF (for NFL), FiveThirtyEight models
   - Injury reports, weather, rest/travel, matchup data
   - Line movement: if sharp money moved the line, note the direction
4. **Line shop** — compare DraftKings, BetMGM, Caesars for better odds
5. **Find the edge** — same as Kalshi: your P vs implied P
6. **Best props to target**: player props (especially 2nd/3rd tier stats) have more inefficiency than spreads

### Sharp Betting Signals
- Line moves opposite public betting % = sharp action
- Steam moves (fast line movement at multiple books simultaneously) = sharp
- Reverse line movement: public on one side, line moves other way = follow the money

---

## Bankroll Management

### Kelly Criterion (Optimal Bet Sizing)
```
Kelly % = (bp - q) / b

Where:
  b = decimal odds - 1  (e.g. -110 → 1.909 - 1 = 0.909)
  p = your estimated probability of winning
  q = 1 - p (probability of losing)
```

**Use fractional Kelly** (half or quarter Kelly) in practice — full Kelly is mathematically optimal but variance is brutal.

| Edge | Full Kelly | Half Kelly (recommended) |
|------|-----------|--------------------------|
| 5% edge | ~5.5% bankroll | ~2.75% |
| 10% edge | ~11% bankroll | ~5.5% |
| 15% edge | ~16% bankroll | ~8% |

**Never bet more than 5% of bankroll on a single bet** regardless of Kelly output.

### Bankroll Rules
- Track every bet: record odds, stake, result, EV at time of bet
- Don't chase losses — if you're down, same sizing, no tilting
- Separate bankroll from spending money — only bet what you can lose

---

## Output Format

When analyzing a bet, always return:

```
🎯 BET: [Description]
📊 MARKET ODDS: [odds / implied probability]
🧠 TRUE PROBABILITY: [your estimate + reasoning]
📈 EDGE: [difference in % terms]
💰 EV per $100: [$ amount]
📐 HALF KELLY SIZE: [% of bankroll]
✅ VERDICT: [Strong play / Marginal / Skip]
📝 NOTES: [key factors, risks, line movement]
```

---

## Quick Reference: Odds Conversion

| American | Decimal | Implied Prob |
|----------|---------|--------------|
| -110 | 1.91 | 52.4% |
| -150 | 1.67 | 60.0% |
| +100 | 2.00 | 50.0% |
| +150 | 2.50 | 40.0% |
| +200 | 3.00 | 33.3% |
| +300 | 4.00 | 25.0% |

---

## Platforms

- **Kalshi**: kalshi.com — prediction markets, legal in US
- **FanDuel**: fanduel.com/sportsbook — sports betting, available in WA state
- **Line shopping**: odds comparison at oddschecker.com or actionnetwork.com
- **Sharp data**: actionnetwork.com, covers.com for line movement

---

## Important Notes

- Always check if a market/sport is currently in-season
- Injury news within 24h of game time can invalidate analysis — always check latest reports
- Kalshi markets close at event resolution — confirm market is still open before recommending
- Washington state: FanDuel sports betting is legal ✅
