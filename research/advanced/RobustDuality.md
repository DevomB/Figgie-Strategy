# Entropic robustness and Fenchel–Legendre duality

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A trader who distrusts the deck prior prices under a set of laws rather than one. Take the entropic ball
$$
\mathcal P_\rho=\{Q:\ D(Q\|P)\le\rho\},\qquad D(Q\|P)=\sum_{\omega}Q(\omega)\log\frac{Q(\omega)}{P(\omega)},
$$
on the finite set $\Omega$ of admissible worlds, and define the robust value and the robust reservation price
$$
R(\rho)=\inf_{Q\in\mathcal P_\rho}\mathbb E_Q[V].
$$
$V$ is the terminal value of the position being priced. The construction uses only finiteness of $\Omega$ and integrability; no deck structure, seat count or settlement constant enters, so it applies to the [parameterized model](../../Figgie.md#parameters-and-admissibility) with any law $\pi$ on admissible compositions.

## Duality

**Theorem 1 (Gibbs variational formula).** For any $f$ with $\mathbb E_P[e^f]<\infty$,
$$
\log\mathbb E_P[e^{f}]=\sup_Q\big\{\mathbb E_Q[f]-D(Q\|P)\big\},
$$
with the supremum attained at $Q\propto Pe^f$.

*Proof.* For $Q\propto Pe^f$, $D(Q\|P)=\mathbb E_Q[f]-\log\mathbb E_P[e^f]$, so the bracket equals $\log\mathbb E_P[e^f]$. For general $Q$, $D(Q\|P)\ge\mathbb E_Q[f]-\log\mathbb E_P[e^f]$ is exactly the inequality $\mathbb E_Q[\log(Q/P)]\ge\mathbb E_Q[f]-\log\mathbb E_P[e^f]$, i.e. $D(Q\|P)\ge\mathbb E_Q[\log Q-\log(Pe^f/\mathbb E_Pe^f)]\ge0$. $\square$

**Theorem 2 (dual of the robust mean).**
$$
R(\rho)=\sup_{\lambda>0}\Big\{-\lambda\rho-\lambda\log\mathbb E_P\big[e^{-V/\lambda}\big]\Big\},
$$
with limit value $\operatorname{ess\,inf}V$ as $\lambda\downarrow0$ and $\mathbb E_P[V]$ as $\lambda\to\infty$ whenever the latter is finite.

*Proof.* Write $R(\rho)=\sup_{\lambda\ge0}\inf_Q\{\mathbb E_Q[V]+\lambda(D(Q\|P)-\rho)\}$ by Lagrangian duality for the convex program (finite $\Omega$, so the constraint set is compact and strong duality holds). The inner infimum is $-\lambda\log\mathbb E_P[e^{-V/\lambda}]$ by Theorem 1 applied to $f=-V/\lambda$ and the minimax exchange; the boundary cases follow from Laplace's method and the linearization of $\log\mathbb E_P[e^{-V/\lambda}]$ as $\lambda\to\infty$. $\square$

**Theorem 3 (geometric form: a tangent to the cumulant function).** Let $\psi(\theta)=\log\mathbb E_P[e^{-\theta V}]$ and $Q_\theta\propto Pe^{-\theta V}$. Then $\psi$ is convex, $\psi'(0)=-\mathbb E_P[V]$, $\psi''(\theta)=\operatorname{Var}_{Q_\theta}(V)$, and
$$
R(\rho)=-\psi'(\theta^*),\qquad\text{where }\ \rho=\theta^*\psi'(\theta^*)-\psi(\theta^*),
$$
i.e. $R(\rho)$ is minus the slope of the tangent to $\psi$ whose intercept on the vertical axis is $-\rho$.

*Proof.* Substitute $\theta=1/\lambda$ in Theorem 2: $R(\rho)=\sup_{\theta>0}\big(-(\rho+\psi(\theta))/\theta\big)$. The first-order condition is $\rho=\theta\psi'-\psi$, and at that point the objective equals $-\psi'$. The derivatives of $\psi$ are the cumulants of $-V$ under $Q_\theta$, giving $\psi''=\operatorname{Var}_{Q_\theta}(V)$. $\square$

Theorem 3 is the Fenchel–Legendre transform written in perspective form: the robust value is read off the lower convex envelope of the cumulant function, and the multiplier $\theta^*$ is the tangency point.

## The least favorable law

**Theorem 4 (exponential tilt, monotone in the radius).** For $\rho\in(0,\bar\rho)$ with $\bar\rho=\lim_{\theta\to\infty}D(Q_\theta\|P)$, the minimiser is $Q_{\theta^*}$, and $D(Q_\theta\|P)=\theta\psi'(\theta)-\psi(\theta)$ is continuous and strictly increasing in $\theta$, hence $\theta^*$ and the tilt are unique.

*Proof.* $\frac{d}{d\theta}D(Q_\theta\|P)=\theta\operatorname{Var}_{Q_\theta}(V)\ge0$ by Theorem 3, with strictness unless $V$ is constant under $Q_\theta$. Continuity and the endpoint values $0$ and $\bar\rho$ give existence and uniqueness. $\square$

The least favorable law is therefore an exponential tilt with a single scalar parameter — the same family as [Fisher–Rao](FisherRao.md) perturbations, with the sign of the parameter pinned by the worst case. Robustness and information geometry share their one-parameter perturbations; they differ only in whether the parameter is chosen by evidence or by an adversary.

**Theorem 5 (small-radius asymptotics).** As $\rho\downarrow0$,
$$
R(\rho)=\mathbb E_P[V]-\sqrt{2\rho\operatorname{Var}_P(V)}+O(\rho).
$$

*Proof.* Expand $\psi(\theta)=\theta\psi'(0)+\tfrac{\theta^2}{2}\psi''(0)+O(\theta^3)$; Theorem 3's constraint gives $\rho=\tfrac{\theta^2}{2}\operatorname{Var}(V)+O(\theta^3)$, so $\theta^*=\sqrt{2\rho/\operatorname{Var}(V)}+O(\rho)$, and $R=-\psi'(\theta^*)=\mathbb E_P[V]-\theta^*\operatorname{Var}(V)+O(\rho)$. $\square$

**Corollary 6 (infinite marginal cost at the origin).** $R'(0^+)=-\infty$.

*Proof.* Differentiate the expansion: $R'(\rho)=-\tfrac12\sqrt{2\operatorname{Var}(V)/\rho}+O(1)$. $\square$

The first unit of robustness costs infinitely much per unit of divergence, and the marginal cost falls thereafter. Robustness is not a linear tax: it is a concave-in-the-radius discount, so a trader who can afford a little ambiguity should be indifferent between none and a small amount, but not between a small and a moderate amount.

**Theorem 7 (local equivalence with mean-variance).** For small $\rho$ the robust agent prices like a mean-variance agent with risk aversion $\gamma=\sqrt{2\rho}/\sigma$, $\sigma^2=\operatorname{Var}_P(V)$:
$$
R(\rho)=\mathbb E_P[V]-\gamma\,\sigma^2+O(\rho).
$$

*Proof.* Immediate from Theorem 5 with $\sqrt{2\rho\operatorname{Var}}=\gamma\sigma^2$. $\square$

Locally, entropic ambiguity aversion and variance aversion are the same preference. Globally they are not: $R$ is convex in $\rho$ while a mean-variance price is affine, and $R$ reaches $\operatorname{ess\,inf}V$ at a finite radius while a mean-variance price does not. Any experiment that separates the two must probe a radius where the curvature is visible.

## Comparative statics

1. **Monotone and convex in the radius.** $R$ is a supremum of affine functions $-\lambda\rho-\lambda\log\mathbb E_P[e^{-V/\lambda}]$, hence convex; each is decreasing, so $R$ is nonincreasing. The robust price falls, and falls at a decreasing rate.
2. **Order-preserving in the payoff.** If $V\le V'$ pointwise then $R_V(\rho)\le R_{V'}(\rho)$ for every $\rho$, since the infimum is monotone in the integrand.
3. **Translation.** $R_{V+c}(\rho)=R_V(\rho)+c$: ambiguity is a premium on risk, not on level.
4. **Scaling.** $R_{cV}(\rho)=c\,R_V(\rho)$ for $c>0$: the entropic premium is homogeneous of degree one, like a coherent risk measure. In particular it satisfies monotonicity, translation invariance, positive homogeneity and convexity — the axioms of a convex risk measure — with the additional property that it is law-invariant only if $P$ is fixed.

## Where the construction collapses

**Theorem 8 (tail dichotomy).** Suppose $V\le\bar v$ is bounded above and unbounded below, with $p_k=\mathbb P(V\le-k)>0$. Then $R(\rho)=-\infty$ for every $\rho>0$ if and only if
$$
\sup_{k\ge1}\frac{k}{\log(1/p_k)}=\infty .
$$
In particular a power-law tail collapses the robust mean, while a geometric or lighter tail leaves it finite; boundedness of $V$ is sufficient but not necessary.

*Proof.* Placing mass $q$ on $\{V\le-k\}$ and leaving the rest at $P$ costs at most $q\log(q/p_k)+(1-q)\log((1-q)/(1-p_k))$ in divergence, so a budget $\rho$ supports $q_k\asymp\rho/\log(1/p_k)$ at level $k$. The resulting value is at most $\bar v(1-q_k)-kq_k$, which tends to $-\infty$ along a sequence $k_n$ with $k_n/\log(1/p_{k_n})\to\infty$, so the supremum being infinite gives $R(\rho)=-\infty$. Conversely any $Q$ with $D(Q\|P)\le\rho$ satisfies $Q(V\le-k)\le C_\rho/\log(1/p_k)$, which bounds $\mathbb E_Q[V]$ below whenever the supremum is finite, so the robust mean exists. $\square$

In Figgie this is the seller's position: a seat short goal cards has unbounded downside, and whether its robust reservation price exists at all depends on the tail of the deck law the trader admits. Under the finite uniform prior of the [official specialization](../../Figgie.md#official-specialization) every payoff is bounded and the question does not arise; under a heavy-tailed extension the entropic ball contains laws with infinite expected loss and the price collapses to $-\infty$ at every positive radius. The construction is well posed for the buyer of goal cards, whose loss is bounded by the premium paid, and for any position after the loss is capped by a credit limit — which is exactly the role the admissibility constraints of the [canonical model](../../Figgie.md#parameters-and-admissibility) play.

[Ben-Tal and Nemirovski, Robust convex optimization](https://doi.org/10.1287/moor.23.4.769) · [Lam, Robust sensitivity analysis for stochastic systems](https://doi.org/10.1287/moor.2015.0747).
