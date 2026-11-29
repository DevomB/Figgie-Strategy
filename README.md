# Figgie Strategy

Develop a Figgie strategy through play, round review, and simulation. The first goal is to earn more chips over repeated rounds. The longer-term goal is to estimate how much opponents can gain by adapting to our play in a specified game model.

## First playtest

1. Play a session with hidden hands. Keep the rules, player count, and bot lineup fixed for the first batch of rounds.
2. Record the starting hand and your best guess for the goal suit before trading. Record a second guess before the reveal so we can see how trades and quotes change the prediction.
3. After each round, use the [round template](playtests/round-template.md) to log the reveal, net chip change, and trades or skipped trades worth reviewing.

## Strategy questions

- **Goal-suit inference.** Use the starting hand to calculate the probability of each possible deck composition. Test whether visible quotes and trades improve those forecasts.
- **Trade pricing.** Estimate how much buying or selling a card changes the expected payout. Account for both the per-card payout and the chance of winning or sharing the majority bonus.
- **Evaluation.** Compare candidate strategies with a fixed baseline on fresh rounds using average net chips per round, including antes, and session first-place rate. Run separate comparisons for each player count and opponent lineup. In simulation, reuse deals and rotate seats across strategies to reduce noise.

[Official Figgie rules and round review](https://www.figgie.com/how-to-play.html)
