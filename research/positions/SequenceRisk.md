# Risk and selection in the two-trade position

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Use the positions, observation law and policy from the [two-trade derivation](../../Sequences.md). This note computes risk penalties and sensitivity to how quotes select hidden states.

## General downside and selection thresholds

For any complete feasible path policy with realized net gain $Y$, the one-parameter objective $\mathbb E[Y-\ell Y_-]$, $\ell\ge0$, gives its exact strict threshold over a zero baseline. If $\mathbb E[Y_-]>0$, require $\ell<\mathbb E[Y]/\mathbb E[Y_-]$; if the denominator is zero, use the sign of $\mathbb E Y$. For two policies compare the difference of these affine functions, using its slope's sign to orient the inequality. The optimal value over finitely many policies is convex piecewise affine and nonincreasing in $\ell$; as $\ell$ increases, the expected downside of any optimal policy cannot increase between two distinct penalty values. Add the two optimality inequalities to obtain this order. This threshold also applies conditionally to each feasible terminal quote. For maximizing strict-profit probability evaluate the terminal utility $\mathbf1_{\{Y>0\}}$ against the same accumulated cash and settlement baseline, rather than the local marginal trade payoff.

Any bounded likelihood distortion of a complete path is covered by the [sharp gain/loss ratio](../foundations/Inference.md#sensitivity-to-seller-behavior). Marginal distortions at separate quotes can be dependent, and using the same prior or event factor at every path is valid only when supplied by the joint likelihood.

## An objective-dependent choice in the two-window witness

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

At the half prior, the \$30 branch has joint expected positive and negative margins of $15$ and $5/4$ dollars. Its decision survives every supported likelihood distortion with factor $\kappa<12$. For \$25 the gain is $45/16$ and the loss is $15/4$, so the survivable factor is $3/4$: taking the follow-up is unprofitable for every $\kappa\ge1$, and no admissible reweighting makes it profitable. For the whole policy of buying A and taking only \$30, expected upside is $45/4$ dollars and expected downside is $15/2$, giving a stricter break-even factor of $3/2$. The expensive follow-up can be a robust take even when the decision to pay for the sequence is sensitive to the model.[^selection]

[^risk]: [sequence_risk_metrics and sequence_downside_boundaries](../../proofs/Figgie/Sequence.lean) verify the moments and thresholds. To check the penalty at an observation, subtract the utility of passing there from the utility of taking in each world, then weight by the joint probability of that world and quote.
[^selection]: [sequence_selection_ratios](../../proofs/Figgie/Sequence.lean) checks the three ratios. Apply the likelihood bound to gains and losses separately, using a whole-path likelihood for the final policy.
