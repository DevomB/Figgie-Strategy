# Entropic robustness and Fenchel–Legendre duality

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A trader who distrusts the deck prior prices under a set of laws rather than one. Take the entropic ball
$$
\mathcal P_\rho=\{Q:\ D(Q\|P)\le\rho\},\qquad D(Q\|P)=\sum_{\omega}Q(\omega)\log\frac{Q(\omega)}{P(\omega)},
$$
on the finite set $\Omega$ of admissible worlds, and define the **robust value**
$$
R(\rho)=\inf_{Q\in\mathcal P_\rho}\mathbb E_Q[V].
$$
$V$ is the terminal value of the position being priced. The construction uses only finiteness of $\Omega$ and integrability; no deck structure, seat count or settlement constant enters, so it applies to the [parameterized model](../../Figgie.md#parameters-and-admissibility) with any law $\pi$ on admissible compositions. Throughout, $\psi(\lambda)=\log\mathbb E_P[e^{-\lambda V}]$ and $P_\lambda\propto Pe^{-\lambda V}$.

## 1. Duality

**Theorem 1 (Gibbs variational formula).** For any $f$ with $\mathbb E_P[e^f]<\infty$,
$$
\log\mathbb E_P[e^{f}]=\sup_Q\bigl\{\mathbb E_Q[f]-D(Q\|P)\bigr\},
$$
with the supremum attained at $Q=P_f\propto Pe^f$.

*Proof.* For $Q=P_f$, $D(Q\|P)=\mathbb E_Q[f]-\log\mathbb E_P[e^f]$. In general $D(Q\|P)-\mathbb E_Q[f]+\log\mathbb E_P[e^f]=D(Q\|P_f)\ge0$. $\square$

**Theorem 2 (dual of the robust value).** For $\rho\ge0$,
$$
R(\rho)=\sup_{\lambda>0}\Bigl\{-\frac{\rho+\psi(\lambda)}{\lambda}\Bigr\},
$$
with $R(0)=\mathbb E_P[V]$ and, on a finite $\Omega$, $R(\rho)=\operatorname{ess\,inf}V$ for all $\rho\ge\rho_{\mathrm{sat}}$ where
$$
\rho_{\mathrm{sat}}=-\log P\bigl(V=\operatorname{ess\,inf}V\bigr).
$$

*Proof.* For fixed $\lambda$, the Gibbs inequality applied to $f=-V/\lambda$ gives, for every $Q$ with $D(Q\|P)\le\rho$,
$$
\mathbb E_Q[V]\ \ge\ -\frac{\rho+\psi(\lambda)}{\lambda},
$$
so $R(\rho)$ is at least the supremum. Conversely, for $\rho<\rho_{\mathrm{sat}}$ the tilt $P_\lambda$ is feasible at the unique $\lambda^\ast(\rho)$ solving $D(P_\lambda\|P)=\rho$, and there the bound is attained; $D(P_\lambda\|P)=\lambda\psi'(\lambda)-\psi(\lambda)$ increases from $0$ at $\lambda=0$ to $\rho_{\mathrm{sat}}=\lim_{\lambda\to\infty}-\log P_\lambda(\arg\min V)$ at $\lambda=\infty$. For $\rho\ge\rho_{\mathrm{sat}}$ the law $\delta_{\omega^\ast}$ at a minimiser $\omega^\ast$ is feasible and gives $R(\rho)=\operatorname{ess\,inf}V$. $\square$

**Theorem 3 (tangent form).** $\psi$ is convex, $\psi(0)=0$, $\psi'(0)=-\mathbb E_P[V]$, $\psi''(\lambda)=\operatorname{Var}_{P_\lambda}(V)$, and at the optimum $\rho=\lambda^\ast\psi'(\lambda^\ast)-\psi(\lambda^\ast)$ and
$$
R(\rho)=-\psi'(\lambda^\ast)=-\mathbb E_{P_{\lambda^\ast}}[V].
$$

*Proof.* Differentiate under the expectation (dominated convergence on a finite space); $\psi'(\lambda)=-\mathbb E_{P_\lambda}[V]$ by the standard exponential-family identity, and $\psi''$ is the variance of $-V$ under $P_\lambda$. The first-order condition of Theorem 2's supremum is the displayed relation. $\square$

## 2. Robust value and robustness discount

**Theorem 4 (shape, and the right labels).** $R$ is convex, nonincreasing on $[0,\infty)$, continuous, with $R(0)=\mathbb E_P[V]$ and $R(\rho_{\mathrm{sat}})=\operatorname{ess\,inf}V$. The **robustness discount**
$$
\Pi(\rho)=\mathbb E_P[V]-R(\rho)\ge0
$$
is concave, nondecreasing, with $\Pi(0)=0$ and $\Pi'(0^+)=+\infty$. Equivalently $R'(0^+)=-\infty$.

*Proof.* $R$ is a supremum of affine functions $-\rho/\lambda-\psi(\lambda)/\lambda$ of $\rho$, each with negative slope, hence convex and nonincreasing. Hence $\Pi$ is concave and nondecreasing. For the derivative, the small-$\rho$ expansion of Theorem 5 gives $R'(\rho)=-\tfrac12\sqrt{2\operatorname{Var}_P(V)/\rho}+O(1)$. $\square$

The two objects must not be confused: $R$ is convex in the radius, the *discount* $\Pi$ is concave. A statement that "the robust price is concave in the radius" is false, and so is "the discount is convex"; the previous version asserted both in different places. The correct pair is: **price convex, discount concave**, both monotone in the direction that makes ambiguity costly.

**Theorem 5 (small-radius expansion).** If $\sigma^2=\operatorname{Var}_P(V)>0$,
$$
R(\rho)=\mathbb E_P[V]-\sqrt{2\rho\sigma^2}+O(\rho),
\qquad
\Pi(\rho)=\sqrt{2\rho\sigma^2}+O(\rho).
$$

*Proof.* $\psi(\lambda)=-\lambda\mathbb E V+\tfrac{\lambda^2}{2}\sigma^2+O(\lambda^3)$, and $\rho=\lambda\psi'-\psi=\tfrac{\lambda^2}{2}\sigma^2+O(\lambda^3)$, so $\lambda^\ast=\sqrt{2\rho/\sigma^2}+O(\rho)$ and $R=-\psi'=\mathbb E V-\lambda^\ast\sigma^2+O(\rho)$. $\square$

**Theorem 6 (exact Gaussian case).** If $V\sim N(\mu,\sigma^2)$, then $R(\rho)=\mu-\sigma\sqrt{2\rho}$ for every $\rho\ge0$, with least favourable law $N(\mu-\sigma\sqrt{2\rho},\sigma^2)$; equality, not asymptotics.

*Proof.* $\psi(\lambda)=-\lambda\mu+\tfrac{\lambda^2\sigma^2}{2}$, $\psi'=-\mu+\lambda\sigma^2$, $\rho=\lambda^2\sigma^2/2$, and $R=-\psi'=\mu-\lambda\sigma^2=\mu-\sigma\sqrt{2\rho}$. $\square$

The previous version called $\sqrt{2\rho\operatorname{Var}}$ a "first-order expansion"; for the Gaussian family it is the exact value, and in general it is the exact second-order term in $\sqrt\rho$.

**Theorem 7 (local mean-variance equivalence).** With $\gamma=\sqrt{2\rho}/\sigma$, $R(\rho)=\mathbb E_P[V]-\gamma\sigma^2+O(\rho)$: locally the entropic agent prices like a mean-variance agent. Globally they differ, since $R$ is convex and saturates at a finite radius, while an affine price does neither.

## 3. The multiplier at the boundary

**Theorem 8 (exact saturation and the multiplier's behaviour).** Let $m=\operatorname{ess\,inf}V$ and $\rho_{\mathrm{sat}}=-\log P(V=m)$. Then

1. $R(\rho)>m$ and the constraint is active for $\rho<\rho_{\mathrm{sat}}$, with multiplier $\lambda^\ast(\rho)$ strictly increasing and $\lambda^\ast(\rho)\to\infty$ as $\rho\uparrow\rho_{\mathrm{sat}}$;
2. $R(\rho)=m$ and the constraint is slack for $\rho>\rho_{\mathrm{sat}}$, with multiplier $0$;
3. $\lim_{\lambda\to\infty}-\frac{\rho+\psi(\lambda)}{\lambda}=\operatorname{ess\,inf}V$ for every $\rho$: the inner boundary of the dual is $\lambda=\infty$, not $\lambda=0$.

*Proof.* $D(P_\lambda\|P)=\lambda\psi'(\lambda)-\psi(\lambda)$ is continuous and strictly increasing on $(0,\infty)$ whenever $V$ is non-degenerate under $P_\lambda$, with limits $0$ at $\lambda=0$ and $\rho_{\mathrm{sat}}$ at $\lambda=\infty$; invert it. For (3), $-\frac{\rho+\psi(\lambda)}{\lambda}=-\rho/\lambda-\frac1\lambda\log\mathbb E_Pe^{-\lambda V}\to 0-m$ by Laplace's method. $\square$

The previous version read the dual's boundary as "$\lambda\downarrow0$ gives $\operatorname{ess\,inf}V$", which is backwards: $\lambda\downarrow0$ gives $\mathbb E_P[V]$ plus $-\rho/\lambda\to-\infty$, i.e. the value at $\rho=0$ approached from a direction that diverges. The correct pair of limit statements is $\lambda\to\infty\Rightarrow$ worst case at any radius, $\lambda\to0$ with $\rho/\lambda\to0\Rightarrow$ prior mean. And on a finite $\Omega$ the saturation radius is finite and explicit — there is no infinite-multiplier regime in the official model, only an infinite *limit* of the multiplier as the radius approaches $\rho_{\mathrm{sat}}$ from below.

*Illustration.* $V\in\{0,-20\}$ with $P(V=-20)=0.1$: $\mathbb E_P[V]=-2$, $\rho_{\mathrm{sat}}=\log10\approx2.3026$, and at $\rho=0.5$ the feasible worst-case mass on $-20$ is the $q'$ solving $D(q'\|0.1)=0.5$, namely $q'\approx0.495$, so $R(0.5)\approx-9.90$: more than half of the saturation loss is available for a fifth of the saturation budget.

## 4. The critical radius that invalidates a trade

A trade with payoff $G$ is *robustly profitable* at radius $\rho$ iff $W(\rho):=\inf_{D(Q\|P)\le\rho}\mathbb E_Q[G]>0$. By Theorem 2 applied to $-G$, with $\psi_G(\lambda)=\log\mathbb E_Pe^{\lambda G}$,
$$
W(\rho)=-\sup_{\lambda>0}\Bigl\{-\frac{\rho+\psi_G(\lambda)}{\lambda}\Bigr\},
$$
and $W$ is concave and nonincreasing in $\rho$ with $W(0)=\mathbb E_P[G]$.

**Theorem 9 (critical entropy radius, exact).** If $\mathbb E_P[G]>0$ and $P(G\le0)>0$, set
$$
\rho^\ast=\min\bigl\{D(Q\|P):\ \mathbb E_Q[G]\le0\bigr\}.
$$
Then $W(\rho)>0$ for $\rho<\rho^\ast$ and $W(\rho)\le0$ for $\rho\ge\rho^\ast$; the minimising $Q$ satisfies $\mathbb E_Q[G]=0$, and $\rho^\ast$ is finite. If $P(G>0)=1$ then $\rho^\ast=+\infty$.

*Proof.* The feasible set $\{Q:\mathbb E_Q[G]\le0\}$ is a closed convex subset of the simplex intersected with the hyperplane $\mathbb E_Q[G]\le0$; the divergence $D(\cdot\|P)$ is strictly convex and continuous on it (with $-\infty$ boundary behaviour), so the minimum is attained at a unique $Q^\ast$ with $\mathbb E_{Q^\ast}[G]=0$ by the KKT condition unless the hyperplane misses the simplex. If $P(G>0)=1$ every $Q\ll P$ has $\mathbb E_Q[G]>0$, so the set is empty. The equivalence with the sign of $W$ is the definition of $W$. $\square$

**Corollary 10 (binary payoff, closed form).** For $G\in\{g,-c\}$, $g,c>0$, with $q=P(G=g)$ and $q>c/(g+c)$,
$$
\rho^\ast=D\Bigl(\frac{c}{g+c}\,\Big\|\,q\Bigr)
=\frac{c}{g+c}\log\frac{c}{(g+c)q}+\frac{g}{g+c}\log\frac{g}{(g+c)(1-q)} .
$$

*Proof.* On a two-point space $Q$ is determined by $q'=Q(g)$, $\mathbb E_QG=q'(g+c)-c$, and $D(q'\|q)$ is strictly convex in $q'$ with minimum at $q'=q$; the constraint $\mathbb E_QG\le0$ is $q'\le c/(g+c)$, so the minimiser is $q'=c/(g+c)$ when $q>c/(g+c)$. $\square$

*Illustration.* $G=10$ with probability $0.95$ and $G=-100$ with probability $0.05$: $\mathbb E_P[G]=4.5>0$, the break-even mixture is $c/(g+c)=100/110$, and $\rho^\ast\approx0.0144$. A gain that looks nine-to-one safe is destroyed by an adversary with 0.014 nats of divergence — the price of robustness is small exactly when the loss tail is short and the win probability is close to the break-even mixture. Compare the [Fisher–Rao](FisherRao.md) efficiency, where the same tilt appears with a sign chosen by evidence rather than by an adversary.

## 5. Comparative statics

1. **Monotone, convex.** $R$ is nonincreasing and convex in $\rho$ (Theorem 4); $\Pi=\mathbb E_PV-R$ is nondecreasing and concave.
2. **Order-preserving.** $V\le V'$ pointwise implies $R_V\le R_{V'}$.
3. **Translation.** $R_{V+c}=R_V+c$.
4. **Scaling.** $R_{cV}=cR_V$ for $c>0$; with 1–4, $R$ is a convex risk measure (law-invariant only with $P$ fixed).
5. **Ambiguity premium.** $\Pi(\rho)$ is increasing in $\sigma$ for fixed $\rho$ (Theorem 5) locally, and in general not monotone in higher moments: two positions with the same variance can have different $\rho_{\mathrm{sat}}$ and different $\Pi$ at moderate $\rho$.

## 6. Where the construction collapses

**Theorem 11 (tail dichotomy, via exponential moments).** The following are equivalent:

1. $R(\rho)>-\infty$ for every $\rho>0$;
2. there is $\lambda>0$ with $\mathbb E_P[e^{-\lambda V}]<\infty$;
3. for integer-valued $V\le0$ with $p_k=P(V\le-k)>0$: $\sup_{k\ge1}k/\log(1/p_k)<\infty$.

*Proof.* (2)$\Rightarrow$(1) is the Gibbs bound of Theorem 2, valid for every finite-moment $\lambda$. (3)$\Leftrightarrow$(2): if $p_k\le e^{-ck}$ then the exponential moment is finite for $\lambda<c$; conversely if $\log(1/p_k)/k\to0$ along a subsequence then $p_{k_j}\ge e^{-\epsilon k_j}$ for every $\epsilon>0$ and large $j$, so $\mathbb E_Pe^{\lambda(-V)}=\infty$ for every $\lambda>0$. (1)$\Rightarrow$(2): suppose no exponential moment is finite. Choose a subsequence $k_j$ with $L_{k_j}:=\log(1/p_{k_j})\le k_j/j^2$ and $k_j\ge 2^{2^j}$, and put mass $q_j=1/(jk_j)$ on the level set $\{V\le-k_j\}$. Then $\sum_jq_j\le1$, the total mass assigned is $\sum_jq_jk_j=\sum_j1/j=\infty$, and the divergence cost is at most
$$
\sum_j q_jL_{k_j}+\sum_j q_j\log\frac1{q_j}\ \le\ \sum_j\frac1{j^3}+\sum_j\frac{\log(jk_j)}{jk_j}\ <\ \infty,
$$
so $Q$ is feasible for every $\rho\ge$ that cost and has $\mathbb E_Q[V]=-\infty$; hence $R(\rho)=-\infty$. $\square$

A power-law tail ($p_k\asymp k^{-\alpha}$) violates (3) and collapses the robust value at every positive radius; a geometric tail ($p_k\asymp e^{-ck}$) satisfies it; boundedness from below is sufficient but so is any exponential moment. The previous version stated the criterion as "if and only if $\sup_k k/\log(1/p_k)=\infty$" together with a heuristic replacement argument; the implication used there (place mass $q_k\asymp\rho/\log(1/p_k)$ at level $k$) gives the *lower* bound on $R$ correctly but not the construction, which is supplied above.

In Figgie this is the seller's position: a seat short of goal cards has unbounded downside under any law with a heavy left tail, and whether its robust reservation price exists at all depends on the exponential moment of the deck law admitted. Under the finite uniform prior of the [official specialization](../../Figgie.md#official-specialization) every payoff is bounded and $\rho_{\mathrm{sat}}$ is finite and explicit; under a heavy-tailed extension the entropic ball contains laws with infinite expected loss and the price collapses at every positive radius. The construction is well posed for the buyer of goal cards, whose loss is bounded by the premium paid, and for any position after the loss is capped by a credit limit — which is exactly the role the admissibility constraints of the [canonical model](../../Figgie.md#parameters-and-admissibility) play in the finite game.

[Ben-Tal and Nemirovski, Robust convex optimization](https://doi.org/10.1287/moor.23.4.769) · [Lam, Robust sensitivity analysis for stochastic systems](https://doi.org/10.1287/moor.2015.0747) · [Donsker and Varadhan, Asymptotic evaluation of certain Markov process expectations](https://doi.org/10.1002/cpa.3160290104).
