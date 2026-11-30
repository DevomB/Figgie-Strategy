# Fisher–Rao geometry of posterior perturbations

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A trader's belief is a probability $\mu$ on the finite set $\Omega$ of admissible worlds. Perturbations of the belief that a trader can actually realise come from *observations*, and the family they generate is an exponential family: with a sufficient statistic $T:\Omega\to\mathbb R$ and base measure $\mu_0$,
$$
\mu_\theta(\omega)=\frac{\mu_0(\omega)e^{\theta T(\omega)}}{Z(\theta)},
\qquad
Z(\theta)=\sum_\omega\mu_0(\omega)e^{\theta T(\omega)} .
$$
The parameter $\theta$ is the *strength* of the observation (a log-likelihood ratio per unit of evidence), $T$ is the public statistic — a suit count, a quote, a duration. Everything below is a statement about this family and is independent of the deck law, the seat count and the settlement constants; only finiteness of $\Omega$ and integrability of $T$ are used.

## The three identities

**Theorem 1 (score, covariance, Fisher information).** On the interior of $\{\theta:Z(\theta)<\infty\}$, for $g$ with $\mathbb E_\theta|g|<\infty$,
$$
\frac{d}{d\theta}\log Z(\theta)=\mathbb E_\theta[T],
\qquad
\frac{d}{d\theta}\mathbb E_\theta[g]=\operatorname{Cov}_\theta(g,T),
\qquad
I(\theta):=\frac{d}{d\theta}\mathbb E_\theta[T]=\operatorname{Var}_\theta(T).
$$

*Proof.* Differentiating $\log Z$ gives $\mathbb E_\theta[T]$. Differentiating $\mathbb E_\theta[g]=\sum_\omega\mu_0(\omega)g(\omega)e^{\theta T(\omega)}/Z(\theta)$ gives $\mathbb E_\theta[gT]-\mathbb E_\theta[g]\mathbb E_\theta[T]$. Applying this with $g=T$ gives the third identity. $\square$

The finite support makes differentiation under the sum trivial; for a general support the hypotheses are domination of $|g|e^{\theta T}$ and $|T|e^{\theta T}$ on a neighbourhood of $\theta$, which is the weakest assumption under which the identities hold pointwise.

**Theorem 2 (exact first-order sensitivity, formalized).** For the linear tilt $\mu_\varepsilon\propto\mu_0(1+\varepsilon T)$ with total mass $m_\varepsilon=\sum_\omega\mu_0(\omega)(1+\varepsilon T(\omega))$,
$$
\mathbb E_\varepsilon[g]-m_\varepsilon\,\mathbb E_0[g]=\varepsilon\,\operatorname{Cov}_0(g,T)
\qquad\text{for every }\varepsilon .
$$
In particular, when $m_\varepsilon=1$, $\mathbb E_\varepsilon[g]-\mathbb E_0[g]=\varepsilon\operatorname{Cov}_0(g,T)$.

*Proof.* Expand the left side: $\sum\mu_0(1+\varepsilon T)g-\sum\mu_0(1+\varepsilon T)\sum\mu_0g=\varepsilon\big[\sum\mu_0gT-\sum\mu_0g\sum\mu_0T\big]$. $\square$

Theorem 2 is `tilted_sensitivity` in `proofs/Figgie/Covariance.lean`, stated for an arbitrary list of states `(probability, payoff, score)`. The companion `tilted_score_shift` is the same identity at $g=T$: the tilted mean of the score moves by $\varepsilon$ times the Fisher information. Both are universally quantified; no state count, support or value is fixed.

**Theorem 3 (Cramér–Rao).** If $\hat\theta$ is unbiased for $\theta$ then $\operatorname{Var}_\theta(\hat\theta)\ge 1/I(\theta)$.

*Proof.* Let $S=\partial_\theta\log\mu_\theta(\omega)=T(\omega)-\mathbb E_\theta[T]$ be the score. Unbiasedness gives $\partial_\theta\mathbb E_\theta[\hat\theta]=1$, and differentiating the definition gives $\mathbb E_\theta[(\hat\theta-\theta)S]=1$, so $\operatorname{Cov}_\theta(\hat\theta,S)=1$. Cauchy–Schwarz gives $1\le\operatorname{Var}_\theta(\hat\theta)\operatorname{Var}_\theta(S)=\operatorname{Var}_\theta(\hat\theta)I(\theta)$. $\square$

## Sharp local valuation sensitivity

Let $V(\theta)=\mathbb E_\theta[g]$ be the value of a position as a function of the evidence.

**Theorem 4 (sharp bound with equality case).**
$$
\Big|\frac{dV}{d\theta}\Big|\le\sqrt{I(\theta)\operatorname{Var}_\theta(g)},
$$
with equality if and only if $g$ is affine in $T$ on the support of $\mu_\theta$.

*Proof.* $\frac{dV}{d\theta}=\operatorname{Cov}_\theta(g,T)$ by Theorem 1, and Cauchy–Schwarz gives $\operatorname{Cov}(g,T)^2\le\operatorname{Var}(g)\operatorname{Var}(T)=I(\theta)\operatorname{Var}(g)$. Equality holds iff $g-\mathbb E g$ is a scalar multiple of $T-\mathbb E T$. $\square$

Theorem 4 is the local counterpart of [convex order](ConvexOrder.md): there, information rent is earned exactly by the curvature of the payoff; here, it is earned exactly by the covariance of the payoff with the public statistic. The two agree in the small-information limit, where the second-order term of Theorem 2 is $\tfrac12\varepsilon^2\operatorname{Var}(g)$-corrected by the correlation.

## The metric and its geodesics

The Fisher–Rao metric is $ds^2=I(\theta)\,d\theta^2$, and the distance between two beliefs is $\int_{\theta_1}^{\theta_2}\sqrt{I(\theta)}\,d\theta$. Two exact evaluations:

1. **Bernoulli evidence.** With $\Omega=\{0,1\}$, $T=\omega$, $\mu_0$ uniform, $\mu_\theta(1)=\sigma(\theta)$ and $I(\theta)=\sigma(\theta)(1-\sigma(\theta))$, so
$$
d(\theta_1,\theta_2)=2\big|\arcsin\sqrt{\sigma(\theta_1)}-\arcsin\sqrt{\sigma(\theta_2)}\big| .
$$
The metric is bounded by $\pi$: a single binary signal cannot move a belief further than $\pi$ in Fisher–Rao distance, however strong the evidence. The bound is attained only in the limit $\sigma\to0$ or $1$.
2. **Location family.** With $\Omega=\mathbb R$, $\mu_\theta$ the normal law with mean $\theta$ and fixed variance $\sigma^2$, $I(\theta)=1/\sigma^2$ and $d(\theta_1,\theta_2)=|\theta_1-\theta_2|/\sigma$. Evidence is additive in the natural parameter, and the distance is exactly the standardized shift.

**Theorem 5 (Bayes flow is a geodesic).** For conditionally independent observations with common log-likelihood ratio $T$, the posterior after $t$ observations is $\mu_t=\mu_{t\theta}$, so the public belief travels along the one-parameter exponential family at constant Fisher–Rao speed $\sqrt{I(\theta)}$ per observation.

*Proof.* The likelihood of $t$ observations is $\prod_{k\le t}e^{\theta_kT}=\exp\big((\sum_k\theta_k)T\big)$, which is the family at parameter $\sum_k\theta_k=t\theta$. $\square$

This is the e-geodesic of information geometry: the family $\{\mu_\theta\}$ is a straight line in the natural parameter, and Bayes' rule is translation along it. [Belief dynamics](BeliefDynamics.md) uses this to characterise equilibrium-compatible public beliefs.

## The Figgie valuation

Take $g(D)=U_i(D,K_T)$ for a fixed final inventory $K_T$, and $T$ a public statistic such as the number of goal cards quoted or the observed suit count. Then

1. $dV/d\theta=\operatorname{Cov}_\theta(U_i,T)$: the valuation responds to evidence exactly through its covariance with the statistic. A position whose value is uncorrelated with the public statistic has zero first-order sensitivity and earns no information rent, no matter how informative the statistic is.
2. By Theorem 4 the maximum response for a given Fisher information is $\sqrt{I(\theta)\operatorname{Var}(U_i)}$, attained only for payoffs affine in $T$. Since the settlement payoff is piecewise linear in the deck with jumps at the bonus boundaries, $U_i$ is affine in $T$ only on regions where the winning set is fixed — the [chambers](PolyhedralStrategy.md) of the belief simplex. Across a bonus boundary the payoff has a kink, $\operatorname{Var}(U_i)$ jumps, and the sensitivity bound is attained nowhere.
3. The Cramér–Rao bound prices a *seat's* information: an unbiased estimator of the deck's goal count from $t$ public quotes has variance at least $1/(tI)$, so a trader cannot distinguish two decks closer than $1/\sqrt{tI}$ in Fisher–Rao distance. This is the quantitative version of the duration-inference results in [filtering](../resets/Filtering.md).

## Obstructions

**Obstruction 6 (the linear tilt leaves the simplex).** Theorem 2 is an algebraic identity for every $\varepsilon$, but $1+\varepsilon T(\omega)$ is a probability weight only while $\varepsilon\le1/\max_\omega|T(\omega)|$ and $1+\varepsilon T\ge0$ on the support. Beyond that radius the tilted measure is signed, the covariance identity still holds, and the probabilistic reading — "a small observation shifts the belief" — does not. The exponential tilt of Theorem 1 is the global object; the linear tilt is its first-order chart.

**Obstruction 7 (heavy tails destroy the metric).** Let $\Omega=\mathbb N$, $T(k)=k$ and $\mu_0(k)\propto k^{-2}$. Then $Z(\theta)=\sum_k k^{-2}e^{\theta k}$ diverges for every $\theta>0$, so the parameter domain is $(-\infty,0]$; at $\theta=0$, $\mathbb E_0[T^2]=\infty$ and $I(0)=\infty$. The Fisher–Rao metric is singular at the boundary of the domain, the Cramér–Rao bound is vacuous, and no local exponential perturbation with positive $\theta$ exists. A deck prior with a heavy tail in the statistic therefore has no local information geometry at all: every observation is infinitely informative in the limit, and the first-order expansion of Theorem 2 has no probabilistic interpretation. Light tails — which the uniform deck prior of the [official specialization](../../Figgie.md#official-specialization) certainly has, being supported on finitely many compositions — are what make the metric finite.

Theorem 4 is the local counterpart of [convex order](ConvexOrder.md): there, information rent is earned exactly by the curvature of the payoff; here, it is earned exactly by the covariance of the payoff with the public statistic. The exact expansion of the normalized tilt is
$$
\mathbb E_\varepsilon[g]-\mathbb E_0[g]=\varepsilon\operatorname{Cov}_0(g,T)-\varepsilon^2\operatorname{Cov}_0(g,T)\,\mathbb E_0[T]+O(\varepsilon^3),
$$
so the local rent is the covariance and its curvature in the evidence is $-\operatorname{Cov}_0(g,T)\mathbb E_0[T]$. A payoff positively correlated with a statistic of positive mean has a rent that is concave in the evidence: the first increment is worth most.
