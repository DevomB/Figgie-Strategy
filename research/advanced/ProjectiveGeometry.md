# Hilbert projective geometry and positive operators for Bayesian filtering

[Canonical parameters, admissibility and settlement](../../Figgie.md).

[Belief dynamics](BeliefDynamics.md) used the Hilbert projective metric to prove that Bayesian updating is an isometry and that a mixing prediction step contracts. This chapter develops the geometry those statements live in, proves the contraction with its exact hypotheses, and states what the metric can and cannot deliver for the value function. The object is general — a positive cone and a linear operator — so it applies to any seat's filter over the deck and the opponents' allocations, to the [inference](../foundations/Inference.md) posteriors of the canonical model, and to any continuous-time or discrete-time refinement of them.

## 1. The cone, the simplex, and the metric

Let $K=\mathbb R_{>0}^{\Omega}$ be the open positive orthant, $\bar K$ its closure, and $\Delta^\circ=\{\mu\in K:\sum_\omega\mu_\omega=1\}$ the interior of the belief simplex.

**Definition 1 (Hilbert metric).** For $x,y\in K$,
$$
d_H(x,y)=\log\frac{\max_{\omega}x_\omega/y_\omega}{\min_{\omega}x_\omega/y_\omega}\ \in[0,\infty).
$$
The metric is scale invariant, $d_H(tx,sy)=d_H(x,y)$ for $t,s>0$, so it descends to $\Delta^\circ$. On $\bar K$ the formula is extended by $d_H(x,y)=+\infty$ whenever $\{x>0\}\ne\{y>0\}$; that extension is needed in §2 and is not a metric on $\bar K$ (it violates the triangle inequality across faces).

**Theorem 2 (it is a metric).** $d_H$ is a pseudo-metric on $K$ (symmetric, vanishes iff $x\propto y$, satisfies the triangle inequality) and a metric on $\Delta^\circ$.

*Proof.* Symmetry and the vanishing condition are immediate from the definition, with $d_H(x,y)=0$ iff all ratios $x_\omega/y_\omega$ coincide. For the triangle inequality write $r_\omega=x_\omega/y_\omega$ and $s_\omega=y_\omega/z_\omega$; then $x_\omega/z_\omega=r_\omega s_\omega$, so $\max(rs)\le\max r\max s$ and $\min(rs)\ge\min r\min s$, giving $d_H(x,z)\le d_H(x,y)+d_H(y,z)$. $\square$

**Theorem 3 (global isometry onto a normed space).** Write $\operatorname{clr}(\mu)_\omega=\log\mu_\omega-\frac1n\sum_{\omega'}\log\mu_{\omega'}$ for $n=\lvert\Omega\rvert$, and let
$$
H=\{z\in\mathbb R^\Omega:\textstyle\sum_\omega z_\omega=0\},\qquad
\lVert z\rVert_{\mathrm{var}}=\max_\omega z_\omega-\min_\omega z_\omega .
$$
Then $\operatorname{clr}:\Delta^\circ\to H$ is a bijection and for all $\mu,\nu\in\Delta^\circ$,
$$
d_H(\mu,\nu)=\bigl\lVert\operatorname{clr}(\mu)-\operatorname{clr}(\nu)\bigr\rVert_{\mathrm{var}} .
$$

*Proof.* $\operatorname{clr}(\mu)\in H$ by construction, and $\mu\mapsto\operatorname{clr}(\mu)$ is inverted by $z\mapsto e^{z}/\sum_\omega e^{z_\omega}$, so it is a bijection onto $H$. For the identity, $\operatorname{clr}(\mu)-\operatorname{clr}(\nu)=\log(\mu/\nu)-c\mathbf 1$ with $c$ the mean of $\log(\mu_\omega/\nu_\omega)$; the variation norm is invariant under adding a constant vector, so
$$
\bigl\lVert\operatorname{clr}\mu-\operatorname{clr}\nu\bigr\rVert_{\mathrm{var}}=\max_\omega\log\frac{\mu_\omega}{\nu_\omega}-\min_\omega\log\frac{\mu_\omega}{\nu_\omega}=d_H(\mu,\nu).\ \square
$$

There *is* therefore a global isometry to a normed space in every dimension — the claim to the contrary in the previous version of this chapter was wrong, and it is worth naming why the error is tempting. What fails above dimension one is not the existence of an isometry but the existence of a *Hilbert-space* isometry: $\lVert\cdot\rVert_{\mathrm{var}}$ is a polyhedral norm whose unit ball is a polytope (a hexagon in dimension two), not an ellipsoid, so $(\Delta^\circ,d_H)$ is a Finsler manifold with a polyhedral indicatrix and not a Riemannian one. That is the correct content of "Hilbert geometry is not Fisher–Rao geometry", and it has two consequences used below: the straight chord between two beliefs is a geodesic but not the only one ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) §2), and distances are Lipschitz, not smooth, functions of the coordinates.

**Corollary 4 (the $\operatorname{clr}$ coordinates are additive under updating).** For a likelihood vector $L>0$,
$$
\operatorname{clr}\bigl(B_y\mu\bigr)=\operatorname{clr}(\mu)+\operatorname{clr}(L),
$$
so the Bayesian update is a *translation* in the $\operatorname{clr}$ coordinates, hence an isometry of the variation norm.

*Proof.* $\log(B_y\mu)_\omega=\log\mu_\omega+\log L_\omega-\log\langle\mathbf 1,D\mu\rangle$; the additive constant is removed by centring. $\square$

Corollary 4 is the multivariate form of "the log-odds translates": on a two-point space $\operatorname{clr}(\mu)=(\tfrac12\log(\mu_1/\mu_0),-\tfrac12\log(\mu_1/\mu_0))$ and $\lVert\cdot\rVert_{\mathrm{var}}$ is twice the absolute log-odds, so Theorem 3 reduces to Theorem 6.

**Proposition 5 (basic comparisons).**
$$
d_H(\mu,\nu)\ \ge\ \max_\omega\Bigl\lvert\log\frac{\mu_\omega}{\nu_\omega}\Bigr\rvert,
\qquad
\lVert\mu-\nu\rVert_1\ \le\ e^{d_H(\mu,\nu)}-1,
\qquad
\operatorname{TV}(\mu,\nu)\le\tfrac12\bigl(e^{d_H(\mu,\nu)}-1\bigr).
$$

*Proof.* The first is $\max r/\min r\ge r_\omega$ and $\ge1/r_\omega$. For the second, $\mu_\omega-\nu_\omega=\nu_\omega(r_\omega-1)$ with $r_\omega\in[e^{-d},e^{d}]$, so $\sum_\omega\lvert\mu_\omega-\nu_\omega\rvert\le(e^{d}-1)\sum_\omega\nu_\omega=e^{d}-1$. $\square$

Two consequences matter. First, $d_H$ dominates total variation only through an exponential: it is a much stronger statement to contract $d_H$ than to contract TV, and a $d_H$-contraction statement cannot be converted into a linear TV rate. Second, on the one-dimensional simplex the metric is an exact isometry of log-odds.

**Theorem 6 (log-odds isometry on $\Delta_1$).** For $p,q\in(0,1)$,
$$
d_H\bigl((p,1-p),(q,1-q)\bigr)=\bigl\lvert\operatorname{logit}p-\operatorname{logit}q\bigr\rvert .
$$

*Proof.* The ratio vector is $(p/q,(1-p)/(1-q))$, so $d_H=\lvert\log(p/q)-\log((1-p)/(1-q))\rvert=\lvert\operatorname{logit}p-\operatorname{logit}q\rvert$. $\square$

## 2. Bayesian updating is a projective isometry

**Theorem 7 (diagonal isometry).** Let $L\ge0$ be a likelihood vector with $L_\omega>0$ for every $\omega\in\operatorname{supp}\mu\cup\operatorname{supp}\nu$, and $D=\operatorname{diag}(L)$. Then
$$
d_H(D\mu,D\nu)=d_H(\mu,\nu).
$$

*Proof.* $(D\mu)_\omega/(D\nu)_\omega=L_\omega\mu_\omega/(L_\omega\nu_\omega)=\mu_\omega/\nu_\omega$ for every $\omega$ in the common support; the ratio vector is unchanged, so the max and min ratios are unchanged. $\square$

The positivity hypothesis is not decoration. If $L_\omega=0$ for some $\omega$ with $\mu_\omega>0$ and $\nu_\omega>0$, both posteriors acquire a zero coordinate and, under the convention of Definition 1, the distance is $+\infty$: the update is then not an isometry of $d_H$ but a projection onto a face followed by an isometry *of that face*. Precisely, with $\Sigma=\operatorname{supp}L$ and $\mathcal F^\circ=\{z>0:\operatorname{supp}z=\Sigma,\ \sum z=1\}$, the map $z\mapsto Dz/\langle\mathbf 1,Dz\rangle$ is an isometry of $(\mathcal F^\circ,d_H^{\Sigma})$, where $d_H^\Sigma$ is the Hilbert metric of $\mathbb R^\Sigma_{>0}$. The correct general statement is therefore: *the update is an isometry of the relative Hilbert metric of the face it lands on*, and a composition of updates is an isometry on the intersection of the faces visited. This is the geometric content of [BeliefDynamics](BeliefDynamics.md) Theorem 6, and it explains both the exactness and the limitation: a Bayesian update moves the belief along a projective isometry, so it can move belief arbitrarily far in total variation while preserving relative distance to other beliefs. Nothing in a sequence of observations alone can make two filters merge, and nothing in it can put mass back on a coordinate that the evidence annihilated — only the prediction step can, and only if the transition kernel does.

**Corollary 8 (no forgetting without mixing).** If the state is static (the prediction step is the identity), then for any two priors and any observation history $y_{1:t}$ that is not null for either prior,
$$
d_H\bigl(\mu_t(\cdot\mid y_{1:t}),\ \nu_t(\cdot\mid y_{1:t})\bigr)=d_H(\mu_0,\nu_0).
$$

*Proof.* Induct on $t$ with Theorem 7. $\square$

## 3. Positive operators and Birkhoff contraction

Let $A$ be a linear map acting on $\mathbb R^\Omega$ and let $A>0$ mean every entry is strictly positive.

**Definition 9 (projective diameter).** For $A>0$,
$$
\Delta(A)=\max_{i,j,k,l}\ \log\frac{A_{ik}A_{jl}}{A_{il}A_{jk}}\ \in[0,\infty),
\qquad
\kappa(A)=\tanh\frac{\Delta(A)}{4}\ \in[0,1).
$$

**Theorem 10 (Birkhoff contraction).** If $A>0$ then for all $x,y\in K$,
$$
d_H(Ax,Ay)\ \le\ \kappa(A)\,d_H(x,y).
$$

*Proof.* This is Birkhoff's theorem. The proof runs through the cross-ratio inequality $d_H(Ax,Ay)/d_H(x,y)\le(r-1)/(r+1)$ with $r$ the extremal ratio of $Ax$ to $Ay$, and the evaluation of the supremum of $(r-1)/(r+1)$ over the cone, which equals $\tanh(\Delta(A)/4)$; see Birkhoff (1957) and Seneta (1981, Ch. 3). $\square$

**Theorem 11 (the constant is a supremum; attainment is a separate question).** For $A>0$,
$$
\kappa(A)=\sup_{x,y\in K,\ x\ne y}\frac{d_H(Ax,Ay)}{d_H(x,y)} .
$$
The supremum need not be attained. On the closed cone the maximising configuration may have $\min_\omega x_\omega/y_\omega=0$ or $\max_\omega x_\omega/y_\omega=\infty$ — a pair of boundary rays, not interior points — and it is those configurations that saturate the cross-ratio identity in the polyhedral extreme cases. In the generic interior case the supremum *is* attained: for $A=\begin{pmatrix}1&2\\3&4\end{pmatrix}$, $\Delta(A)=\log\tfrac32$ and $\kappa(A)=\tanh(\tfrac14\log\tfrac32)\approx0.10102$, and the quotient equals $\kappa(A)$ exactly at the interior ratio $t=\sqrt{3/8}$ of the pair $x=(1,t)$, $y=(1,s)$ as $s\to t$. Asserting sharpness therefore requires exhibiting the attaining pair or an explicit limiting sequence, never the value of $\kappa$ alone.

*Proof.* With $x=(1,t)$ and $y=(1,s)$ the quotient is $\lvert\log R(t)-\log R(s)\rvert/\lvert\log t-\log s\rvert$ where $R(t)=(A_{11}+A_{12}t)/(A_{21}+A_{22}t)$; the substitution $t=e^u$ turns it into a difference quotient of $u\mapsto\log R(e^u)$, whose supremum over $s\to t$ is $\sup_t\lvert t(\log R)'\rvert$. For the displayed matrix, $\lvert t(\log R)'\rvert=2t/((1+2t)(3+4t))=2t/(3+10t+8t^2)$, maximised where $3-8t^2=0$, with value $0.10102$. The general identification with $\tanh(\Delta/4)$ is Birkhoff's computation, cited. $\square$

**Corollary 12 (sharpness language).** "$\kappa(A)$ is the exact Lipschitz constant of $A$ on $(\Delta^\circ,d_H)$" means $\sup=\kappa(A)$ and is true for every $A>0$; "the bound is attained" is a strictly stronger statement to be proved pair by pair. Neither statement is a claim about rates of convergence of a filter without the additional hypotheses of Theorem 14.

**Theorem 13 (hypotheses cannot be dropped, and zeros are not the criterion).**

1. *A zero row and a zero column do different things.* A zero row $i$ puts every image on the boundary, $(Ax)_i=0$, so $d_H(Ax,Ay)=+\infty$ for every pair and $A$ has no finite coefficient on $\Delta^\circ$. A zero column $j$ instead *discards* $x_j$: $A$ is constant on the rays that differ only in coordinate $j$, so $d_H(Ax,Ay)=0$ for such pairs while $d_H(x,y)>0$, and the image need not be on the boundary — $A=\begin{pmatrix}1&0\\1&0\end{pmatrix}$ sends every $x$ with $x_1>0$ to the interior point $(\tfrac12,\tfrac12)$ and collapses all of $\Delta^\circ$ to a point. The matrix $\operatorname{diag}(1,0)$ has *both* a vanishing row and a vanishing column, so it is a doubly degenerate example and not a boundary case of the isometry theorem: it is not a bijection of $\Delta^\circ$ on rays at all, and "$A=\operatorname{diag}(1,0)$ preserves $d_H$ on the face it fixes" is meaningless as stated, because $d_H$ is not defined between two boundary points. The positive statement is Theorem 7: $D=\operatorname{diag}(L)$ with $L_\omega>0$ everywhere *is* an isometry, and the hypothesis $L>0$ on the support is not a technicality.
2. Zeros in *some* entries imply nothing. $A=\begin{pmatrix}1&1\\1&0\end{pmatrix}$ has a zero entry and no zero row or column, and $A^2=\begin{pmatrix}2&1\\1&1\end{pmatrix}>0$; hence $d_H(A^{2k}x,A^{2k}y)\le\kappa(A^2)^kd_H(x,y)$ with $\kappa(A^2)=\tanh(\log 2/4)\approx0.172<1$. The relevant criterion is not "no zeros" but "some power strictly positive", which is primitivity.
3. If $A$ is a permutation matrix then $\Delta(A)=\infty$, $\kappa=1$, and $d_H$ is preserved exactly — a deterministic relabelling never merges beliefs.
4. If $A\ge0$ is primitive (irreducible and aperiodic) then $A^k>0$ for some $k$ and Theorem 10 applied to $A^k$ gives $d_H(A^kx,A^ky)\le\kappa(A^k)d_H(x,y)$ for all $x,y\in K$, with $\kappa(A^k)<1$.
5. A nonnegative matrix that is neither positive nor primitive can be strictly contractive with coefficient one. Take $A=\begin{pmatrix}1&1\\0&1\end{pmatrix}$, which is reducible (upper triangular), hence neither irreducible nor primitive, and has $\Delta(A)=\infty$, $\kappa(A)=1$. For $x=(1,t)$, $y=(1,s)$ the quotient is $\lvert\psi(u)-\psi(v)\rvert/\lvert u-v\rvert$ in $t=e^u$, $s=e^v$, where $\psi(u)=\log(1+e^{-u})$ and $\lvert\psi'(u)\rvert=1/(1+e^u)<1$; hence every pair of distinct interior points is strictly contracted, while the quotient tends to $1$ as $t,s\downarrow0$ (numerically $0.4150$ at $(t,s)=(1,2)$, $0.9961$ at $(10^{-3},10^{-2})$, $0.999996$ at $(10^{-6},10^{-5})$). There is convergence without a rate. The earlier version of this item used $A=\begin{pmatrix}1&1\\1&0\end{pmatrix}$, which is *primitive* ($A^2=\begin{pmatrix}2&1\\1&1\end{pmatrix}>0$) and therefore has $\kappa(A^2)<1$: it is an example for item 2, not for this one.

*Proof.* (1) A vanishing row $i$ gives $(Ax)_i=0$ for every $x$, so every image lies in the boundary. A vanishing column $j$ gives $(Ax)_\omega$ independent of $x_j$, so distinct rays differing only in that coordinate are identified. (2) The computation displayed; $A^2>0$ entrywise. (3) A permutation permutes coordinates, hence the ratio vector. (4) Primitivity gives $A^k>0$; apply Theorem 10 to $A^k$. (5) With $x=(1,t)$, $y=(1,s)$: $Ax=(1+t,t)$ and $Ay=(1+s,s)$, so the ratio vector is $\bigl(\frac{1+t}{1+s},\frac ts\bigr)$ and the quotient is $\bigl\lvert\log\frac{1+t}{1+s}-\log\frac ts\bigr\rvert\big/\bigl\lvert\log\frac ts\bigr\rvert$. The substitution $t=e^u$, $s=e^v$ makes the numerator $\lvert\psi(u)-\psi(v)\rvert$ with $\psi(u)=\log(1+e^u)-u=\log(1+e^{-u})$, so the quotient is a difference quotient of $\psi$: strictly below $1$ for $u\ne v$, and tending to $\lvert\psi'\rvert\to1$ as $u,v\to-\infty$. $\square$

Item (5) is the precise form of a statement often made loosely. "Contraction" without a rate is not enough for filter stability: Theorem 14 and Corollary 15 below both use the *uniform* coefficient, and a merely strict contraction with coefficient one gives convergence with no bound on the value error.

## 4. Filtering: where contraction comes from

Consider a hidden Markov state $X_t$ on $\Omega$ with transition matrix $P$ and observation kernel $K(y\mid\omega)$, and the nonlinear filter $\mu_t(y^t)$. One step is prediction by $P$ followed by conditioning on the likelihood $L_t(\omega)=K(y_t\mid\omega)$.

**Theorem 14 (uniform filter stability).** If $P>0$ then for all priors $\mu,\nu\in\Delta^\circ$ and every observation history along which the likelihoods are positive on the union of the supports,
$$
d_H\bigl(\mu_t(\cdot\mid y^t),\nu_t(\cdot\mid y^t)\bigr)\ \le\ \kappa(P)^t\,d_H(\mu,\nu),
$$
so the filter forgets its initial condition at a geometric rate that does not depend on the observations.

*Proof.* The prediction multiplies both beliefs by $P^{\mathsf T}$ and contracts by Theorem 10; the update is an isometry of the face it lands on, by §2. Compose $t$ steps. $\square$

**Corollary 15 (fixed beliefs and invariant laws are different objects).** Under the hypotheses of Theorem 14:

1. for each fixed observation $y$, the one-step map $T_y:\mu\mapsto B_y(P^{\mathsf T}\mu)$ is a strict $d_H$-contraction of $\Delta^\circ$, hence has exactly one fixed point $\mu^\star(y)$, and along the constant history $y,y,\dots$ the iterates satisfy $d_H(\mu_t,\mu^\star(y))\le\kappa(P)^td_H(\mu_0,\mu^\star(y))$;
2. if $y$ is random, the belief path is a Markov chain on $\Delta^\circ$. It has at least one invariant *distribution* by Krylov–Bogolyubov, since $\Delta^\circ$ is relatively compact and the transition is weakly continuous; uniqueness of that distribution does not follow from 1 and must be proved separately (a Doeblin condition, or a contraction of the kernel in a metric on measures). A fixed point of a deterministic map is not an invariant distribution, and an invariant distribution is not a fixed point;
3. for any finite action set with payoff vectors $u_a$,
$$
\bigl\lvert W(\mu_t)-W(\nu_t)\bigr\rvert\ \le\ \Bigl(\max_a\lVert u_a\rVert_\infty\Bigr)\bigl(e^{\kappa(P)^td_H(\mu,\nu)}-1\bigr),
\qquad W(\mu)=\max_a\langle u_a,\mu\rangle.
$$

*Proof.* (1) Banach's theorem on the complete metric space $(\Delta^\circ,d_H)$; strictness is $\kappa(P)<1$. (2) Prokhorov plus continuity of the transition gives existence; the two notions coincide only when the kernel is deterministic. (3) $\lvert W(\mu)-W(\nu)\rvert\le\max_a\lvert\langle u_a,\mu-\nu\rangle\rvert\le\max_a\lVert u_a\rVert_\infty\lVert\mu-\nu\rVert_1\le\max_a\lVert u_a\rVert_\infty(e^{d_H}-1)$ by Proposition 5. $\square$

**Obstruction 16 (no contraction in the Figgie deck filter without a mixing mechanism).** In the canonical model the deck does not change during a hand, so the transition is the identity, $P=I$, and $\Delta(P)=0$, $\kappa=1$. Corollary 8 then applies: two seats with different deck priors who see the *same* quote stream keep a constant $d_H$ distance forever. Forgetting requires either a genuinely mixing mechanism — a reshuffle, a reset with a re-deal — or a shared prior. Contraction cannot be obtained from evidence about a static state, and any claim that "the market converges to the true deck" must name the mixing step that produces it.

The [reset kernel](../../Figgie.md#parameters-and-admissibility) supplies exactly such a step: a reset replaces the book and re-randomises the residual allocation, and in the reduced form of [Belief dynamics](BeliefDynamics.md) it acts as a positive operator on the deck belief. Where the reset leaves the deck composition unchanged — the canonical full-book reset — the deck marginal is again static, and only the allocation belief mixes. Distinguishing these two coordinates of the state is the practical content of the metric theory: the composition filter does not forget, the allocation filter does, and the value function inherits the slower of the two rates.

## 5. Projective preservation is not convergence in total variation

A $d_H$-isometry preserves distance but need not converge to anything, and a $d_H$-contraction controls total variation only exponentially. Both directions of the comparison fail, and the failures matter for every "the filter converges" claim in the repository.

1. **Isometry without convergence.** Two priors at constant $d_H$ distance $r>0$ have $\operatorname{TV}\le\tfrac12(e^r-1)$, a bound that does not decrease. Preservation of $d_H$ says the pair does not merge; it says nothing about either belief's own limit.
2. **Convergence without $d_H$ convergence.** A sequence can converge in TV while its $d_H$ distance to the limit is unbounded: $\mu_k=(1-\epsilon_k,\epsilon_k)$ with $\epsilon_k\downarrow0$ has $\operatorname{TV}(\mu_k,\mu_\infty)=\epsilon_k\to0$ and $d_H(\mu_k,\mu_\infty)=\lvert\log((1-\epsilon_k)/\epsilon_k)\rvert\to\infty$. Convergence in TV to a boundary point is not convergence in Hilbert geometry, because the boundary lies at infinite distance.
3. **Contraction of $d_H$ does imply convergence in TV**, through Proposition 5, at the exponential rate — and that is the only implication available.

## 6. What the metric does and does not give

| question | Hilbert geometry answer |
|---|---|
| is a Bayesian update a contraction? | no — an isometry of the face it lands on (Theorem 7) |
| when does a filter forget the prior? | when the prediction operator is positive and mixing, at rate $\tanh(\Delta/4)^t$ (Theorem 14) |
| how does belief error propagate to value? | exponentially in $d_H$, linearly in TV only locally (Proposition 5, Corollary 15) |
| are decision chambers geodesically convex? | the *chord* between two points of a chamber is a geodesic inside it, so the distance is realised internally; not every geodesic stays inside ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) §2) |
| does it give a Riemannian structure for estimation? | no — the indicatrix is a polytope (Theorem 3); see [FisherRao](FisherRao.md) |
| is there a normed-space isometry? | yes, in every dimension, onto $(H,\lVert\cdot\rVert_{\mathrm{var}})$ (Theorem 3) |

The single most common error is to read Theorem 10 as a statement about *any* stochastic matrix. It is a statement about positive matrices, or about matrices some power of which is positive; the intermediate cases are settled by Theorem 13. Since a likelihood vector in Figgie can be exactly zero on some worlds — a quote that is impossible under a given deck — the posterior lands on the boundary of the simplex, and the contraction argument must be applied to the interior of each face separately, or after smoothing.

[Birkhoff, Extensions of Jentzsch's theorem](https://doi.org/10.1090/S0002-9947-1957-0087065-2) · [Bushell, Hilbert's metric and positive contraction mappings](https://doi.org/10.1007/BF00280741) · [Seneta, Non-negative Matrices and Markov Chains](https://doi.org/10.1007/0-387-32792-4) · [Lemmens and Nussbaum, Nonlinear Perron–Frobenius Theory](https://doi.org/10.1017/CBO9781139026079).
