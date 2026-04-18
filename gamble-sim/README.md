# Gamble Agent — 2-Week Simulation

## Goal
Stress-test and dial in the betting strategy before committing real money.
Simulate daily bets with a $1,000 virtual bankroll over 2 weeks (Apr 18 - May 2, 2026).

## Starting Bankroll: $1,000

## Strategy Variables to Test
- Edge threshold (start at 10%, adjust based on results)
- True P threshold (start at 75%, adjust based on results)
- Bet sizing (start at $25 flat, test Kelly sizing)
- Single vs 2-leg parlay mix
- Sports mix (NBA, MLB, NHL)

## Rules
- All bets use REAL current lines and odds (not made up)
- All 4 verification checks run before every bet
- Multi-model consensus used for every True P estimate
- Results recorded honestly — wins AND losses
- Daily log entry with reasoning

## Tracking
- Daily P&L
- Running bankroll
- Win/loss record
- ROI %
- Notes on what worked / what didn't

## End Goal
After 2 weeks: evaluate which edge/probability settings produced best ROI,
then update the gamble-agent skill with the winning parameters.
