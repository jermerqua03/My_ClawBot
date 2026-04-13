# Kelly Criterion Calculator Reference

## Formula
```
Kelly % = (bp - q) / b

b = net decimal odds (decimal odds - 1)
p = estimated win probability (0 to 1)
q = estimated loss probability (1 - p)
```

## Quick Examples

### Example 1: -110 spread, you estimate 55% win rate
- b = 1.909 - 1 = 0.909
- p = 0.55, q = 0.45
- Kelly = (0.909 × 0.55 - 0.45) / 0.909 = (0.500 - 0.45) / 0.909 = 5.5%
- Half Kelly = 2.75% of bankroll

### Example 2: Kalshi YES at $0.45 (45%), you estimate 58% true probability
- b = (1/0.45) - 1 = 1.222
- p = 0.58, q = 0.42
- Kelly = (1.222 × 0.58 - 0.42) / 1.222 = (0.709 - 0.42) / 1.222 = 23.6%
- Half Kelly = 11.8% — but cap at 5% max per bet

## EV Calculation
```
EV per $100 = (win_probability × profit) - (loss_probability × stake)

Example: $100 on -110
  Win: $90.91 profit × 52.4% = $47.64
  Lose: $100 × 47.6% = -$47.60
  EV ≈ +$0.04 (essentially breakeven at -110 with 52.4% win rate)

If you have 55% win rate on -110:
  Win: $90.91 × 0.55 = $50.00
  Lose: $100 × 0.45 = -$45.00
  EV = +$5.00 per $100 bet
```

## Bankroll Sizing Rules
- **Max per bet**: 5% of total bankroll
- **Standard play**: 1-2% (low confidence edge)
- **Strong play**: 2-3% (clear edge, good data)
- **Max play**: 4-5% (very strong edge, high confidence)
- **Never**: Chase losses, bet over 5%, bet scared money
