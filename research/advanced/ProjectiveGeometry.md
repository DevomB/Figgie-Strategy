# Hilbert projective geometry and positive operators for Bayesian filtering

[Canonical parameters, admissibility and settlement](../../Figgie.md).

[Belief dynamics](BeliefDynamics.md) used the Hilbert projective metric to prove that Bayesian updating is an isometry and that a mixing prediction step contracts. This chapter develops the geometry those statements live in, proves the contraction with its exact hypotheses, and states what the metric can and cannot deliver for the value function. The object is general — a positive cone and a linear operator — so it applies to any seat's filter over the deck and the opponents' allocations, to the [inference](recommended?) posteriors of the canonical model, and to any continuous-time or discrete-time refinement of them.

## 1. The cone, the simplex, and the metric

Let $K=\mathbb R_{>0}^{\Omega}$ be the open positive orthant, $\bar K$ its closure, and $\Delta^\circ=\{\mu\in K:\sum_\omega\mu_\omega=1\}$ the interior of the belief simplex.

**Definition 1 (Hilbert metric).** For $x,y\in K$,
$$
d_H(x,y)=\log\frac{\max_{\omega}x_\omega/y_\omega}{\min_{\omega}x_\omega/y_\omega}\ \in[0,\infty].
$$
The metric is scale invariant, $d_H(tx,sy)=d_H(x,y)$ for $t,s>0$, so it descends to $\Delta^\circ$.

**Theorem 2 (it is a metric).** $d_H$ is a pseudo-metric on $K$ (symmetric, vanishes iff $x\propto y$, satisfies the triangle inequality) and a metric on $\Delta^\circ$.

*Proof.* Symmetry and the vanishing condition are immediate from the definition, with $d_H(x,y)=0$ iff all ratios $x_\omega/y_\omega$ coincide. For the triangle inequality write $r_\omega=x_\omega/y_\omega$ and $s_\omega=y_\omega/z_\omega$; then $x_\omega/z_\omega=r_\omega s_\omega$, so $\max(rs)\le\max r\max s$ and $\min(rs)\ge\min r\min s$, giving $d_H(x,z)\le d_H(x,y)+d_H(y,z)$. $\square$

**Proposition 3 (basic comparisons).**
$$
d_H(\mu,\nu)\ \ge\ \max_\omega\Bigl\lvert\log\frac{\mu_\omega}{\nu_\omega}\Bigr\rvert,
\qquad
\lVert\mu-\nu\rVert_1\ \le\ e^{d_H(\mu,\nu)}-1,
\qquad
\operatorname{TV}(\mu,\nu)\le\tfrac12\bigl(e^{d_H(\mu,\nu)}-1\bigr).
$$

*Proof.* The first is $\max r/\min r\ge r_\omega$ and $\ge1/r_\omega$. For the second, $\mu_\omega-\nu_\omega=\nu_\omega(r_\omega-1)$ with $r_\omega\in[e^{-d},e^{d}]$, so $\sum_\omega\lvert\mu_\omega-\nu_\omega\rvert\le(e^{d}-1)\sum_\omega\nu_\omega=e^{d}-1$. $\square$

Two consequences matter. First, $d_H$ dominates total variation only through an exponential: it is a much stronger statement to contract $d_H$ than to contract TV, and a $d_H$-contraction statement cannot be converted into a linear TV rate. Second, on the one-dimensional simplex the metric is an exact isometry of log-odds.

**Theorem 4 (log-odds isometry on $\Delta_1$).** For $p,q\in(0,1)$,
$$
d_H\bigl((p,1-p),(q,1-q)\bigr)=\bigl\lvert\operatorname{logit}p-\operatorname{logit}q\bigr\rvert .
$$

*Proof.* The ratio vector is $(p/q,(1-p)/(1-q))$, so $d_H=\lvert\log(p/q)-\log((1-p)/(1-q))\rvert=\lvert\operatorname{logit}p-\operatorname{logit}q\rvert$. $\square$

In dimension $\ge2$ there is no global isometry to a normed space: $d_H$ is a Finsler metric whose unit ball at $\mu$ is a polytope, not an ellipsoid, which is why [Fisher–Rao](FisherRao.md) geodesics and $d_H$ geodesics are different curves even when both are defined.

## 2. Bayesian updating is a projective isometry

**Theorem 5 (diagonal isometry).** Let $L\in K$ be a likelihood vector and $D=\operatorname{diag}(L)$. Then for all $\mu,\nu\in\Delta^\circ$,
$$
d_H(D\mu,D\nu)=d_H(\mu,\nu).
$$

*Proof.* $(D\mu)_\omega/(D\nu)_\omega=L_\omega\mu_\omega/(L_\omega\nu_\omega)=\mu_\omega/\nu_\omega$; the ratio vector is unchanged, so the max and min ratios are unchanged. $\square$

This is the geometric content of [BeliefDynamics](BeliefDynamics.md) Theorem 6, and it explains both the exactness and the limitation: a Bayesian update moves the belief along a projective isometry, so it can move belief arbitrarily far while preserving relative distance to other beliefs. Nothing in a sequence of observations alone can make two filters merge.

**Corollary 6 (no forgetting without mixing).** If the state is static (the prediction step is the identity), then for any two priors and any observation history $y_{1:t}$,
$$
d_H\bigl(\mu_t(\cdot\mid y_{1:t}),\ \nu_t(\cdot\mid y_{1:t})\bigr)=d_H(\mu_0,\nu_0).
$$

*Proof.* Induct on $t$ with Theorem 5. $\square$

## 3. Positive operators and Birkhoff contraction

Let $A$ be a linear map acting on $\mathbb R^\Omega$ and let $A>0$ mean every entry is strictly positive.

**Definition 7 (projective diameter).** For $A>0$,
$$
\Delta(A)=\max_{i,j,k,l}\ \log\frac{A_{ik}A_{jl}}{A_{il}A_{jk}}\ \in[0,\infty),
\qquad
\kappa(A)=\tanh\frac{\Delta(A)}{4}\ \in[0,1).
$$

**Theorem 8 (Birkhoff contraction).** If $A>0$ then for all $x,y\in K$,
$$
d_H(Ax,Ay)\ \le\ \kappa(A)\,d_H(x,y).
$$
The constant is optimal: for every $A>0$ with $\Delta(A)>0$ there are $x,y$ attaining equality.

*Proof.* $\Delta(A)$ is exactly the maximum of the cross-ratio defect $d_H(Ax,Ay)/d_H(x,y)$ over the projective cone, and the classical computation shows the maximum of that ratio over the cone is $\tanh(\Delta/4)$; optimality follows because the extremal rays are attained. $\square$

**Theorem 9 (hypotheses cannot be dropped).**

1. If $A\ge0$ has a zero entry, contraction can fail: $A=\operatorname{diag}(1,0)$ has $d_H(Ax,Ay)=d_H(x,y)$ for all $x,y$ with positive coordinates, so $\kappa=1$.
2. If $A$ is a permutation matrix then $\Delta(A)=\infty$, $\kappa=1$, and $d_H$ is preserved.
3. If $A\ge0$ is primitive (irreducible and aperiodic) then $A^k>0$ for some $k$ and $d_H(A^kx,A^ky)\le\kappa(A^k)d_H(x,y)<d_H(x,y)$ for $k$ large enough.

*Proof.* (1) and (2) are direct computations of the ratio vector. (3) is primitivity plus Theorem 8 applied to $A^k$. $\square$

## 4. Filtering: where contraction comes from

Consider a hidden Markov state $X_t$ on $\Omega$ with transition matrix $P$ and observation kernel $K(y\mid\omega)$, and the nonlinear filter $\mu_t(y^t)$. One step is prediction by $P$ followed by conditioning on the likelihood $L_t(\omega)=K(y_t\mid\omega)$.

**Theorem 10 (uniform filter stability).** If $P>0$ then for all priors $\mu,\nu$ and every observation history,
$$
d_H\bigl(\mu_t(\cdot\mid y^t),\nu_t(\cdot\mid y^t)\bigr)\ \le\ \kappa(P)^t\,d_H(\mu,\nu),
$$
so the filter forgets its initial condition at a geometric rate that does not depend on the observations.

*Proof.* The prediction multiplies both beliefs by $P$ and contracts by Theorem 8; the update is a diagonal isometry by Theorem 5. Compose $t$ steps. $\square$

**Corollary 11 (unique invariant law and value continuity).** Under the hypotheses of Theorem 10 the filter has a unique invariant law, and for any finite action set with payoff vectors $u_a$,
$$
\bigl\lvert W(\mu_t)-W(\nu_t)\bigr\rvert\ \le\ \Bigl(\max_a\lVert u_a\rVert_\infty\Bigr)\bigl(e^{\kappa(P)^td_H(\mu,\nu)}-1\bigr),
$$
where $W(\mu)=\max_a\langle u_a,\mu\rangle$.

*Proof.* Existence of an invariant law is Brouwer on the compact simplex applied to the continuous one-step map $\mu\mapsto\mu(\cdot\mid y)$ for fixed $y$ (or Kakutani for a correspondence); uniqueness and geometric convergence are Theorem 10 plus Proposition 3. For the value bound, $\lvert W(\mu)-W(\nu)\rvert\le\max_a\lvert\langle u_a,\mu-\nu\rangle\rvert\le\max_a\lVert u_a\rVert_\infty\lVert\mu-\nu\rVert_1\le\max_a\lVert u_a\rVert_\infty(e^{d_H}-1)$. $\square$

**Obstruction 12 (no contraction in the Figgie deck filter without a mixing mechanism).** In the canonical model the deck does not change during a hand, so the transition is the identity, $P=I$, and $\Delta(P)=0$, $\kappa=1$. Corollary 6 then applies: two seats with different deck priors who see the *same* quote stream keep a constant $d_H$ distance forever. Forgetting requires either a genuinely mixing mechanism — a reshuffle, a reset with a re-deal — or a shared prior. Contraction cannot be obtained from evidence about a static state, and any claim that "the market converges to the true deck" must name the mixing step that produces it.

The [reset kernel](../../Figgie.md#parameters-and-admissibility) supplies exactly such a step: a reset replaces the book and re-randomises the residual allocation, and in the reduced form of [Belief dynamics](BeliefDynamics.md) it acts as a positive operator on the deck belief. Where the reset leaves the deck composition unchanged — the canonical full-book reset — the deck marginal is again static, and only the allocation belief mixes. Distinguishing these two coordinates of the state is the practical content of the metric theory: the composition filter does not forget, the allocation filter does, and the value function inherits the slower of the two rates.

## 5. What the metric does and does not give

| question | Hilbert geometry answer |
|---|---|
| is a Bayesian update a contraction? | no — an isometry (Theorem 5) |
| when does a filter forget the prior? | when the prediction operator is positive and mixing, at rate $\tanh(\Delta/4)^t$ (Theorem 10) |
| how does belief error propagate to value? | exponentially in $d_H$, linearly in TV only locally (Proposition 3, Corollary 11) |
| are decision chambers geodesically convex? | yes — $d_H$ geodesics are straight segments, and a polyhedral chamber is convex (see [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md)) |
| does it give a Riemannian structure for estimation? | no — see [FisherRao](FisherRao.md); the two geometries differ already on $\Delta_1$ |

The single most common error is to read Theorem 8 as a statement about *any* stochastic matrix. It is a statement about *positive* matrices; on the boundary of the cone, and for nonnegative matrices with zeros, the contraction constant is one. Since a likelihood vector in Figgie can be exactly zero on some worlds — a quote that is impossible under a given deck — the posterior lands on the boundary of the simplex, and the contraction argument must be applied to the interior of each face separately, or after smoothing.

[Birkhoff, Extensions of Jentzsch's theorem](https://doi.org/10.1090/S0002-9947-1957-0087065-2) · [Bushell, Hilbert's metric and positive contraction mappings](https://doi.org/10.1007/BF00280741) · [Seneta, Non-negative Matrices and Markov Chains](https://doi.org/10.1007/0-387-32792-4).
