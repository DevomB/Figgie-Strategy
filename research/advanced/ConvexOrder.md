# Convex order of posterior payoff forecasts

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Let $V\ge0$ be a terminal value and let $M=\mathbb E[V\mid\mathcal G]$ be a posterior forecast. For a price $p$ the trader's call value is $\mathbb E[(M-p)_+]$ and the uninformed value is $(\mathbb E V-p)_+$. [Hilbert spaces](HilbertSpaces.md) showed that the *integral* of the gap over $p$ is $\tfrac12\operatorname{Var}(M)$. This note characterizes the gap *at every price at once*, which is the statement that one forecast dominates another for every payoff shape, and identifies exactly where that characterization stops.

For forecasts $M_1,M_2$ with equal mean write $M_1\preceq_{cx}M_2$ when
$$
\mathbb E[(M_1-p)_+]\le\mathbb E[(M_2-p)_+]\quad\text{for all }p\in\mathbb R .
$$

## The expansion

A convex piecewise-linear payoff with breakpoints $b_k$ and slope jumps $c_k\ge0$ is
$$
f(x)=a+sx+\sum_{k=1}^{K}c_k(x-b_k)_+ .
$$
Every convex piecewise-linear function has this form, and every convex function is a pointwise limit of such functions.

**Lemma 1 (convexity of the positive part).** For $t\in[0,1]$, $(tx+(1-t)y)_+\le t x_+ +(1-t)y_+$.

*Proof.* If $tx+(1-t)y\le0$ the left side is $0$. Otherwise it equals $tx+(1-t)y\le tx_++(1-t)y_+$. $\square$

**Theorem 2 (call dominance implies payoff dominance).** If $\mathbb E M_1=\mathbb E M_2$ and $\mathbb E[(M_1-p)_+]\le\mathbb E[(M_2-p)_+]$ for every $p$, then $\mathbb E f(M_1)\le\mathbb E f(M_2)$ for every convex piecewise-linear $f$.

*Proof.* Lemma 1 makes each $(x-b_k)_+$ convex, so each term of the expansion is dominated termwise after multiplying by $c_k\ge0$; the affine part is dominated by the equality of means. Summing gives the claim. $\square$

**Theorem 3 (necessity of each hypothesis).** Both hypotheses are indispensable.

(i) Call payoffs are themselves convex piecewise-linear, $x\mapsto(x-b)_+ = f$ with $a=s=0$, $K=1$, $c_1=1$. Hence call dominance is not an extra assumption but the extreme-ray case, and the two properties are equivalent on this class.

(ii) Equal means cannot be dropped: the affine payoff $f(x)=-x$ is convex, and $M_1\preceq_{cx}M_2$ with $\mathbb E M_1<\mathbb E M_2$ reverses the inequality. In the Lean expansion this is $f$ with $s=-1$ and $c_k=0$.

*Proof.* Immediate. $\square$

## Sufficiency, and what a converse can say

**Theorem 4 (Strassen).** $M_1\preceq_{cx}M_2$ with equal means iff there is a coupling $(\tilde M_1,\tilde M_2)$ of the two laws with $\mathbb E[\tilde M_2\mid\tilde M_1]=\tilde M_1$.

*Proof.* This is Strassen's martingale-coupling theorem. The implication from the coupling to the order is conditional Jensen on $(x-p)_+$; the construction of the coupling from the order is the substantial direction and is cited. $\square$

The coupling is the mathematical content of "the finer forecast is the coarser one plus mean-zero noise".

**Theorem 5 (nested information dominates).** If $\mathcal G_1\subseteq\mathcal G_2$ then $M_1\preceq_{cx}M_2$ for $M_k=\mathbb E[V\mid\mathcal G_k]$, for every $V\ge0$.

*Proof.* Theorem 3 of [Hilbert spaces](HilbertSpaces.md) gives $\mathbb E[M_2\mid\mathcal G_1]=M_1$; conditional Jensen on $(x-p)_+$ gives the call inequality. $\square$

**Theorem 6 (no converse from a single payoff).** Dominance for one $V$ does not force $\mathcal G_1\subseteq\mathcal G_2$.

*Proof.* Let $\Omega=\{1,2,3,4\}$ be uniform, $\mathcal G_1=\{\{1,2\},\{3,4\}\}$, $\mathcal G_2=\{\{1,3\},\{2,4\}\}$, and $V=\mathbf 1_{\{1\}}$. Then $M_1=\tfrac12$ is constant and $M_2=\mathbf 1_{\{1\}}$ is Bernoulli$(\tfrac12)$; a degenerate variable is convex-order dominated by every variable of the same mean, so $M_1\preceq_{cx}M_2$, while neither field refines the other. $\square$

The reason is that convex order compares *one* scalar functional at a time. Refinement is a statement about every decision problem at once.

**Theorem 7 (Blackwell).** The following are equivalent: (i) $\mathcal G_1\subseteq\mathcal G_2$; (ii) for every finite action set $A$ and bounded payoff $u$, $\mathbb E[\max_a\mathbb E[u(a)\mid\mathcal G_1]]\le\mathbb E[\max_a\mathbb E[u(a)\mid\mathcal G_2]]$.

*Proof.* (i)$\Rightarrow$(ii) is conditional Jensen on $\max_a$ plus the tower property. The converse is Blackwell's comparison theorem: dominance for every decision problem forces $\mathcal G_1$ to be a garbling of $\mathcal G_2$, which for sub-$\sigma$-fields on a common space is precisely inclusion. $\square$

Theorem 7 is the exact necessary and sufficient condition for information dominance, and Theorem 6 shows that no weaker condition — in particular no condition stated on a single payoff's convex-order class — can replace it. For a *single* $V$, Theorem 4 supplies the martingale coupling as the exact certificate.

**Theorem 8 (equality).** If the two forecasts agree at every $p$ and have equal means then they have the same law.

*Proof.* $\big(\mathbb E[(M-p)_+]-\mathbb E[(M-p-\epsilon)_+]\big)/\epsilon\to\mathbb P(M>p)$ as $\epsilon\downarrow0$, so the right-tail function, hence the law, is determined. $\square$

## Where convex order stops: digital payoffs

Figgie's bonus is a *step* function of the holdings, not a call. The allocation $\alpha_i(D,K)=F_i(x)$ of the [settlement rule](../../Figgie.md#settlement-and-objective) jumps when the player enters or leaves the winning set $M(x)$.

**Counterexample 9.** Let $M_1=0$ or $2$ with probability $\tfrac12$, and $M_2=1$ degenerate. Then $M_2\preceq_{cx}M_1$. For $f=\mathbf 1_{\{x\ge2\}}$, $\mathbb E f(M_1)=\tfrac12>\mathbb E f(M_2)=0$; for $g=\mathbf 1_{\{x\le1\}}$, $\mathbb E g(M_1)=\tfrac12<1=\mathbb E g(M_2)$. Both $f$ and $g$ are non-convex, and neither order is inherited.

So a mean-preserving spread can raise or lower the value of a digital payoff. This is the formal reason the settlement bonus is not a call and why [pivotal purchase gains](../../Strategy.md) and named-seller payout cliffs must be derived separately: the bonus component of $U_i$ is a difference of indicators, and convex-order arguments apply only to the linear redemption component $\sum_s r_s K_{is}$.

## Comparative statics

Write $V(\mathcal G)=\mathbb E f(\mathbb E[V\mid\mathcal G])$ for the value of a convex payoff under information $\mathcal G$. Theorems 5 and 2 give:

1. **Monotone in refinement.** $\mathcal G_1\subseteq\mathcal G_2\Rightarrow V(\mathcal G_1)\le V(\mathcal G_2)$. The value of a convex payoff is nondecreasing in information, for every convex piecewise-linear $f$, with no restriction on the deck law, seat count or capacities.
2. **Linear payoffs are information-neutral.** For $f$ affine, $V(\mathcal G)=\mathbb E f(V)$ independent of $\mathcal G$: only curvature earns information rent.
3. **Linearity in the payoff.** If $f=\lambda f_1+(1-\lambda)f_2$ with both convex, $V$ is the corresponding convex combination, so the rent of a mixed position is the mix of rents.
4. **Spread sensitivity.** By Theorem 4, $V(\mathcal G_2)-V(\mathcal G_1)=\mathbb E\big[f(M_2)-f(\mathbb E[M_2\mid\mathcal G_1])\big]$, nonnegative exactly by conditional Jensen and vanishing iff $f$ is affine on the support of $M_2$ given $\mathcal G_1$.

The last item is the precise sense in which *only the curvature of the payoff over the posterior-support range* is priced. A trader holding goal cards whose value is locally linear in the deck composition earns no information rent on that component, however much information is available; a trader holding a lottery over the bonus does.

## Scope of the formalization

`proofs/Figgie/ConvexOrder.lean` proves Theorem 2 (`stop_loss_dominance`) and the reduction of Theorem 3(i) (`call_payoff_is_convexPL`) for finite weighted lists, with `convexPL_convex` and `convexPL_expectation` as the intermediate lemmas and `positivePart_convex` as Lemma 1. The statements are universally quantified over the weights, the breakpoints and the slope jumps; no numerical instance is used. Strassen's theorem (Theorem 4), Blackwell's theorem (Theorem 7) and the density argument extending Theorem 2 from piecewise-linear to all convex $f$ are proved in the text or cited: the first two need coupling and decision-theoretic machinery, the third a limiting argument, none of which the standard-library-only Lean project can express.

[Strassen, The existence of probability measures with given marginals](https://doi.org/10.1214/aoms/1177700153) · [Blackwell, Equivalent comparisons of experiments](https://doi.org/10.1214/aoms/1177729032).
