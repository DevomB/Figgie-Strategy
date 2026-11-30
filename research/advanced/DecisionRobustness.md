# Exact projective decision robustness

This chapter carries the monograph's principal new result. It answers one question exactly: **how much must a posterior be distorted, measured in the metric under which Bayesian updating is an isometry, before a profitable net transaction becomes unprofitable** — and, with a fixed action menu, before the nominally optimal action stops being optimal. The answer is a closed form in terms of two numbers, the expected gain and the expected loss.

The reason to measure distortion in the Hilbert metric is not that it is fashionable but that, among the six metrics compared in Section 7, it is the one for which the radius is exact and attained by an explicit reweighting on every finite support, and in which a Bayesian update is an isometry ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 3 and Corollary 4). No claim of uniqueness beyond that list is made: the comparison is a statement about those six, not a theorem about all information metrics. Entropic robustness ([EntropicRobustness](EntropicRobustness.md)) answers the same question for $D_{\mathrm{KL}}$ and is not in closed form except on binary supports; total variation is unbounded relative to $d_H$ ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 9), so a TV ball carries almost no decision information near the boundary of the simplex, while the $d_H$ ball carries exact information everywhere.

Throughout, $\Omega$ is a finite hidden-world set with $\lvert\Omega\rvert=N\ge2$; $\Delta$ is the probability simplex, $\Delta^\circ$ its relative interior; $\mu\in\Delta^\circ$ is the nominal posterior, which is assumed strictly positive; $G\in\mathbb R^\Omega$ is a *net transaction payoff* — the realised change in wealth, including the price paid, if the transaction is executed — so that $G>0$ on the states where it gains and $G<0$ where it loses. The transaction is profitable at $\nu$ when $\mathbb E_\nu[G]>0$.

## 1. The two numbers

$$
A=\mathbb E_\mu[G_+]=\sum_{\omega}\mu_\omega\max(G_\omega,0),\qquad
B=\mathbb E_\mu[G_-]=\sum_{\omega}\mu_\omega\max(-G_\omega,0),
$$

so that $\mathbb E_\mu[G]=A-B$. These are not normalisations of anything: $A$ is the nominal expected gain and $B$ the nominal expected loss, both in currency units. Put $m=\min_\omega G_\omega$ and $M=\max_\omega G_\omega$.

**Definition 1 (projective robustness radius).**
$$
R_H(G;\mu)=\inf\bigl\{d_H(\mu,\nu):\ \nu\in\Delta^\circ,\ \mathbb E_\nu[G]\le0\bigr\}.
$$

Three conventions matter and are adopted once:

* $d_H(\mu,\nu)=\log\frac{\max_\omega\nu_\omega/\mu_\omega}{\min_\omega\nu_\omega/\mu_\omega}$ for $\mu,\nu\in\Delta^\circ$ ([ProjectiveGeometry](ProjectiveGeometry.md) Definition 1); it is symmetric in its two arguments ($\mu/\nu$ is the reciprocal ratio set) and is not a function of either argument alone.
* If $\nu$ vanishes where $\mu$ does not we set $d_H(\mu,\nu)=+\infty$. With this convention the infimum in Definition 1 is unchanged when the constraint $\nu\in\Delta^\circ$ is relaxed to $\nu\in\Delta$: strictly positive $\nu$ are feasible, and every additional feasible point has infinite distance. So *projective* robustness is a statement about distortion of likelihoods, and support elimination is not a cheaper way to break a transaction — it is an infinitely expensive one. This is exactly where the projective and entropic answers diverge. Under $D_{\mathrm{KL}}$ the radius is $0$ when $\mathbb E_\mu G\le0$; $+\infty$ when $\min_\omega G_\omega>0$; $-\log\mathbb P_\mu(G=0)$ when $\min_\omega G_\omega=0$ and $\mathbb E_\mu G>0$ — there the feasible set is the face $\{Q:Q(G<0)=0\}$ and only mass on *indifference* helps; and $-\log\mathbb E_\mu e^{-\lambda^\ast G}$ with $\lambda^\ast$ the unique root of $\mathbb E_\mu[Ge^{-\lambda G}]=0$ when $\min_\omega G_\omega<0<\mathbb E_\mu G$ — the four-regime law of [EntropicRobustness](EntropicRobustness.md) Theorem 3.
* Nothing below requires $\mu$ to be the equilibrium belief of a game. $\mu$ is a belief, $G$ is a payoff, and the radius is a property of the pair.

## 2. The radius, exactly

**Theorem 2 (projective robustness radius).**
$$
\boxed{
R_H(G;\mu)=
\begin{cases}
0, & A\le B,\\[2pt]
\log\dfrac AB, & A>B>0,\\[6pt]
+\infty, & A>0,\ B=0 .
\end{cases}}
$$

The three cases are exhaustive and mutually exclusive: $A\le B$ covers break-even and net-losing transactions (including $A=B=0$, i.e.\ $G\equiv0$ $\mu$-a.e.); $A>B>0$ is the profitable mixed-sign regime; $A>B$ with $B=0$ means $G\ge0$ $\mu$-a.e.\ with $G>0$ somewhere on a set of positive $\mu$-mass, a transaction with no downside at the nominal belief.

*Proof.* **Reduction to a box.** Write $\nu_\omega=\mu_\omega s_\omega/c$ with $c=\sum_\omega\mu_\omega s_\omega$ and $s\in(0,\infty)^\Omega$. Then $\mathbb E_\nu[G]$ is invariant under rescaling $s$, so normalise $\min_\omega s_\omega=1$; then $d_H(\mu,\nu)=\log\max_\omega s_\omega$. Writing $r=d_H(\mu,\nu)$, the feasible set is exactly
$$
s_\omega\in[1,e^{r}]\quad\text{for all }\omega,\qquad \max_\omega s_\omega=e^r .
$$

**Lower bound.** Suppose $r<\log(A/B)$ when $A>B>0$. Since $s_\omega\ge1$ on $\{G>0\}$ and $s_\omega\le e^r$ on $\{G<0\}$,
$$
\sum_\omega\mu_\omega s_\omega G_\omega
=\sum_{G>0}\mu_\omega s_\omega G_\omega-\sum_{G<0}\mu_\omega s_\omega(-G_\omega)
\ \ge\ \sum_{G>0}\mu_\omega G_\omega-e^r\sum_{G<0}\mu_\omega(-G_\omega)
=A-e^rB>0 .
$$
The denominator $\sum_\omega\mu_\omega s_\omega$ is positive, so $\mathbb E_\nu[G]>0$. Hence $R_H\ge\log(A/B)$: no posterior at projective distance below $\log(A/B)$ makes the transaction unprofitable. The same computation with $B=0$ gives $A-e^rB=A>0$ for every $r$, so $R_H=+\infty$.

**Attainment.** If $A>B>0$ take
$$
s_\omega=\begin{cases}1, & G_\omega\ge0,\\ A/B, & G_\omega<0,\end{cases}
\qquad \nu^\ast_\omega=\frac{\mu_\omega s_\omega}{\sum_\omega\mu_\omega s_\omega}.
$$
Then $\max s=A/B$, $\min s=1$, so $d_H(\mu,\nu^\ast)=\log(A/B)$, and the numerator is $A-(A/B)B=0$, so $\mathbb E_{\nu^\ast}[G]=0$. Hence $R_H\le\log(A/B)$, and with the lower bound, equality.

**The degenerate case.** If $A\le B$ then $\mathbb E_\mu[G]\le0$ and $\nu=\mu$ is feasible at distance $0$. $\square$

**Corollary 3 (what the radius is not).** $R_H$ is not a function of the nominal value $\mathbb E_\mu[G]=A-B$ alone, and not of the scale of $G$ alone: it is the logarithm of the ratio of the two one-sided moments, so two transactions with the same mean can have $R_H=0$ ($A=B$) or $R_H$ arbitrarily large ($B$ small, $A$ close to $B$). Its invariance group is exactly the positive scalings,
$$
R_H(\lambda G;\mu)=R_H(G;\mu)\quad(\lambda>0),\qquad
R_H(G+c\mathbf 1;\mu)\ne R_H(G;\mu)\ \text{in general.}
$$
*Positive homogeneity* holds because $(\lambda G)_\pm=\lambda G_\pm$ for $\lambda>0$, so $A$ and $B$ are both multiplied by $\lambda$. *Additive shifts are not a symmetry*: $A$ and $B$ are expectations of the positive and negative parts, not linear functionals of $G$, and shifting $G$ moves mass across the sign change. Witness: at $\mu=(\tfrac12,\tfrac12)$, $G=(1,-1)$ has $A=B=\tfrac12$ and $R_H=0$, while $G+2\mathbf 1=(3,1)$ has $A=2$, $B=0$ and $R_H=+\infty$ — the shift takes a marginal transaction to a no-downside one.

## 3. Attainment, the least favourable posterior, and equality

**Theorem 4 (the set of least favourable posteriors).** Let $A>B>0$ and $\rho=\log(A/B)$.

1. $\nu$ attains the infimum in Definition 1 **iff** there is $c>0$ with
$$
\nu_\omega\propto c\,\mu_\omega\ (G_\omega>0),\qquad
\nu_\omega\propto c\,\tfrac AB\,\mu_\omega\ (G_\omega<0),\qquad
\nu_\omega\propto c\,t_\omega\mu_\omega\ (G_\omega=0),\quad t_\omega\in[1,A/B],
$$
The scale $c$ is immaterial, and $d_H(\mu,\nu)=\rho$ holds automatically, because then $\max_\omega s_\omega=A/B$, attained on $\{G<0\}$, and $\min_\omega s_\omega=1$, attained on $\{G>0\}$.
2. Consequently the least favourable posterior is unique iff $\mu(\{G=0\})=0$; otherwise the attainment set is homeomorphic to the box $\prod_{\omega\in Z}[1,A/B]$ over the zero-payoff states $Z=\{\omega:G_\omega=0,\ \mu_\omega>0\}$ and has dimension
$$
z=\#\{\omega:G_\omega=0,\ \mu_\omega>0\}.
$$
Normalisation removes no further degree of freedom: the scale $c$ in (1) is already fixed by $\sum_\omega\nu_\omega=1$, and the parameters $t_\omega$ are unnormalised likelihood factors on states that enter neither the numerator $\mathbb E_\nu[G]$ nor the spread of $\nu/\mu$. Example: $\mu=(\tfrac12,\tfrac13,\tfrac16)$, $G=(2,-1,0)$ has $A=1$, $B=\tfrac13$, $\rho=\log3$, and $\nu\propto(\tfrac12,1,\tfrac{t}{6})$ attains the infimum for every $t\in[1,3]$, with $d_H(\mu,\nu)=\log3$ and $\mathbb E_\nu[G]=0$ throughout — a one-parameter family, $z=1$.
3. For every $\rho<\log(A/B)$ the infimum is not attained, and the value $\mathbb E_\nu[G]$ at distance $\rho$ is strictly positive.

*Proof.* (1) Equality in the lower bound requires equality in both $\sum_{G>0}\mu s G\ge A$ and $\sum_{G<0}\mu s(-G)\le e^rB$, i.e. $s=1$ $\mu$-a.e. on $\{G>0\}$ and $s=e^r$ $\mu$-a.e. on $\{G<0\}$; on $\{G=0\}$ the value of $s$ enters neither the numerator nor the sign, and $d_H=\rho$ only requires $1\le s\le A/B$ there. (2) The scale $c$ is fixed by normalisation, so $(t_\omega)_{\omega\in Z}\mapsto\nu$ is a homeomorphism of $\prod_{\omega\in Z}[1,A/B]$ onto the attainment set: each $t_\omega$ moves $\nu_\omega$ among the gain and loss coordinates without changing $\mathbb E_\nu[G]=0$, and the spread $\max_\omega s_\omega/\min_\omega s_\omega$ stays $A/B$ because its maximum is attained on $\{G<0\}$ and its minimum on $\{G>0\}$, both nonempty when $A>B>0$. Hence the dimension is $\lvert Z\rvert=z$, and the set is a point iff $Z=\varnothing$. (3) For $r<\log(A/B)$ the numerator is $\ge A-e^rB>0$ strictly, and it can be made arbitrarily close to $A-e^rB$ by $s\to e^r$ on $\{G<0\}$, so the value tends to $0$ but is never $0$. $\square$

Part (3) is the precise content of "the boundary is approached but not crossed": the infimum in Definition 1 is attained exactly at the critical radius, and exactly on the set of Theorem 4. In particular the least favourable posterior of the mixed-sign case is *not* obtained by pushing a posterior onto a boundary face of the simplex — it stays strictly positive, and the loss of profitability is a redistribution of likelihood between the gain states and the loss states.

**Corollary 5 (two equality regimes).**
1. *Break-even*: if $A=B>0$ then $R_H=0$ and the least favourable posterior is $\mu$ itself, where $\mathbb E_\mu[G]=0$ exactly. The nominal belief sits on the decision boundary.
2. *One-sided*: if $B=0<A$ then $R_H=+\infty$ and no finite projective distortion breaks the transaction, because a strictly positive posterior always retains mass on a gain state. The KL answer is piecewise, not a single number: if $G>0$ $\mu$-a.e.\ the KL radius is $+\infty$ as well; if instead $G\ge0$ $\mu$-a.e.\ and $G$ vanishes on a set of positive mass, every $Q$ with $\mathbb E_QG\le0$ must be supported on $\{G=0\}$, so the radius is $-\log\mathbb P_\mu(G=0)$ — positive but finite, and the KL ball does break the transaction, by deleting the gain states' mass while keeping the indifferent ones. So the two answers differ not because KL is cheaper at the boundary but because the KL ball *contains* boundary points and the projective ball does not.

## 4. Robust profitability under a bounded radius

**Theorem 6 (guaranteed transaction value over a projective ball).** Let $r\ge0$, $\lambda=e^r$, and $\mathcal B_r=\{\nu\in\Delta^\circ:d_H(\mu,\nu)\le r\}$. Relabel the states so that $G_1\le G_2\le\dots\le G_N$ and put
$$
P_k=\sum_{i\le k}\mu_i,\qquad S_k=\sum_{i\le k}\mu_iG_i,\qquad P_0=S_0=0 .
$$
Then
$$
\boxed{\ \inf_{\nu\in\mathcal B_r}\mathbb E_\nu[G]
=\min_{0\le k\le N}\ \frac{A-B+(\lambda-1)S_k}{1+(\lambda-1)P_k}\ }
$$
the minimum running over the $N+1$ **ordered payoff prefixes** only, with the minimising index characterised by $G_k\le V_r\le G_{k+1}$ (taking $G_0=-\infty$, $G_{N+1}=+\infty$; if $G$ has repeated values, any split among equal values is optimal).

*Proof.* **The ball is a box.** As in Theorem 2, write $\nu=\mu s/\langle\mu,s\rangle$; then $\mathbb E_\nu[G]=f(s):=\langle\mu,sG\rangle/\langle\mu,s\rangle$, and $d_H(\mu,\nu)\le r$ iff $s\in[1,\lambda]^\Omega$ up to a scale that $f$ ignores.

**Level sets are half-spaces.** For any $c$, since $\langle\mu,s\rangle>0$,
$$
\{s:f(s)\le c\}=\bigl\{s:\langle\mu,s(G-c\mathbf 1)\rangle\le0\bigr\},
$$
so $f$ is quasilinear and its sublevel sets are convex cones.

**The minimiser is a payoff prefix, by the derivative.** Fix $s$ with $\langle\mu,s\rangle>0$ and differentiate the linear-fractional objective in one coordinate:
$$
\frac{\partial f}{\partial s_i}=\frac{\mu_i\bigl(G_i-f(s)\bigr)}{\langle\mu,s\rangle},\qquad
\frac{\partial}{\partial s_i}\Bigl(\frac{\langle\mu,s(G-c\mathbf 1)\rangle}{\langle\mu,s\rangle}\Bigr)=\frac{\mu_i(G_i-c)}{\langle\mu,s\rangle}.
$$
So $f$ increases in $s_i$ exactly where $G_i>f(s)$ and decreases where $G_i<f(s)$; over the box $[1,\lambda]^\Omega$ the minimum therefore puts $s_i=\lambda$ wherever $G_i<c$ and $s_i=1$ wherever $G_i>c$ at the optimal level $c=V_r$, leaving only the coordinates with $G_i=V_r$ free. The free set is a set of equal payoffs, and moving $s_i$ inside it does not change $f$, so the value depends on the level set $\{G<V_r\}$ alone — after sorting, the prefix $\{1,\dots,k\}$ with $G_k\le V_r\le G_{k+1}$. Equivalently, minimising the linear form $\langle\mu,s(G-c\mathbf 1)\rangle$ over the box at $c=V_r$ has the same vertex. No subset other than a payoff prefix can be optimal, which is why the $2^N$ enumeration is unnecessary.

**The value is the prefix minimum.** For the prefix $s^{(k)}$ ($\lambda$ on $1..k$, $1$ elsewhere), $\langle\mu,s^{(k)}\rangle=1+(\lambda-1)P_k$ and $\langle\mu,s^{(k)}G\rangle=A-B+(\lambda-1)S_k$, so $f(s^{(k)})$ is the $k$-th displayed ratio; every prefix is feasible, whence $V_r\le\min_kR_k$; and the minimiser is a prefix, whence $V_r\ge\min_kR_k$. Composing with $G\mapsto-G$ gives the corresponding maximum. $\square$

The prefix formula is the exact answer and costs one sort and $N+1$ ratios. It also explains why the $2^N$ enumeration is unnecessary: the objective is linear-fractional, so its level sets are half-spaces and the extremal point of the box is a level set of $G$, not an arbitrary subset. Only where the prefix min is inconvenient is the closed bound below preferable, and that bound has a restricted range.

**Corollary 6a (closed bound, and where it fails).** For $0\le r\le\log(A/B)$,
$$
V_r\ \ge\ e^{-r}\bigl(A-e^rB\bigr)\ \ge\ 0,
$$
with equality at $r=0$ (value $A-B$) and at $r=\log(A/B)$ (value $0$). For $r>\log(A/B)$ the displayed bound is **false**.

*Proof.* Each prefix numerator is $N_k=A-B+(\lambda-1)S_k\ge A-\lambda B$, since $S_k\ge-B$, and each denominator is $D_k=1+(\lambda-1)P_k\le\lambda$. On the stated range $A-\lambda B\ge0$, so $N_k\ge A-\lambda B\ge0$ and $N_k/D_k\ge N_k/\lambda\ge(A-\lambda B)/\lambda$. Both steps need the numerator's sign: dividing a *negative* $N_k$ by the smaller denominator $D_k\le\lambda$ decreases it. Witness for the failure: $\mu=(\tfrac12,\tfrac12)$, $G=(3,-1)$, $A=\tfrac32$, $B=\tfrac12$, $r=2$; the prefix formula gives $V_2=-\tfrac{1.5-7.389\cdot0.5}{1+6.389\cdot0.5}=-0.52319$, while $e^{-2}(A-e^2B)=-0.29700>V_2$. $\square$

**Worked check (Theorems 2 and 4).** For $\mu=(\tfrac12,\tfrac13,\tfrac16)$ and $G=(1,1,-2)$: $A=\tfrac56$, $B=\tfrac13$, so $R_H=\log\tfrac52\approx0.9163$; the least favourable posterior is $\nu^\ast\propto(\tfrac12,\tfrac13,\tfrac52\cdot\tfrac16)=(\tfrac12,\tfrac13,\tfrac5{12})\propto(\tfrac25,\tfrac4{15},\tfrac13)$, at which $\mathbb E_{\nu^\ast}[G]=\tfrac25+\tfrac4{15}-\tfrac23=0$ and $\nu^\ast/\mu=(\tfrac45,\tfrac45,2)$, a spread of $\tfrac52$. The uniform posterior is *not* least favourable: it also satisfies $\mathbb E[G]=0$, but $\nu/\mu=(2/3,1,2)$ has spread $3>\tfrac52$, so it lies strictly outside $\mathcal B_{\log(5/2)}$.

**What Lean establishes, and what it does not.** `proofs/Figgie/Projective.lean` formalises the *unnormalised* arithmetic. `projective_lower_bound` proves $\sum_\omega\mu_\omega s_\omega G_\omega\ge A-\lambda B$ for $s\in[1,\lambda]^\Omega$; `projective_break_even` proves that the extremal factor attains $A-\lambda B$ exactly; `projective_robust_sign` proves the sign of that sum. The step to probabilities is formalised separately, and only under an explicit positive normaliser: `projValue_sign_iff` shows that when $\sum_\omega\mu_\omega s_\omega>0$ the sign of $\mathbb E_\nu[G]$ equals the sign of the numerator, and `projTilt_zero_normalised` shows that under the same hypothesis the extremal factor makes the *normalised* expectation zero when $rB=A$. Without that hypothesis the quotient is not a probability, which is why it is a hypothesis and not a side condition. What remains text-only is the metric identification $\log\lambda=R_H$, because Lean here has no real logarithm.

**Corollary 7 (robust decision: weak versus strict optimality).** With a fixed action menu $A$ and $W(\mu)=\max_a\langle u_a,\mu\rangle$, put
$$
R_{\mathrm{val}}(a,\mu)=\min\bigl\{R_H(u_a-u_b;\mu):\ b\in A,\ u_b\ne u_a\bigr\},
$$
Assume $a$ is weakly optimal at the nominal belief $\mu$. Then:
1. $a$ is *weakly* optimal at every $\nu\in\mathcal B_r$ **iff** $r\le R_{\mathrm{val}}(a,\mu)$.
2. $a$ is *strictly* optimal at every $\nu\in\mathcal B_r$ **iff** no distinct label $b$ has $u_b=u_a$ and $r<R_{\mathrm{val}}(a,\mu)$.
3. The value obeys $\lvert W(\nu)-W(\mu)\rvert\le(\max_a\lVert u_a\rVert_\infty)(e^r-1)$ for all $\nu\in\mathcal B_r$.

*Proof.* Fix $b$ with $u_b\ne u_a$ and put $G=u_a-u_b$. By Theorem 2, $\{\nu:\mathbb E_\nu G<0\}$ is empty when $R_H(G;\mu)=+\infty$ and otherwise consists exactly of the beliefs at distance $>R_H(G;\mu)$ from $\mu$: the infimum in Definition 1 runs over the closed region $\{\mathbb E_\nu G\le0\}$ and is attained on its boundary $\{\mathbb E_\nu G=0\}$, which is a *tie*. Because $a$ is weakly optimal at $\mu$, every such rival has $\mathbb E_\mu G\ge0$; hence weak optimality on the ball holds iff $r\le R_H(G;\mu)$ for every payoff-distinct rival. Strict optimality also requires that no distinct label has identical payoff vector; subject to that, it holds throughout the ball iff $r<R_{\mathrm{val}}$. At a nominal tie the corresponding radius is zero, so the strict condition fails for every $r\ge0$. Payoff-identical rivals have $G\equiv0$, hence $\mathbb E_\nu G=0$ identically; they do not restrict weak optimality but do preclude strict optimality over labels. The value bound is Theorem 2(1) of [PerturbationTheory](PerturbationTheory.md) applied to the max-norm bound, with the belief displacement converted by $\lVert\nu-\mu\rVert_1\le e^r-1$ ([ProjectiveGeometry](ProjectiveGeometry.md) Proposition 5). $\square$

Two distances are in play and must not be conflated. $R_H(G;\mu)$ is the distance from $\mu$ to the **tie** $\{\mathbb E_\nu G=0\}$ — the first belief at which the two actions are equally good. **Strict reversal** begins immediately beyond it and has no attained distance: its infimum is again $R_H$, approached but never reached, which is why weak optimality survives at $r=R_H$ and strict optimality does not. In particular a nominal tie, $R_H=0$, is weakly robust only for $r=0$, and a payoff-identical rival never restricts $r$ at all.

## 5. Action menus: contrasts, ties, labels and value

For an action menu $A$ define, for $a\ne b$,
$$
G_{ab}=u_a-u_b,\qquad
R_{ab}(\mu)=R_H(G_{ab};\mu),\qquad
R(a,\mu)=\min_{b\ne a}R_{ab}(\mu).
$$

**Proposition 8 (structure of the multi-action radius).** Suppose $a$ is optimal at $\mu$.

1. $R_{ab}(\mu)=0$ iff $\mathbb E_\mu[G_{ab}]\le0$ iff $b$ is at least as good as $a$ at $\mu$; hence $R(a,\mu)=0$ iff some $b\ne a$ ties with $a$ at $\mu$. An action that is *strictly* optimal therefore has $R(a,\mu)>0$.
2. $R_{ab}(\mu)=+\infty$ iff $u_a-u_b\ge0$ $\mu$-a.e. with strict inequality on a set of positive $\mu$-mass — that is, iff $b$ is dominated by $a$ at the nominal belief. Dominated rivals impose no robustness constraint, which is correct: they are never optimal, and moving the belief does not make them so at any finite projective cost.
3. If $u_b=u_a$ identically then $R_{ab}=0$ and $R(a,\mu)=0$, yet the optimal *value* is unaffected at every belief. This is why the label and the value must be distinguished:
$$
R_{\text{lab}}(a,\mu)=\min_{b\ne a}R_{ab}(\mu),
\qquad
R_{\text{val}}(a,\mu)=\min_{b:\ u_b\ne u_a}R_{ab}(\mu),
$$
and $R_{\text{lab}}\le R_{\text{val}}$, with equality iff no other action shares $a$'s payoff vector.
4. If $a$ is uniquely optimal then the nearest reversal point is at distance $R_{\text{val}}(a,\mu)$, and it is the posterior $\nu$ of Theorem 4 applied to the contrast $G_{ab}$ of the minimising rival $b$: there $a$ and $b$ are exactly tied and every other action is strictly worse, provided $r<R_{\text{val}}$ and $b$ was the unique minimiser.

*Proof.* (1) $\mathbb E_\mu[G_{ab}]=\langle u_a-u_b,\mu\rangle$; Theorem 2 gives $R=0$ iff $A\le B$ iff $\langle u_a-u_b,\mu\rangle\le0$. (2) $R=+\infty$ iff $A>0=B$, i.e.\ $G_{ab}\ge0$ $\mu$-a.e.\ with positive mass on $\{G_{ab}>0\}$, i.e.\ $\langle u_a-u_b,\nu\rangle>0$ for every $\nu\in\Delta^\circ$; such $b$ can never be optimal. (3) $G_{ab}\equiv0$ gives $A=B=0$. (4) is Theorem 4 applied to the minimising contrast. $\square$

The asymmetric tie-breaking rule of a trading protocol does not enter: $R$ is a property of payoffs, not of which action the player happens to name among ties. That separation was missing from the earlier version of [PolyhedralStrategy](PolyhedralStrategy.md) and is the reason [PolicySensitivity](PolicySensitivity.md) treats the policy *correspondence* rather than a function.

**Corollary 9 (comparison with the polyhedral radii).** Let $d=u_a-u_b$, $\mu\in\Delta^\circ$, $\langle d,\mu\rangle>0$. The two ambient inequalities give lower bounds on the simplex-constrained distances:
$$
\frac{\langle d,\mu\rangle}{\lVert d\rVert_2}\ \le\ \operatorname{dist}_2\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr)\quad\text{and}\quad
\frac{\langle d,\mu\rangle}{\operatorname{osc}(d)}\le\operatorname{dist}_{\mathrm{TV}}\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr),
$$
and both bounds are attained exactly under the capacity conditions of [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6(3) for total variation (where the value is $\langle d,\mu\rangle/\operatorname{osc}(d)$ whenever the two extreme sets can absorb the transfer) and Theorem 6(5) for the Euclidean distance (where the value is $\langle d,\mu\rangle/\lVert\tilde d\rVert_2$ whenever the affine-hull projection falls in the simplex). The ambient duality bound $\langle d,\mu\rangle/\lVert d\rVert_\infty$, which [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 7 proves sharp over $\mathbb R^\Omega$, is *not* in general the simplex-constrained TV radius: the simplex constraint can only increase the distance, and the extremal ambient perturbation $\varepsilon\operatorname{sign}(d_j)e_j$ is not a difference of beliefs.

*Proof.* The oscillation inequality $\lvert\langle d,\nu-\mu\rangle\rvert\le\tfrac12\operatorname{osc}(d)\lVert\nu-\mu\rVert_1$ ([PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6) gives $\lVert\nu-\mu\rVert_1\ge2\langle d,\mu\rangle/\operatorname{osc}(d)$ for any $\nu$ with $\langle d,\nu\rangle\le0$. The $\ell_2$ statement is $\lvert\langle d,\nu-\mu\rangle\rvert\le\lVert d\rVert_2\lVert\nu-\mu\rVert_2$ with $\lVert d\rVert_2\ge\lVert d\rVert_\infty$; both are ambient inequalities, hence lower bounds on the constrained distance. The attainment condition is the equality case of Hölder with the support of $\nu-\mu$. $\square$

## 6. The exact answer for the other geometries

Fix a contrast $d\in\mathbb R^\Omega$, a nominal $\mu\in\Delta^\circ$, and $e=\langle d,\mu\rangle>0$. Two geometries give closed forms for the *radius of the half-space* and the rest do not; the binary case ($N=2$) is closed in all six, and that is where the comparison is exact rather than asymptotic.

**Theorem 10 (binary case, all six).** On $\Omega=\{L,H\}$ write $d=(d_L,d_H)$, $d_H>d_L$, $\mu=(1-q,q)$, and let $q^\ast=-d_L/(d_H-d_L)$ be the break-even probability of the high state, so that $e=(d_H-d_L)(q-q^\ast)$.

| Geometry | radius from $\mu$ to $\{\mathbb E_\nu[d]\le0\}$ |
|---|---|
| Hilbert $d_H$ | $\bigl\lvert\log\frac{q(1-q^\ast)}{q^\ast(1-q)}\bigr\rvert$ |
| total variation | $\lvert q-q^\ast\rvert$ |
| KL, $\inf D_{\mathrm{KL}}(\nu\Vert\mu)$ | $q^\ast\log\frac{q^\ast}{q}+(1-q^\ast)\log\frac{1-q^\ast}{1-q}$ |
| KL, $\inf D_{\mathrm{KL}}(\mu\Vert\nu)$ | $q\log\frac{q}{q^\ast}+(1-q)\log\frac{1-q}{1-q^\ast}$ |
| Fisher–Rao | $2\arccos\bigl(\sqrt{qq^\ast}+\sqrt{(1-q)(1-q^\ast)}\bigr)$ |
| Euclidean $\ell_2$ | $\sqrt2\,\lvert q-q^\ast\rvert$ |
| Wasserstein$_1$ on $\{L,H\}$ with $D=\lvert H-L\rvert$ | $D\lvert q-q^\ast\rvert$ |

*Proof.* All seven are the distance from a point to a point (the feasible set is the single point $q^\ast$ in the one-dimensional simplex): Hilbert by [ProjectiveGeometry](ProjectiveGeometry.md) Theorem 6; TV and $\ell_2$ by direct computation; KL by the Gibbs inequality applied at $q^\ast$; Fisher–Rao by [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 7; Wasserstein$_1$ because the optimal coupling between $(q,1-q)$ and $(q^\ast,1-q^\ast)$ moves $\lvert q-q^\ast\rvert$ mass across the distance $D$. $\square$

Note that the two KL directions differ, and that the *reverse* KL is the one that appears in the entropic robustness theorem for the dual reason: the dual $\sup_\lambda-\log\mathbb E_\mu e^{-\lambda d}$ is the forward projection. Both are displayed because the earlier literature in this repository used them interchangeably.

**Proposition 11 (general $N$: what is exact and what is not).**

1. *Total variation.* $\operatorname{dist}_{\mathrm{TV}}\bigl(\mu,\{\langle d,\cdot\rangle\le0\}\bigr)\ge e/\operatorname{osc}(d)$, with equality iff the capacity condition of [PolyhedralStrategy](PolyhedralStrategy.md) Theorem 6(3) holds — with $D^{\pm}=\arg\max/\arg\min d$ and $t=e/\operatorname{osc}(d)$, that is $\mu(D^+)\ge t$ and $1-\mu(D^-)\ge t$; when it fails the value is strictly larger and equals the transportation program of Theorem 6(4) there.
2. *Euclidean.* The affine-hull projection is $\nu^\ast=\mu-\lambda(d-\bar d\mathbf 1)$, $\lambda=e/\lVert d-\bar d\mathbf 1\rVert_2^2$, $\bar d=\frac1N\sum_\omega d_\omega$; then $\operatorname{dist}_2=e/\lVert d-\bar d\mathbf 1\rVert_2$ **if** $\nu^\ast\in\Delta$, and strictly more otherwise, the true value being the minimum over faces of the simplex containing the projection.
3. *Hilbert.* Exact by Theorem 2 with $G=d$: $R_H=\log(A/B)$ on the mixed-sign profitable region.
4. *KL.* No closed form beyond $N=2$; the value is $\sup_{\lambda\ge0}-\log\mathbb E_\mu[e^{-\lambda d}]$ ([EntropicRobustness](EntropicRobustness.md) Theorem 3), and the minimiser is the exponential tilt $\nu_\lambda\propto\mu e^{-\lambda d}$ at the $\lambda$ where the constraint binds, when such $\lambda$ exists.
5. *Fisher–Rao.* No closed form; the value is $2\arcsin$ of the geodesic distance to the indifferences submanifold, characterised variationally by Theorem 7 of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) and bounded below by the Hilbert radius through $d_{FR}\ge$ (the chord length in the $\sqrt p$ embedding), which is *not* a Lipschitz comparison and must not be used as one.

*Proof.* (1) is the oscillation inequality with its equality case. (2) is Lagrange multipliers on the affine hull $\{\sum\nu=1\}$ followed by feasibility. (3) is Theorem 2. (4) is the standard convex-dual computation; see [EntropicRobustness](EntropicRobustness.md). (5) follows since both are metrics on the same manifold and the Fisher–Rao geodesic is the great circle of Theorem 7 there, whereas the Hilbert geodesic is a chord. $\square$

The honest summary: **exact closed forms exist in the projective geometry (all $N$), in total variation and Euclidean geometry (with explicit feasibility conditions), and on binary supports in every geometry.** In the remaining cases the strongest available statements are variational characterisations and sharp bounds. Claiming more would be the defect this chapter exists to avoid.

## 7. What the radius means

**Likelihood-ratio distortion.** By Theorem 4 the least favourable posterior is a two-level reweighting: it multiplies the likelihood of every gain state by a common factor and every loss state by another, with a free choice only on states where the transaction neither gains nor loses. The radius $\log(A/B)$ is therefore the logarithm of the ratio of nominal expected gain to nominal expected loss — the *odds of the transaction*, in the same sense in which $\log\frac{q}{1-q}$ is the odds of a state. A transaction priced at even odds has $R_H=0$: it is already on the boundary, and no distortion is needed to break it.

**Relation to Bayesian geometry.** Because updating is an isometry in this metric ([ProjectiveGeometry](ProjectiveGeometry.md) Theorem 3 and Corollary 4), a likelihood ratio that is common across states does not change $R_H$: the *evidence* moves the belief and the radius together. Only the *asymmetry* of the likelihood across gain and loss states changes the radius, and by exactly the amount it moves the log-odds of the transaction. This is the structural reason the theory lives in projective geometry: $A/B$ is a likelihood ratio, and likelihood ratios are what the metric preserves.

**Relation to entropic robustness.** The two radii answer different questions. $R_H$ is a distortion of *likelihoods* and is a metric distance; the entropic radius $\rho^\ast$ is a distortion of *probabilities* measured by relative entropy and equals a Cramér–Chernoff-type exponent. They coincide on binary supports up to the reparametrisation of Theorem 10, which is a coincidence of dimension one and not a general identity.

**Relation to sequence risk.** The one-sided moments $A,B$ are exactly the objects of [SequenceRisk](../positions/SequenceRisk.md): the survivable factor of a repeated transaction is $\mathbb E[Y_+]/\mathbb E[Y_-]$, and the radius is its logarithm. A strategy with a large survivable factor is projectively robust; a strategy near even odds is not, whatever its nominal edge.

**Relation to information acquisition (heuristic, not established here).** By Theorem 6 the guaranteed value over a ball of radius $r$ is positive iff $r<\log(A/B)$. An observation moves the posterior, hence both $A/B$ and the radius at the new posterior; whether acquiring it is worth its cost is a value-of-information question, and the monotone comparison one would want — "a signal is worth acquiring iff it raises the log-odds of the transaction by more than the radius moves" — is *not* proved in this monograph and is recorded in [OpenProblems](../../OpenProblems.md).

**What this does not give.** It is not an equilibrium statement: $\mu$ is a belief, not a fixed point of a strategic interaction, and $G$ is fixed. When opponents respond to the player's belief, the reversal set is not a half-space and the radius of Definition 1 is the *fixed-opponent* radius. The gap between the fixed-opponent radius and the strategic one is precisely the object of [PolicySensitivity](PolicySensitivity.md) and [BeliefDynamics](BeliefDynamics.md) Theorems 9–11, and it is not closed here.

[Lemmens and Nussbaum, Nonlinear Perron–Frobenius Theory](https://doi.org/10.1017/CBO9781139026079) · [Cover and Thomas, Elements of Information Theory](https://doi.org/10.1002/047174882X) · [Boyd and Vandenberghe, Convex Optimization](https://doi.org/10.1017/CBO9780511804441).
