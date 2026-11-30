# Hilbert-space information: projection identities and the price integral

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Write $\mathcal H=L^2(\Omega,\mathcal F,\mathbb P)$ and, for a sub-$\sigma$-field $\mathcal G\subseteq\mathcal F$, let $P_{\mathcal G}$ be orthogonal projection onto $L^2(\Omega,\mathcal G,\mathbb P)$; then $P_{\mathcal G}X=\mathbb E[X\mid\mathcal G]$. In the [parameterized model](../../Figgie.md#settlement-and-objective), $V=U_i(D,K_T)$ is a nonnegative square-integrable terminal value. The version at revision `18997d4` had the projection theorems right and the discrete price integral wrong in two ways — the grid identity was applied without subtracting the uninformed value, and the resulting bias was given the wrong sign — and it asserted that the projection norm is a *valuation* on the lattice of sub-$\sigma$-fields, which is false. Each is corrected below.

## 1. Projection identities and their exact hypotheses

**Theorem 1 (orthogonality).** Let $X\in L^1$ and let $Y$ be bounded and $\mathcal G$-measurable. Then $\mathbb E[(X-P_{\mathcal G}X)Y]=0$.

*Proof.* $Y$ bounded makes $XY$ integrable, so $\mathbb E[XY\mid\mathcal G]=Y\mathbb E[X\mid\mathcal G]$ and $\mathbb E[P_{\mathcal G}XY]=\mathbb E[Y\mathbb E[X\mid\mathcal G]]=\mathbb E[XY]$ by the tower property. $\square$

The hypotheses are exactly $X\in L^1$ and $Y\in L^\infty\cap L^2(\mathcal G)$; $X\in L^2$ is sufficient but not necessary for orthogonality, and is necessary for the norm identity below.

**Theorem 2 (Pythagoras, and its equality case).** For $X\in L^2$,
$$
\lVert X\rVert_2^2=\lVert P_{\mathcal G}X\rVert_2^2+\lVert X-P_{\mathcal G}X\rVert_2^2,
\qquad
\operatorname{Var}(X)=\operatorname{Var}(\mathbb E[X\mid\mathcal G])+\mathbb E[\operatorname{Var}(X\mid\mathcal G)] .
$$
Moreover $\lVert P_{\mathcal G}X\rVert_2=\lVert X\rVert_2$ iff $X\in L^2(\Omega,\mathcal G,\mathbb P)$.

*Proof.* Expand the square; the cross term vanishes by Theorem 1 with $Y=P_{\mathcal G}X\in L^2(\mathcal G)$. Equality in the norm identity forces $\lVert X-P_{\mathcal G}X\rVert_2=0$. $\square$

**Theorem 3 (nested projections).** If $\mathcal G_1\subseteq\mathcal G_2$ then $P_{\mathcal G_1}P_{\mathcal G_2}=P_{\mathcal G_2}P_{\mathcal G_1}=P_{\mathcal G_1}$.

*Proof.* The tower property, plus self-adjointness of projections for the reversed order. $\square$

**Theorem 4 (what fails without nesting).** On non-nested fields the product is not a projection, and conditional variance is not ordered.

*Witness.* Let $\Omega=\{1,2,3,4\}$ uniform, $\mathcal G_1=\{\{1,2\},\{3,4\}\}$, $\mathcal G_2=\{\{1,3\},\{2,4\}\}$, $V=\mathbf 1_{\{1\}}$. Then $M_1=\tfrac12$ identically, $M_2=\tfrac12$ on $\{1,3\}$ and $0$ on $\{2,4\}$, and $\operatorname{Var}(M_1)=0<\operatorname{Var}(M_2)=\tfrac1{16}<\operatorname{Var}(V)=\tfrac3{16}$. The fields are incomparable, and both compositions average over the product partition, which is trivial here: $P_{\mathcal G_1}P_{\mathcal G_2}X=P_{\mathcal G_2}P_{\mathcal G_1}X=\mathbb E X$ for every $X$, so iterating destroys information rather than accumulating it.

## 2. The option value of information at a price

Fix $p\ge0$. The informed value is $\mathbb E[(\mathbb E[V\mid\mathcal G]-p)_+]$ and the uninformed value is $(\mathbb E V-p)_+$, so the **incremental** value is
$$
J_{\mathcal G}(p)=\mathbb E\bigl[(\mathbb E[V\mid\mathcal G]-p)_+\bigr]-(\mathbb E V-p)_+ .
$$

**Theorem 5 (monotone in nesting).** If $\mathcal G_1\subseteq\mathcal G_2$ then $J_{\mathcal G_1}(p)\le J_{\mathcal G_2}(p)$ for every $p\ge0$.

*Proof.* $M_k=\mathbb E[V\mid\mathcal G_k]$ satisfies $\mathbb E[M_2\mid\mathcal G_1]=M_1$ by Theorem 3; conditional Jensen on the convex map $x\mapsto(x-p)_+$ gives $\mathbb E[(M_2-p)_+\mid\mathcal G_1]\ge(M_1-p)_+$; take expectations and subtract the common uninformed term. $\square$

Nesting is not removable: with the witness of Theorem 4 and $p=0.3$, $J_{\mathcal G_1}=0$ while $J_{\mathcal G_2}=\tfrac12(0.5-0.3)=\tfrac1{10}$, and no lattice order decides the comparison between incomparable fields.

**Theorem 6 (price integral, exact).** For $V\ge0$,
$$
\int_0^\infty J_{\mathcal G}(p)\,dp=\tfrac12\operatorname{Var}\bigl(\mathbb E[V\mid\mathcal G]\bigr)\le\tfrac12\operatorname{Var}(V),
$$
with equality in the inequality iff $V$ is $\mathcal G$-measurable.

*Proof.* For $x\ge0$, $\int_0^\infty(x-p)_+\,dp=x^2/2$; $M\ge0$ and $\mathbb E M=\mathbb E V$, so Tonelli gives $\int_0^\infty\mathbb E[(M-p)_+]\,dp=\tfrac12\mathbb E[M^2]$ and $\int_0^\infty(\mathbb E V-p)_+\,dp=\tfrac12(\mathbb E V)^2$. Subtract, and apply Theorem 2. $\square$

The subtraction of the uninformed value is not cosmetic. Without it the integral equals $\tfrac12\mathbb E[M^2]$, which is not an information quantity and is not monotone in refinement once the payoff fixes $\mathbb E M$. The previous chapter subtracted it in Theorem 5 but then dropped the correction in the discrete version, which is the error corrected next.

## 3. Integer ticks

**Theorem 7 (exact per-realisation grid identity).** For $x\ge0$, $x=(n+r)\delta$ with $r\in[0,1)$,
$$
\sum_{k\ge0}\delta\,(x-k\delta)_+=\frac{x^2}{2}+\frac{\delta x}{2}+\frac{\delta^2}{2}\bigl(r-r^2\bigr).
$$

*Proof.* The sum is $\delta^2\sum_{k=0}^n(n-k+r)=\delta^2\bigl[(n+1)(n+2r)/2\bigr]$; expand with $x=(n+r)\delta$. $\square$

Since $r-r^2\in[0,\tfrac14]$, the per-realisation correction lies in $[0,\delta^2/8]$, and the *non-incremental* option value on a grid is biased upward: coarse ticks make the option look more valuable. That is a statement about $\mathbb E[(V-p)_+]$ alone, and it does not transfer to $J$.

**Theorem 8 (grid information identity, corrected).** With $r_M=\{M/\delta\}$ and $r_{\mathbb E V}=\{\mathbb E V/\delta\}$,
$$
\sum_{k\ge0}\delta\,J_{\mathcal G}(k\delta)
=\tfrac12\operatorname{Var}(M)+\frac{\delta^2}{2}\Bigl(\mathbb E\bigl[r_M-r_M^2\bigr]-\bigl(r_{\mathbb E V}-r_{\mathbb E V}^2\bigr)\Bigr).
$$

*Proof.* Apply Theorem 7 to $M$ and to the constant $\mathbb E V$, take expectations and subtract. The $O(\delta)$ terms are $\tfrac\delta2\mathbb E M$ and $\tfrac\delta2\mathbb E V$, which cancel exactly because $\mathbb E M=\mathbb E V$. $\square$

**Corollary 9 (uniform second-order bound, sharp).**
$$
\Bigl\lvert\sum_{k\ge0}\delta\,J_{\mathcal G}(k\delta)-\tfrac12\operatorname{Var}(M)\Bigr\rvert\le\frac{\delta^2}{8},
$$
and the bound is attained.

*Proof.* Both $r-r^2$ quantities lie in $[0,\tfrac14]$, so the bracket lies in $[-\tfrac14,\tfrac14]$ and the correction lies in $[-\delta^2/8,\delta^2/8]$. Attainment: $M\in\{\tfrac12,\tfrac32\}$ equally likely with $\delta=1$ — then $r_M=\tfrac12$ identically, so the first term is $\tfrac14$, while $\mathbb E M=1$ has $r=0$; the correction is $\tfrac12\cdot\tfrac14=\tfrac18=\delta^2/8$. $\square$

So the discrete information value is **not** biased in a fixed direction: the $O(\delta)$ bias of the option value cancels exactly between the informed and uninformed terms, and the residual is an $O(\delta^2)$ term of indeterminate sign bounded by $\delta^2/8$. The previous version applied Theorem 7 to the informed term alone and concluded "an $O(\delta)$ bias that is always positive"; that is the wrong identity for $J$, and adding back the uninformed grid value reproduces Theorem 8.

*Two explicit witnesses.* (i) $M\in\{0,7\}$ equally likely, $\delta=2$: $\tfrac12\operatorname{Var}(M)=\tfrac{49}{8}=6.125$ and the grid sum is $6$, a deficit of $\tfrac18$. (ii) $M\in\{1,4\}$ equally likely, $\delta=3$: $\tfrac12\operatorname{Var}(M)=\tfrac98$ and the grid sum is $\tfrac32$, an excess of $\tfrac38$. Both signs occur, and both lie inside $\delta^2/8$.

## 4. Monotonicity is not modularity

The map $\mathcal G\mapsto\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$ is monotone on the lattice of sub-$\sigma$-fields by Theorem 5. That is sometimes glossed as "the projection norm is a valuation on the lattice". **It is not a valuation.**

*Witness.* With the field lattice of Theorem 4 and $V=\mathbf 1_{\{1\}}$: the join $\mathcal G_1\vee\mathcal G_2$ separates all singletons, so it is the full power set and $v(\mathcal G_1\vee\mathcal G_2)=\tfrac12\operatorname{Var}(V)=\tfrac3{32}$; the meet is trivial, so $v(\mathcal G_1\wedge\mathcal G_2)=0$; while $v(\mathcal G_1)=0$ and $v(\mathcal G_2)=\tfrac1{32}$. Then
$$
v(\mathcal G_1\vee\mathcal G_2)+v(\mathcal G_1\wedge\mathcal G_2)=\tfrac3{32}\ \ne\ \tfrac1{32}=v(\mathcal G_1)+v(\mathcal G_2).
$$
The functional is monotone but neither modular nor submodular; the interaction is exactly the [Möbius](MobiusInformation.md) coefficient $\hat v$. Monotonicity under nesting is Pythagoras; modularity would require increments to be additive in the fields, which they are not.

## 5. What the integral does not determine

$\int J_{\mathcal G}$ is a functional of $\operatorname{Var}(M)$ alone, so it cannot be a sufficient statistic for pricing. Two information structures can share the integral and disagree at a price.

**Counterexample 10.** Let $M_1\in\{0,4\}$ with probability $\tfrac12$ each and $M_2\in\{0,3,6\}$ with probabilities $\tfrac49,\tfrac49,\tfrac19$. Both have mean $2$ and variance $4$, so both have integrated value $2$. At $p=3.5$: $J_1=\tfrac12\cdot\tfrac12=\tfrac14$ and $J_2=\tfrac19\cdot\tfrac52=\tfrac{5}{18}$, a gap of $\tfrac1{36}$.

**Consequence.** The quantity that prices a trade is $J_{\mathcal G}(p)$ at the quoted $p$; the ordering of $J_{\mathcal G}(p)$ across fields is not the ordering of $\operatorname{Var}(M)$ once $p$ is fixed.

## 6. Limits of the method

Theorem 1 needs an inner product, so the construction covers risk-neutral expected value. With a concave $u$ the informed value is $\mathbb E[\max_a\mathbb E[u(Y_a)\mid\mathcal G]]$, which is not the projection of a single random variable: Theorem 5 survives (conditional Jensen on a maximum of convex functions) while Theorems 6–8 and Corollary 9 do not, because the price integral is replaced by an integral over the risk-aversion parameter. Theorem 5 also fails without nesting, as the witness of §2 shows.

[Blackwell, Comparison of experiments](https://doi.org/10.1214/aoms/1177729032) · [Strassen, The existence of probability measures with given marginals](https://doi.org/10.1214/aoms/1177700153).
