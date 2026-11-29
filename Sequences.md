# Solving a two-trade Figgie position

This position gives an exact decision after every observable quote. Starting the sequence earns **\$3.75** in expected chips under the stated fill model, although the first purchase costs \$10 at immediate settlement. After starting, the optimal response buys at **\$30** and passes at **\$25** because the quote price changes what the buyer should believe about the holdings.

The [continuous-time study](Research.md) extends the reset example to stochastic reposting and exact quote timestamps.

The [position-building playbook](strategies/continuation.md) describes when to apply the continuation rule.

## Set up the uncertainty

The goal is a known eight-card suit with a \$120 bonus. The public information and the focal player's full hand leave two possible distributions for goal counts. The active seats are the focal player, seller A, seller B, and an outsider. A fifth seat, if present, has zero goal cards. The two distributions differ only by a permutation of the rivals' counts, so they have equal weight conditional on the announcement and the focal hand. The remaining suits can fill every original hand to its prescribed size. For the parametric solution let $\pi$ be the probability of the favorable row after any earlier evidence.

| World | Before trade | After buying from A | After then buying from B |
| --- | --- | --- | --- |
| Favorable | $(1,4,2,1)$ | $(2,3,2,1)$ | $(3,3,1,1)$ |
| Stranded | $(1,2,1,4)$ | $(2,1,1,4)$ | $(3,1,0,4)$ |

A offers one card at \$20, with one chance to take it. Acceptance clears the book and passing lets this first offer expire. There is then one final window in which B may post a fresh offer, with the following conditional law whether the focal player took A's offer or passed. B can honor an offer in either world. Settlement follows B's window, and the other seats execute no trades in this puzzle.

| B's final quote | Favorable | Stranded |
| --- | ---: | ---: |
| \$30 | $3/4$ | $1/8$ |
| \$25 | $1/8$ | $1/2$ |
| None | $1/8$ | $3/8$ |

The posting law is specified rather than inferred from equilibrium. The calculation below solves the focal player's best response, with every other action fixed by the model.

## Work backward from the final quote

Without A's card, one purchase from B is worth \$10 in both worlds. Neither quote pays. With A's card, you hold two. Buying from B is worth \$70 in the favorable world, since you gain a card and half the \$120 bonus, and \$10 in the stranded world. A's card on its own is worth \$10 in each world.[^positions]

For a final quote, compute its joint margin by multiplying each world's net gain by the probability of both the world and the quote. Its sign determines whether to take it. At a general prior $\pi$ the two margins are
$$
\begin{aligned}
D_{30}(\pi)&=\pi\frac34(70-30)+(1-\pi)\frac18(10-30)
            =\frac{65\pi-5}{2},\\
D_{25}(\pi)&=\pi\frac18(70-25)+(1-\pi)\frac12(10-25)
            =\frac{105\pi-60}{8}.
\end{aligned}
$$
Thus the \$30 quote becomes profitable conditional on appearing at $\pi>1/13$. The \$25 quote becomes profitable at $\pi>4/7$. The higher ask favors the world where a second card secures half the bonus. At a half prior, Bayes' rule gives probabilities of $6/7$ and $1/5$ for the favorable world after seeing \$30 and \$25. The conditional net gains are $220/7$ dollars and $-3$ dollars, respectively.[^cuts]

Starting the sequence at first price $a$ gives the following margin over passing when both follow-ups are affordable:
$$
10-a+\bigl(D_{30}(\pi)\bigr)_++\bigl(D_{25}(\pi)\bigr)_+ .
$$
There is no optional value after passing A because B's card on its own is worth less than either ask. At $a=20$, the first purchase is profitable precisely at $\pi>5/13$. This threshold falls between $1/13$ and $4/7$. In that interval only the \$30 branch contributes, so the crossing solves $-10+(65\pi-5)/2=0$. Below the interval the continuation cannot cover \$10. Above it both margins increase.[^cuts]

At $\pi=1/2$, the profitable \$30 branch contributes $55/4$ dollars before observing B's quote. The \$25 branch contributes $-15/16$ dollars if forced to take it. This gives three strategy values.

| Strategy | Expected net gain over passing both windows |
| --- | ---: |
| Use immediate settlement value and pass A | 0 |
| Buy A and take any B quote | $45/16=2.8125$ |
| Buy A and take only the \$30 quote | $15/4=3.75$ |

Conditioning the action on the quote earns an additional $15/16$ dollar over buying at either price. It preserves a valuable branch and avoids the adverse one.[^cuts]

## Derive the price, cash, and timing limits

At the half prior with the profitable follow-up affordable, the first-buy cap is $10+55/4=95/4$ dollars. Buy below \$23.75 when both alternatives are otherwise as specified. On a whole-dollar grid, \$23 is the highest strictly profitable first quote. Holding \$50 after ante is enough to pay the stated \$20 and leave \$30 for the profitable follow-up. At \$49 cash the \$30 branch is unavailable after purchasing A. The other branch has negative expected value, so the \$20 first purchase should be passed.

If the reset window survives with independent probability $z$ and otherwise ends before B can quote, the opening margin at the stated \$20 is
$$
-10+z\frac{55}{4}.
$$
The sequence now needs $z>8/11$, or about 72.73%. If the chance of a window differs across worlds, multiply each world's likelihood by its own survival probability before taking the positive parts. That can change both the follow-up decision and the value of starting.[^limits]

## Compare objectives beyond expected chips

Under the expected-chip rule at the half prior with full continuation and cash, the terminal gain distribution over the initial decision is

| Net gain | Probability | Event |
| ---: | ---: | --- |
| 30 | $3/8$ | Favorable world and \$30 quote |
| −30 | $1/16$ | Stranded world and \$30 quote |
| −10 | $9/16$ | No \$30 quote and no follow-up |

The mean is $15/4$ dollars, loss probability is $5/8$, expected downside $\mathbb E[X_-]$ is $15/2$ dollars, and variance is $6975/16$ dollars squared. To calculate variance, subtract the squared mean from $900(7/16)+100(9/16)=450$.[^risk]

If the objective instead maximizes the probability of a **strict profit**, buy A and accept both B quotes. The favorable \$25 branch gives another $1/16$ chance to finish ahead, so the success probability rises from $3/8$ to $7/16$ as expected chips fall. Without A, taking any quote loses money, and passing produces zero gain. This verifies the probability-of-profit choice under the stated payoff and actions.

Alternatively take terminal utility $U(X)=X-\lambda X_-$ for $\lambda\ge0$. This charges a penalty proportional to chip losses against the same starting baseline. After buying A, compare each follow-up against keeping a \$10 loss. The joint utility increment for accepting \$30 is $55/4+(5/2)\lambda$, positive for every $\lambda\ge0$. For \$25 it is $-15/16-(25/8)\lambda$, always negative. The opening utility gain is therefore $15/4-(15/2)\lambda$, and the first purchase is preferred exactly when $\lambda<1/2$. A risk-sensitive objective can change whether you start even when it leaves both continuation decisions intact.[^risk]

### Sensitivity to the quote model

At the half prior, the \$30 branch has joint expected positive and negative margins of $15$ and $5/4$ dollars. Its decision survives every supported likelihood distortion with factor $\kappa<12$. For \$25 the gain is $45/16$ and the loss is $15/4$. Even the most favorable reweighting cannot make taking profitable at $\kappa\le4/3$. For the whole policy of buying A and taking only \$30, expected upside is $45/4$ dollars and expected downside is $15/2$, giving a stricter break-even factor of $3/2$. The expensive follow-up can be a robust take even when the decision to pay for the sequence is sensitive to the model.[^selection]

## Value a reset that protects the lead

Consider a different terminal race with eight goal cards and counts $(3,2,2,1)$. You lead outright. A two-card rival will buy a card from the other two-card rival with probability $r$ if you pass. This changes the counts to $(3,3,1,1)$ and costs you \$60 of bonus. If you take an executable standing offer first, the reset cancels the competing bid, leaving no time to repost.

Buying the one-card rival's goal card adds \$10 and preserves your sole lead, so your cap including prevention is
$$
10+60r .
$$
Taking an unrelated non-goal offer changes no settlement value directly, yet the reset still prevents the rival trade. Its cap is $60r$ under the same race and timing assumptions. At $r=1/2$ these caps are \$40 and \$30. The extra value comes from what would happen after **passing**. If competitors can repost and execute anyway, recompute both branch probabilities.[^reset]

[^positions]: [sequential_figgie_values](proofs/Figgie/Sequence.lean) checks each immediate and continuation payout at four seats and with a fifth zero-card outsider.
[^cuts]: [Sequence](proofs/Figgie/Sequence.lean) proves the prior cutoffs and checks the conditional and ex ante values with exact rationals. [Decision](proofs/Figgie/Decision.lean) supplies the conditional choice rule and finite-tree verification.
[^limits]: [sequence_survival_boundary and sequence_price_boundary](proofs/Figgie/Sequence.lean) prove the strict thresholds. The bankroll boundary follows from the two known payments and no intervening receipts.
[^risk]: [sequence_risk_metrics and sequence_downside_boundaries](proofs/Figgie/Sequence.lean) verify the moments and thresholds. To check the penalty at an observation, subtract the utility of passing there from the utility of taking in each world, then weight by the joint probability of that world and quote.
[^selection]: [sequence_selection_ratios](proofs/Figgie/Sequence.lean) checks the three ratios. Apply the likelihood bound to gains and losses separately, using a whole-path likelihood for the final policy.
[^reset]: [reset_defense_values](proofs/Figgie/Sequence.lean) checks the \$60 lost from the rival fill and the \$10 face leg of the reset buy. Conditioning on the pass branch gives the direct cap.
