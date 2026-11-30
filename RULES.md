# Figgie Rules

Public rules checked on 2026-11-29 against Jane Street’s [How to Play](https://www.figgie.com/how-to-play.html) and [FAQ](https://www.figgie.com/faqs.html). The [canonical model](Figgie.md#official-specialization) specifies the mathematical specialization. See [G1 and G2](CommonInformation.md#the-reduced-protocols) for the reduced game models.

## Players and money
- 4 or 5 players.
- Each player starts with **$350**.
- Each round every player antes an equal share of a **$200 pot**: **$50** each (4 players) or **$40** each (5 players). The ante is taken before trading starts.

## Deck (40 cards)
- Four suits: spades and clubs (black), hearts and diamonds (red).
- One suit has **12** cards, one has **8**, and two have **10**.
- Which suit gets which count is random and hidden until the round ends (12 possible arrangements).

## Goal suit
- The goal suit is the **other suit of the same color as the 12-card suit**.
- It therefore has **8 or 10** cards (the other same-color suit).
- Only the goal suit has value. All other suits are worth nothing.

## Deal
- All 40 cards are dealt randomly and evenly (10 each with 4 players, 8 each with 5). The inventory model assumes a uniform deck permutation and a uniform labeled deal conditional on the deck. The public text describes random assignment and dealing without specifying its sampler.

## Trading
- The guide says four minutes for Standard. The FAQ says two minutes for Standard and 20 minutes for Learning. The sources disagree on Standard timing.
- No turns: anyone can act at any time.
- Players may:
  - post a **bid** (to buy) or an **offer** (to sell) in any suit,
  - **penny** a quote (bid 1 higher or offer 1 lower),
  - **buy** at an offer or **sell** to a bid.
- One card per trade.
- After every trade, **all quotes in all suits are canceled**; players must post fresh quotes.
- Hand sizes can change, and a player may end with no cards.
- Standard conceals opponents’ hands according to the FAQ. Learning can expose them. The guide describes quote prices and execution controls and leaves priority, simultaneous acceptances, quote-owner visibility and stale-order handling unspecified.
- The FAQ permits players to remain in rounds at negative balances. It leaves per-order credit unresolved. The two-window models assume a cash floor of zero.

## Payout
When time runs out, hands are revealed and the goal suit is shown.
- Each goal-suit card pays **$10** from the pot.
- The player with the **most** goal-suit cards wins the rest of the pot (the bonus). Ties split it evenly. The mathematical models use exact fractions since the public guide gives no rounding convention.
- Bonus:
  - **$100** when the goal suit has 10 cards (most decks),
  - **$120** when the goal suit has 8 cards (Decks 3, 4, 9, 10 on figgie.com).

Example (4 players, $50 ante, $100 bonus): a player holding 5 goal cards with the most cards gets 5 × $10 + $100 = **$150**; a player with 3 gets **$30**.

## Strategy hints
- The 12-card suit is the most common; the goal suit is the other suit of the same color (8 or 10 cards).
- Your hand's suit counts hint at which suit is the 12-card one; opponents' bids and offers reveal more.
