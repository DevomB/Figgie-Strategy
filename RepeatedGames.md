# Repeated rounds, learnable opponents, and credible punishment

[Canonical parameters, admissibility and settlement](Figgie.md).

Two different mathematical models arise across rounds. One fixes a persistent response type and asks how observations improve forecasts. The other lets strategic players condition future play on the observed record. Independent deals make hands independent across rounds under the fixed deck law. Opponent types and equilibrium behavior can still persist.

## Learning a persistent type

Let $\theta^*$ be the true fixed type among a finite family, with strictly positive prior masses. After public history $h$, a chosen experiment gives record $Y_t$ a probability $P^\theta_t(y\mid h)$ conditional on the focal action, integrating over the new deal. The policy choosing experiments can depend on past observations. Under a fixed policy and common actions, the posterior odds at round $T$ are
$$
\frac{\Pr(\theta\mid Y_{1:T})}{\Pr(\theta^*\mid Y_{1:T})}
=\frac{\Pr(\theta)}{\Pr(\theta^*)}
  \prod_{t=1}^T\frac{P^\theta_t(Y_t\mid h_{t-1})}{P^{\theta^*}_t(Y_t\mid h_{t-1})}.
$$
Use ratios only on histories of positive true probability. The focal action probabilities cancel when they are the same procedure under both models. Hidden private actions can be integrated into the observation likelihood.

Suppose that for every true-positive history the chosen experiment satisfies
$$
\sum_y\sqrt{P^\theta_t(y\mid h)P^{\theta^*}_t(y\mid h)}\le \rho_\theta<1
$$
for a given false type. Taking the conditional expectation of the square root of the newest likelihood ratio gives the displayed affinity, so induction bounds the expected square root of the product by $\rho_\theta^T$. For any odds threshold $a>0$,
$$
\Pr_{\theta^*}\{\text{posterior odds for }\theta\text{ against }\theta^*\ge a\}
\le \sqrt{\frac{\Pr(\theta)}{a\Pr(\theta^*)}}\,\rho_\theta^T .
$$
If an experiment distinguishes types on only some predetermined dates, count just the dates with the uniform bound and use affinity at most one on the others. This is a finite-sample guarantee for a fixed, specified family of response laws. A strategy whose opponents adapt can change these laws.


The same affinity argument accommodates adaptive acquisition. Let $\rho_t(h)$ be the conditional affinity at the chosen experiment. On histories with positive affinity the square-root likelihood process divided by the product of realized $\rho_t$'s is a nonnegative martingale; when a zero-affinity date occurs the false type is eliminated and the normalized process can be set to zero, giving a supermartingale. Thus on the event the product stays at most $b$, the probability the false odds exceed $a$ is bounded by $b\sqrt{\pi(\theta)/(a\pi(\theta^*))}$. The probability of reaching any odds threshold for the likelihood ratio itself before a given horizon is at most the initial odds divided by that threshold, since it is a nonnegative supermartingale under the true type. Predictable record choices can be used to trade off acquisition costs against these learning guarantees.

**Marginals versus paired observations.** In the parity witness, any two models with distinct mismatch probabilities $\theta,\theta'\in(0,1)$ induce the same law on either individual marker. A paired record has affinity $\sqrt{\theta\theta'}+\sqrt{(1-\theta)(1-\theta')}<1$. This follows by summing the geometric means over the two agreement patterns and the two mismatch patterns. Strictness follows by Cauchy–Schwarz applied to two distinct unit vectors. A single marker remains uninformative under adaptive recording. [Market inference](MarketInference.md).

## Repeated incentives with public monitoring

Consider a discounted infinite repetition of a finite stage protocol, with independent fresh chance, expected-chip utility and discount $0<\delta<1$. A public prescription has an on-path continuation worth $a_i/(1-\delta)$ to player $i$. After a deviation by $i$ is detected, play permanently switches to a specified credible stationary equilibrium with expected stage payoff $w_i^{(i)}$. For every feasible one-round deviation with immediate gain $g$ and detection probability $d$ conditional on the player's information at that decision, suppose an undetected deviation leaves the public continuation unchanged. With no false positives, the deviation is deterred iff
$$
g\le \frac{\delta d}{1-\delta}\big(a_i-w_i^{(i)}\big).
$$
Subtract the two discounted continuation values from on-path utility to obtain the condition. Under the stipulated monitoring and continuation assumptions, verifying it for all one-shot deviations and verifying incentive compatibility in the punishment state gives sequential optimality by the one-shot deviation principle. This principle follows by excluding finite deviations backwards and using discounted bounded payoffs to approximate any infinite deviation. If a player has extra private information about future play, replace the constant continuation difference by its conditional counterpart. A positive-gain deviation with zero detection cannot be deterred by the stated trigger.

**Constant-sum restriction.** A single common stationary punishment that deters a strictly profitable detectable deviation for some seat must have $w_i<a_i$ for that seat. Since $\sum_i a_i=\sum_i w_i=0$, another seat gets $w_j>a_j$. If that seat can deliberately trigger the same punishment with no current loss and positive detection, the common trigger fails. The premise is substantive. If all seats can trigger freely, a single common punishment cannot discipline a strictly profitable deviation. Player-specific punishments are not ruled out by the sum argument. At a tied position with $B>0$ and at least three seats, the [bilateral midpoint trade](NoTrade.md#which-figgie-agreements-satisfy-the-aggregate-premise) strictly gains for both traders and costs each outsider its original share. If the stage assignment makes these gains persistent, switching to all-pass gives the outsiders a favorable continuation. Under a protocol where an outsider can trigger it freely, that alone invalidates the trigger. [No-trade and payout ledger](NoTrade.md) · [Fudenberg and Maskin, repeated games and credible payoffs](https://dspace.mit.edu/entities/publication/5018fc33-4301-4048-8faf-7a81a8569d4c).

For constant payoff spread $\Delta_i=a_i-w_i^{(i)}>0$, a detectable gain $g>0$ requires $\delta\ge g/(g+d\Delta_i)$. The common critical discount is the supremum of these ratios over profitable feasible deviations, provided the punishment profile itself is credible. A $\Delta_i\le0$ cannot deter a positive current gain using this scheme. With $k$ remaining punishment rounds, the same calculation replaces $\delta/(1-\delta)$ by $\sum_{s=1}^k\delta^s$, using the actual payoff spread in each future stage. At the last round only current incentives remain. A terminal bankrolled competition, a fixed hidden type or non-independent deals changes the sufficient state and may invalidate a stationary continuation calculation.
