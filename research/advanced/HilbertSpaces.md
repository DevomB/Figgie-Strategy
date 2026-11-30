# Hilbert-space information: projection identities and the price integral

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Write $\mathcal H=L^2(\Omega,\mathcal F,\mathbb P)$ and, for a sub-$\sigma$-field $\mathcal G\subseteq\mathcal F$, let $P_{\mathcal G}$ be orthogonal projection onto the closed subspace $L^2(\Omega,\mathcal G,\mathbb P)$. Conditioning is projection: $P_{\mathcal G}X=\mathbb E[X\mid\mathcal G]$. Nothing below uses the official deck, seat count or settlement constants; $V$ is any nonnegative square-integrable terminal value, which in the [parameterized model](../../Figgie.md#settlement-and-objective) is $V=U_i(D,K_T)$ for a fixed player and $V\ge0$ by $B(D)\ge0$.

## Projection identities

**Theorem 1 (orthogonality).** For $X\in L^1$ and bounded $\mathcal G$-measurable $Y$, $\mathbb E[(X-P_{\mathcal G}X)Y]=0$.

*Proof.* $Y$ bounded makes $XY$ integrable, so $\mathbb E[XY\mid\mathcal G]=Y\mathbb E[X\mid\mathcal G]$ and $\mathbb E[P_{\mathcal G}XY]=\mathbb E[Y\mathbb E[X\mid\mathcal G]]=\mathbb E[XY]$ by the tower property. $\square$

The weakest hypothesis is $X\in L^1$, $Y\in L^\infty\cap L^2(\mathcal G)$; for the $L^2$ identity below both must be square-integrable.

**Theorem 2 (Pythagoras).** For $X\in L^2$,
$$
\lVert X\rVert^2=\lVert P_{\mathcal G}X\rVert^2+\lVert X-P_{\mathcal G}X\rVert^2,
\qquad\text{i.e.}\qquad
\operatorname{Var}(X)=\operatorname{Var}(\mathbb E[X\mid\mathcal G])+\mathbb E[\operatorname{Var}(X\mid\mathcal G)].
$$
*Proof.* Expand $\lVert X\rVert^2=\lVert P_{\mathcal G}X\rVert^2+2\langle P_{\mathcal G}X,X-P_{\mathcal G}X\rangle+\lVert X-P_{\mathcal G}X\rVert^2$; the cross term vanishes by Theorem 1 with $Y=P_{\mathcal G}X$. The variance form subtracts the common mean. $\square$

**Theorem 3 (nested projections).** If $\mathcal G_1\subseteq\mathcal G_2$ then $P_{\mathcal G_1}P_{\mathcal G_2}=P_{\mathcal G_2}P_{\mathcal G_1}=P_{\mathcal G_1}$.

*Proof.* Both are the tower property $\mathbb E[\mathbb E[X\mid\mathcal G_2]\mid\mathcal G_1]=\mathbb E[X\mid\mathcal G_1]$, using $P_{\mathcal G_1}$ self-adjointness for the second order. $\square$

The nesting order is essential. On non-nested fields the product is not idempotent and $\lVert P_{\mathcal G_1}P_{\mathcal G_2}X\rVert$ can exceed $\lVert P_{\mathcal G_1}X\rVert$: with $X$ uniform on $\{1,2,3,4\}$ and the partitions $\{\{1,2\},\{3,4\}\}$, $\{\{1,3\},\{2,4\}\}$, iterating them drives the conditional mean toward the unconditional one, not away.

## The option value of information at a price

Fix a price $p\ge0$ and let a trader hold the right to buy one unit of $V$ at $p$ after observing $\mathcal G$. The informed value is $\mathbb E[(\mathbb E[V\mid\mathcal G]-p)_+]$; the uninformed value is $(\mathbb E V-p)_+$. Define
$$
J_{\mathcal G}(p)=\mathbb E\big[(\mathbb E[V\mid\mathcal G]-p)_+\big]-(\mathbb E V-p)_+.
$$

**Theorem 4 (monotonicity in information).** If $\mathcal G_1\subseteq\mathcal G_2$ then $J_{\mathcal G_1}(p)\le J_{\mathcal G_2}(p)$ for every $p\ge0$.

*Proof.* Put $M_k=\mathbb E[V\mid\mathcal G_k]$. By Theorem 3, $\mathbb E[M_2\mid\mathcal G_1]=M_1$. Conditional Jensen applied to the convex map $x\mapsto(x-p)_+$ gives $\mathbb E[(M_2-p)_+\mid\mathcal G_1]\ge(M_1-p)_+$; take expectations and subtract the common uninformed term. $\square$

**Theorem 5 (price integral).** For $V\ge0$,
$$
\int_0^\infty J_{\mathcal G}(p)\,dp=\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G]).
$$

*Proof.* For $x\ge0$, $\int_0^\infty(x-p)_+\,dp=x^2/2$; $M=\mathbb E[V\mid\mathcal G]\ge0$ and $\mathbb E M=\mathbb E V$, so Tonelli gives $\int_0^\infty\mathbb E[(M-p)_+]dp=\tfrac12\mathbb E[M^2]$ and $\int_0^\infty(\mathbb E V-p)_+dp=\tfrac12(\mathbb E V)^2$. $\square$

**Corollary 6 (sharp bound).** $\int_0^\infty J_{\mathcal G}(p)dp\le\tfrac12\operatorname{Var}(V)$, with equality iff $\mathcal G\supseteq\sigma(V)$.

*Proof.* Theorem 2 gives $\operatorname{Var}(M)=\operatorname{Var}(V)-\mathbb E[\operatorname{Var}(V\mid\mathcal G)]$, and the subtracted term vanishes iff $V$ is $\mathcal G$-measurable. $\square$

Theorem 5 identifies the integrated information value with a single Hilbert-space quantity. Theorem 4 then says the map $\mathcal G\mapsto\operatorname{Var}(\mathbb E[V\mid\mathcal G])$ is monotone on the lattice of sub-$\sigma$-fields — the projection norm is a valuation on that lattice, not merely an order statistic.

## Tick granularity

Prices in Figgie are integer dollars, so the integral is replaced by a sum over $p=k\delta$.

**Theorem 7 (exact grid correction).** For $x\ge0$, $r=\{x/\delta\}$,
$$
\sum_{k\ge0}\delta\,(x-k\delta)_+=\frac{x^2}{2}+\frac{\delta x}{2}+\frac{\delta^2}{2}(r-r^2).
$$

*Proof.* Write $x=(n+r)\delta$; the sum is $\delta^2\big[(n+1)(n+2r)/2\big]$, and the identity follows by expansion. $\square$

Hence on a grid the integrated value is $\tfrac12\operatorname{Var}(M)+\tfrac{\delta}{2}\mathbb E[M]+\tfrac{\delta^2}{2}\mathbb E[r-r^2]$, an $O(\delta)$ bias that is always positive: coarse ticks make information look more valuable than it is, because the option is exercised at every multiple of $\delta$ below $M$.

## What the integral does not determine

$\int J_{\mathcal G}$ is a functional of $\operatorname{Var}(M)$ alone, so it cannot be a sufficient statistic for pricing. Two information structures can share the integral and disagree at a price.

**Counterexample 8.** Let $M_1=0,4$ with probability $\tfrac12$ each, and $M_2\in\{0,3,6\}$ with probabilities $\tfrac49,\tfrac49,\tfrac19$. Both have mean $2$ and variance $4$, so both have integrated value $2$. At $p=3.5$, $J_1=\tfrac12\cdot\tfrac12=\tfrac14$ while $J_2=\tfrac19\cdot\tfrac52=\tfrac{5}{18}$. The gap $\tfrac{1}{36}$ is the whole point: an integrated statistic, however clean, is not a price.

**Strategic consequence.** The quantity that prices a trade is $J_{\mathcal G}(p)$ at the quoted $p$, not the total information content. Two seats with equal expected information rents can still have opposite reservation prices at the same ask, and the ordering of $J_{\mathcal G}(p)$ across $\mathcal G$ is not the ordering of $\operatorname{Var}(M)$ once prices are fixed. A seat that buys information should compare $\int J$ only when it can exercise at all prices, which integer ticks and discrete quantities do not permit.

## Limits of the projection method

Theorem 1 needs an inner product, so it applies to risk-neutral expected utility only. With a concave $u$ the informed value is $\mathbb E[\max_a\mathbb E[u(Y_a)\mid\mathcal G]]$, which is *not* a projection of a single random variable, and Theorem 4 survives (conditional Jensen on the maximum of convex functions) while Theorem 5 and Corollary 6 do not: the price integral is replaced by an integral over the risk-aversion parameter. Theorem 4 also fails without the nesting assumption — [the public-state counterexample](../../CommonInformation.md#when-the-belief-vector-is-insufficient) is the same phenomenon one level down, where equal posteriors do not imply equal quote laws.

[Blackwell, Comparison of Experiments](https://doi.org/10.1214/aoms/1177729032) · [Strassen, The existence of probability measures with given marginals](https://doi.org/10.1214/aoms/1177700153).
