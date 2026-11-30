# Equilibrium-compatible public beliefs and response laws

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Let $\mu_t$ be the public belief over the deck, the opponents' types and the hidden mechanism state, and let $\rho:\Delta_\Omega\to\mathbb R$ be the *response law*: the price, quote or action the strategic environment produces at a public belief. The [canonical model](../../Figgie.md#parameters-and-admissibility) already contains the objects that make $\rho$ well defined — the quote kernel $Q$, the reset kernel $R$ and the strategy profile $\sigma_{-i}$ — so $\rho$ is a reduced form, and the question of this note is which response laws are compatible with Bayes-consistent beliefs and with equilibrium.

## Bayes flow

**Theorem 1 (log-odds translation, two states).** For $\Omega=\{0,1\}$ and a signal with likelihood ratio $\ell=\mathbb P(\text{signal}\mid1)/\mathbb P(\text{signal}\mid0)$,
$$
\log\frac{\mu'_1}{\mu'_0}=\log\frac{\mu_1}{\mu_0}+\log\ell .
$$

*Proof.* Bayes' rule gives $\mu'_1/\mu'_0=(\mu_1\ell_1)/(\mu_0\ell_0)$. $\square$

In log-odds the belief is a random walk with i.i.d. increments; the martingale property of [Bayes consistency](HilbertSpaces.md) is the statement that the drift of the *probability*, not of the log-odds, vanishes. The multi-state version is Theorem 5 of [Fisher–Rao](FisherRao.md): with conditionally i.i.d. evidence the public belief travels along an exponential family at constant speed, so the response law is evaluated along a geodesic of the information metric.

## Which response laws are martingales

**Theorem 2 (affine response laws are exactly the driftless ones).** Let $\rho$ be measurable on an interval $I\subseteq[0,1]$ of beliefs and suppose $\mu_{t+1}$ is a martingale given $\mathcal F_t$. Then
$$
\mathbb E[\rho(\mu_{t+1})\mid\mathcal F_t]=\rho(\mu_t)\ \text{for every signal structure}
\qquad\Longleftrightarrow\qquad
\rho\ \text{is affine on }I .
$$

*Proof.* (⇐) Linearity gives $\mathbb E[\rho(\mu')]=\rho(\mathbb E\mu')=\rho(\mu)$. (⇒) For $\mu\in I$ and small $\delta$, a binary signal with suitable likelihood ratio sends $\mu$ to $\mu\pm\delta$ with probability $\tfrac12$ each. The hypothesis then gives $\tfrac12[\rho(\mu+\delta)+\rho(\mu-\delta)]=\rho(\mu)$, the Jensen midpoint equation; a measurable solution is affine. $\square$

**Corollary 3 (convexity premium).** For a small signal and a twice differentiable $\rho$,
$$
\mathbb E[\rho(\mu_{t+1})-\rho(\mu_t)\mid\mathcal F_t]=\tfrac12\rho''(\mu_t)\operatorname{Var}(\mu_{t+1}\mid\mathcal F_t)+o\big(\operatorname{Var}(\mu_{t+1})\big).
$$

*Proof.* Taylor expand to second order; the first-order term vanishes by the martingale property. $\square$

The corollary is the analytic content of "prices drift because the response law is curved": a convex quote schedule produces a positive expected price change from pure belief dispersion, and a concave one a negative change, with no change in fundamentals. It also shows why a martingale test on prices cannot distinguish a genuinely informative market from a convex response law — the drift is second order in the belief innovation and vanishes as learning completes.

## Rates

**Theorem 4 (exact posterior variance, Beta family).** With a $\mathrm{Beta}(a,b)$ prior and $t$ Bernoulli observations with $k$ successes, the posterior is $\mathrm{Beta}(a+k,b+t-k)$ with mean $\hat p=(a+k)/(a+b+t)$ and variance
$$
\operatorname{Var}=\frac{\hat p(1-\hat p)}{a+b+t+1}\ \le\ \frac{1}{4(a+b+t+1)} .
$$

*Proof.* The Beta$(A,B)$ variance is $AB/((A+B)^2(A+B+1))=\hat p(1-\hat p)/(A+B+1)$; the bound uses $\hat p(1-\hat p)\le\tfrac14$. $\square$

The variance decays like $1/t$ and the constant is the Fisher information of the Bernoulli family — the Cramér–Rao rate of [Fisher–Rao](FisherRao.md), attained exactly by the conjugate family. The bound is uniform in the data, so it is a statement about the *law* of the posterior, not a large-sample approximation.

## The feedback loop

The response law feeds back into the signal: which book states are observed, and for how long, depends on the price. Write the composite map
$$
\Phi:\ \mu\ \longmapsto\ \rho(\mu)\ \longmapsto\ \text{law of the next signal}\ \longmapsto\ \mu'=\mathrm{Bayes}(\mu,\text{signal}).
$$

**Theorem 5 (contraction gives a unique self-confirming belief).** If $\Phi$ is $\lambda$-Lipschitz in total variation with $\lambda<1$, then $\Phi$ has a unique fixed point $\mu^\star$, and $\lVert\mu_t-\mu^\star\rVert_{TV}\le\lambda^t\lVert\mu_0-\mu^\star\rVert_{TV}$.

*Proof.* Banach's fixed point theorem on the complete metric space of beliefs. $\square$

**Theorem 6 (the Bayes factor is non-expansive).** In the two-state case the posterior map $\mu\mapsto\mu'$ has derivative $\frac{dp'}{dp}=\frac{\ell(1+o)^2}{(1+o\ell)^2}\le1$ in the odds $o=p/(1-p)$, for every likelihood ratio $\ell>0$.

*Proof.* $\frac{dp'}{dp}\le1$ is equivalent to $\sqrt\ell(1+o)\le1+o\ell$, i.e. $(1-\sqrt\ell)(1+o\sqrt\ell)\ge0$, which holds for all $\ell>0$ and $o\ge0$. $\square$

So the contraction constant of the loop is the product of the response law's Lipschitz constant and the sensitivity of the signal law to the price; the Bayes step contributes at most one. Weak feedback — a response law whose price barely changes the observed book — gives $\lambda<1$ and a unique self-confirming belief. Strong feedback — herding, where a high price attracts the very flow that confirms it — can give $\lambda\ge1$, and then the fixed point is not guaranteed.

**Theorem 7 (a discontinuity creates several self-confirming beliefs).** Suppose $\rho$ jumps at $\bar\mu$: $\rho(\mu)=1$ for $\mu<\bar\mu$ and $\rho(\mu)=3$ for $\mu\ge\bar\mu$, and suppose the next signal is $1$ with probability $0.95$ when the price is $3$ and $0$ with probability $0.95$ when the price is $1$, independently of the state. Then there are two self-confirming beliefs, one on each side of $\bar\mu$.

*Proof.* At $\mu$ just below $\bar\mu$ the price is $1$, the signal is $0$ with probability $0.95$, and the posterior falls below $\bar\mu$: the belief stays in the low region, and the price stays $1$. At $\mu$ just above $\bar\mu$ the price is $3$, the signal is $1$ with probability $0.95$, and the posterior rises above $\bar\mu$: the belief stays in the high region, and the price stays $3$. Both regions are invariant, so both contain a fixed point. $\square$

The Lipschitz hypothesis of Theorem 5 fails exactly at the jump, and the failure is not cosmetic: multiplicity, not merely slow convergence, is the consequence. In Figgie the jump is the named-seller payout cliff of the [settlement rule](../../Figgie.md#settlement-and-objective): the price at which a rival's willingness to sell changes discontinuously, and with it the public inference drawn from observing that price.

## The Figgie reading

1. **Response law.** $\rho$ is the quote schedule: for each public belief over the deck, the price at which the [last-quote support theorem](../foundations/Equilibria.md) admits a maximizing quote. Theorem 2 says this schedule is a martingale generator exactly when it is affine in the public belief, so a market whose quotes are linear in the posterior has no predictable price drift, and any observed drift is evidence of curvature — a bonus step, a capacity kink, or a discrete quantity.
2. **Signal.** The observable is the book state and its duration, whose likelihood is the [marked filter](../resets/Filtering.md); the duration is the sufficient statistic $T$ of [Fisher–Rao](FisherRao.md), so the response law is evaluated along the learning geodesic.
3. **Multiplicity.** Theorem 7 is the mechanism behind the [disconnected support](../../CommonInformation.md) results: when the price feeds back into the observed book, two beliefs can each be self-confirming, and no amount of public history distinguishes them. This is why the [public filter](../../CommonInformation.md) is stated for a specified kernel rather than for an abstract belief.

## Obstructions

1. **No driftless nonlinear law.** Theorem 2 rules out the common hope that a *concave* response law — a buyer who shades more as confidence rises — could be driftless. Any nonlinearity produces drift of the sign of $\rho''$.
2. **Contraction is not generic.** Theorem 5 needs $\lambda<1$; nothing in the model produces it. A price that changes the arrival of signals strongly enough reverses the inequality, and then the loop can have several fixed points (Theorem 7) or a cycle.
3. **Discrete signals break differentiability.** Corollary 3 and Theorem 6 are derivative statements. With integer quotes the response law is a step function, $\rho''$ does not exist, and the drift formula is replaced by a sum over the atoms of the belief innovation — the same passage from integral to sum as in the [tick correction](HilbertSpaces.md).

[Blackwell and Dubins, Merging of opinions with increasing information](https://doi.org/10.1214/aoms/1177704456) · [Smith and Sørensen, Pathological outcomes of observational learning](https://doi.org/10.1111/1468-0262.00130).
