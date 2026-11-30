# Belief dynamics: metric contraction, projective geometry and equilibrium consistency

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Let $\Omega$ be finite, $\lvert\Omega\rvert=m$, let $\mu\in\Delta=\Delta(\Omega)$ be a belief, and let $Y$ be the finite set of observable signals with channel $K(y\mid\omega)\ge0$. The posterior is
$$
(B_y\mu)(\omega)=\frac{\mu(\omega)K(y\mid\omega)}{\sum_{\omega'}\mu(\omega')K(y\mid\omega')}
=\frac{(D_y\mu)(\omega)}{\langle\mathbf 1,D_y\mu\rangle},
\qquad D_y=\operatorname{diag}\bigl(K(y\mid\cdot)\bigr),
$$
whenever the denominator is positive. Thus **the Bayesian update is the projectivisation of a positive diagonal operator**, not an affine map of the simplex. Everything in this chapter that was previously stated about contraction follows from that single structural fact, and the version of the chapter at revision `18997d4` got the metric statements wrong in three separate ways, corrected in §§2–4.

## 1. Binary beliefs: the exact algebra

**Theorem 1 (odds multiply; log-odds translates).** For $m=2$, write $o=\mu_1/\mu_0$ and $\ell_y=K(y\mid1)/K(y\mid0)\in(0,\infty)$. Then
$$
o'=o\,\ell_y
\qquad\text{and}\qquad
\operatorname{logit}\mu'=\operatorname{logit}\mu+\log\ell_y .
$$

*Proof.* $o'=\mu_1K(y\mid1)/\mu_0K(y\mid0)=o\ell_y$. $\square$

Two consequences are used constantly and are worth separating, because they are usually conflated:

* **Probabilistically** the belief is a martingale: $\mathbb E[\mu'\mid\mathcal F]=\mu$ (`bayes_martingale` in `proofs/Figgie/Belief.lean`). The *probability* has no drift.
* **Geometrically** the log-odds performs an exact translation by $\log\ell_y$, which is determined by the observation alone and does not depend on $\mu$. Hence the log-odds is not merely "a convenient coordinate": the update is an **isometry** of the metric
$$
d_{\log}(p,q)=\bigl|\operatorname{logit}p-\operatorname{logit}q\bigr| .
$$
A martingale with a translation-invariant coordinate is a random walk with i.i.d. increments exactly when the increments are i.i.d.; in Figgie they are not, because the observed book depends on the price.

## 2. The total-variation statement, corrected

The chapter claimed that the Bayesian update is non-expansive in total variation. **That is false.** The sharp statement is the following.

**Theorem 2 (exact TV Lipschitz constant of the binary update).** Fix a signal $y$ with likelihood ratio $\ell=\ell_y$, and let $f(p)=\ell p/(1+(\ell-1)p)$ on $[0,1]$. Then
$$
\lvert f(p)-f(q)\rvert\le L\lvert p-q\rvert
\qquad\text{with}\qquad
L=\max(\ell,1/\ell),
$$
and $L$ is the exact Lipschitz constant: $L=\sup_{p\ne q}\lvert f(p)-f(q)\rvert/\lvert p-q\rvert$.

*Proof.* $f$ is $C^1$ on $[0,1]$ with $f'(p)=\ell/(1+(\ell-1)p)^2>0$. If $\ell>1$ the denominator is minimized at $p=0$, so $f'\le\ell$; if $\ell<1$ it is minimized at $p=1$, where $f'(1)=1/\ell$. The mean value theorem gives the bound, and $f'(0)=\ell$, $f'(1)=1/\ell$ give sharpness. $\square$

**Corollary 3 (non-expansiveness holds only for null evidence).** The binary posterior map is $1$-Lipschitz on $[0,1]$ if and only if $\ell=1$; otherwise it strictly expands some pair of beliefs, by a factor arbitrarily close to $\max(\ell,1/\ell)$.

*Numerical witness.* $\ell=\tfrac12$, $p=0.9$, $q=0.99$: $f(p)=0.45/0.55=0.8\overline{18}$, $f(q)=0.495/0.505=0.98019\ldots$, so $\lvert f(p)-f(q)\rvert=0.1620\ldots$ while $\lvert p-q\rvert=0.09$, a ratio of $1.8$. The expansion is real and local: evidence *against* state $1$ pushes beliefs apart near $p=1$.

So the right statements are these two, and only these two.

**Theorem 4 (KL chain rule: the expected contraction).** For priors $\mu,\nu$ and any channel $K$,
$$
D(\mu\|\nu)=\mathbb E_{\mu}\bigl[D(B_Y\mu\,\|\,B_Y\nu)\bigr]+D(\pi_\mu\|\pi_\nu),
\qquad \pi_\mu(y)=\textstyle\sum_\omega\mu(\omega)K(y\mid\omega),
$$
hence $\mathbb E_\mu\bigl[D(B_Y\mu\|B_Y\nu)\bigr]\le D(\mu\|\nu)$ with equality iff the signal's predictive distributions agree.

*Proof.* Write $P_{\mu}(y,\omega)=\mu(\omega)K(y\mid\omega)$ and factor the joint KL by the chain rule for relative entropy. $\square$

This is the correct sense in which "Bayes does not add information": the *average* posterior divergence falls, by exactly the mutual information. It says nothing about a single realised posterior, which by Theorem 2 may be much farther in TV and, being a projective image, is at constant distance in the log-odds metric.

**Corollary 5 (the folk theorem, correctly stated).** "Bayesian updating is a contraction" is true in the Hilbert metric as an *isometry* (Theorem 6), true on average in KL (Theorem 4), and false pointwise in TV unless the evidence is null (Theorem 2). The Fisher–Rao metric is a third object and is *not* preserved by updating: it measures the local expansion $\tfrac12\delta^\top I(\mu)\delta$ along a belief path, and a Bayesian update moves the belief along an exponential-connection geodesic, which is not a Fisher–Rao geodesic unless the two coincide on a binary support ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 7 and the discussion that follows). For $\lvert\Omega\rvert=2$ the three metrics are related by strictly increasing reparametrisations of the same one-dimensional distance, so they order pairs identically while disagreeing on the numbers.

## 3. Multivariate beliefs and Hilbert's projective metric

For $m\ge2$ the log-odds is not available, and the replacement is the **Hilbert projective metric** on the interior of the positive cone,
$$
d_H(\mu,\nu)=\log\Bigl(\max_\omega\frac{\mu_\omega}{\nu_\omega}\cdot\max_\omega\frac{\nu_\omega}{\mu_\omega}\Bigr)
=\log\frac{\max_{\omega,\omega'}\mu_\omega\nu_{\omega'}}{\min_{\omega,\omega'}\mu_\omega\nu_{\omega'}} .
$$
For $m=2$ it equals $d_{\log}$, and for any $m$ it is a metric on the interior of $\Delta$ that is invariant under positive rescaling.

**Theorem 6 (the update is an isometry of $d_H$).** For every positive diagonal $D$ and strictly positive $\mu,\nu$,
$$
d_H(D\mu,D\nu)=d_H(\mu,\nu).
$$

*Proof.* Every ratio $\mu_\omega/\nu_\omega$ is unchanged by a diagonal map with positive entries, and $d_H$ is a function of those ratios alone. $\square$

This is why Birkhoff's *contraction* theorem does not apply to Theorem 1–2: the observation step is diagonal, and a diagonal operator has a zero entry, so its Birkhoff coefficient is $\kappa=1$. The correct use of Birkhoff is on the **mixing** step.

**Theorem 7 (Birkhoff contraction for a mixing transition kernel).** Let $T$ be a stochastic matrix on $\Omega$ with $T_{\omega\omega'}>0$ for all $\omega,\omega'$ and finite diameter
$$
\Delta(T)=\log\max_{\omega_1,\omega_2,\omega_3,\omega_4}\frac{T_{\omega_1\omega_2}T_{\omega_3\omega_4}}{T_{\omega_1\omega_4}T_{\omega_3\omega_2}}<\infty .
$$
d_H\bigl(\Pi_t\mu,\ \Pi_t\nu\bigr)\le\kappa(T)^t\,d_H(\mu,\nu),
\qquad
\kappa(T)=\tanh\frac{\Delta(T)}4<1,
\qquad
\Pi_t=\mathrm{proj}\circ D_{y_t}T^{\mathsf T}\circ\cdots\circ\mathrm{proj}\circ D_{y_1}T^{\mathsf T},
$$

*Proof.* Birkhoff's contraction theorem for a strictly positive operator gives $d_H(T^{\mathsf T}\mu,T^{\mathsf T}\nu)\le\kappa(T)d_H(\mu,\nu)$; Theorem 6 makes each observation step an isometry; iterate. $\square$

Three hypotheses are load-bearing and each was missing from the previous version:

1. **Entrywise positivity.** A permutation matrix has $\kappa=1$, and indeed two priors on a deterministic cycle never merge. `Reachability.lean`'s reset mechanism is of exactly this kind in the limit of a full-book reset with no noise.
2. **A common observation history.** Theorem 7 compares posteriors *after the same data*. Comparing a posterior with a prior, or two posteriors from different histories, is not a contraction statement; it is the statement that likelihoods differ, which is Theorem 2 in the other direction.
3. **Finiteness of $\Delta(T)$.** With $T_{\omega\omega'}\to0$ the constant degenerates to $1$ and the bound is vacuous even though $\kappa<1$ may still hold for the specific pair.

**Corollary 8 (no forgetting without mixing).** If the hidden state is constant (no transition), then $d_H(\mu_t,\nu_t)=d_H(\mu_0,\nu_0)$ for all $t$, along any common history. Two traders who disagree about a fixed deck never merge their beliefs; they only concentrate, each at its own rate, and their beliefs stay at a fixed projective distance. This is the precise content of "the market never agrees", and it is why [common information](../../CommonInformation.md) has to be stated relative to a specified kernel.

## 4. Deterministic maps, kernels, invariant laws and equilibrium-consistent beliefs

Four objects are used interchangeably in the literature and must be separated.

| Object | Definition | What it can and cannot deliver |
| --- | --- | --- |
| Deterministic belief map | $F:\Delta\to\Delta$ | Iterates $F^t\mu_0$; fixed points solve $\mu=F\mu$. |
| Stochastic belief kernel | $P(\mu,\mathrm d\mu')$ | Laws of belief paths; invariant distributions $\pi$ with $\int P(\mu,\cdot)\pi(\mathrm d\mu)=\pi$. |
| Invariant law | $\pi$ with $\pi P=\pi$ | A stationary *distribution* of beliefs, not a single belief. |
| Equilibrium-consistent belief | $\mu$ Bayes-generated by $\sigma$ along the path, with $\sigma$ a best response at $\mu$ | The object the [equilibrium analysis](../foundations/Equilibria.md) actually delivers. |

An invariant law is not a fixed point and a fixed point is not an equilibrium. Equilibrium consistency requires both halves of the definition, and in a game the belief is generated by the *opponents'* strategy, so the composite object is $\mu\mapsto\mathrm{Bayes}(\mu;\sigma_{-i})$ with $\sigma\in\mathrm{BR}(\mu)$ componentwise. Here a genuine obstruction appears: the Bayesian map is *not* affine in the strategy, so the set of posteriors generated by a convex set of strategies need not be convex, and Kakutani's theorem cannot be applied to the belief correspondence directly. The correct route is to apply Kakutani where convexity holds — on the *strategy* simplex — and to derive the belief afterwards.

**Theorem 9 (existence of equilibrium-consistent beliefs).** Let the stage game be finite, so that each best-response correspondence $\mathrm{BR}_i:\prod_j\Delta(A_j)\rightrightarrows\Delta(A_i)$ is upper hemicontinuous with nonempty compact convex values. Then there is a mixed profile $\sigma^\ast$ with $\sigma^\ast_i\in\mathrm{BR}_i(\sigma^\ast_{-i})$ for every $i$, and the belief generated by $\sigma^\ast$ along any realised public history is equilibrium-consistent.

*Proof.* Kakutani's fixed-point theorem applied to $\prod_i\mathrm{BR}_i$ on the compact convex set $\prod_i\Delta(A_i)$; the hypotheses are those of the finite-game existence theorem. The belief is then defined by Bayes' rule along the history generated by $\sigma^\ast$, which is the definition of equilibrium consistency. $\square$

What the theorem does *not* say: that the belief correspondence has a fixed point *because* it is upper hemicontinuous, or that the fixed point is unique. Uniqueness needs a contraction on the composite object including the response law (Theorem 10); multiplicity is a separate question (Theorem 11).

**Theorem 10 (contraction gives uniqueness, and only then).** If $\Phi$ is a single-valued $\lambda$-contraction in a complete metric on $\Delta$ with $\lambda<1$, the fixed point is unique and $d(\mu_t,\mu^\star)\le\lambda^t d(\mu_0,\mu^\star)$. By Theorem 2 the Bayes step is *not* a TV contraction, so this hypothesis must be verified on the composite map from the response law's Lipschitz constant and the *state dependence* of the signal law — never assumed.

**Theorem 11 (two consistent beliefs, by direct verification).** Let $\rho(\mu)=1$ for $\mu<\bar\mu$ and $\rho(\mu)=3$ for $\mu\ge\bar\mu$; suppose that at price $1$ the signal is $0$ with probability $0.95$ and that at price $3$ it is $1$ with probability $0.95$, independently of the state. If the posteriors those two signals produce from any prior in the respective regions are $p_-< \bar\mu$ and $p_+>\bar\mu$ — e.g. $\bar\mu=\tfrac12$, $p_-=0.05$, $p_+=0.95$ — then $\mu=p_-$ and $\mu=p_+$ are both consistent.

*Proof.* At $\mu=p_-<\bar\mu$ the price is $1$, the realised signal is $0$ with probability $0.95$, and the posterior is $p_-$ again: $\mu$ is reproduced. At $\mu=p_+$ the same computation with price $3$ reproduces $p_+$. Each is checked directly. $\square$

The previous version argued "both regions are invariant, so both contain a fixed point". That inference is invalid for a discontinuous map — invariance of a region does not produce a fixed point. (It *is* valid when the restriction of a continuous map sends a closed interval into itself, by the intermediate value theorem; the failure here is exactly the discontinuity at $\bar\mu$.) The correct statement of multiplicity must exhibit the two beliefs and verify them, as above, or appeal to a degree/index count, which is [Open problem 2](../../Advanced.md#open-problems).

## 5. Null signals

**Theorem 12 (state-independent signals do not move beliefs).** If $K(y\mid\omega)=\kappa(y)$ for all $\omega$, then $B_y\mu=\mu$ for every $\mu$.

*Proof.* $D_y=\kappa(y)I$, and $B_y$ is the projectivisation of a scalar multiple of the identity. $\square$

The converse direction needs care, and the previous version blurred it. A signal whose law is independent of the *hidden deck* can still be informative about the deck when its law depends on other players' **types or actions**, because then the state-dependence enters through the equilibrium strategy $\sigma_{-i}$ and not through $K$. In the notation of [Figgie.md](../../Figgie.md#parameters-and-admissibility) the world includes types and mechanism state, so "state-independent" is a statement about $\Omega$, and a price that carries no deck information but does carry type information updates the type marginal while leaving the deck marginal fixed. The two marginals must be reported separately, and neither is identified from the other by a null signal.

## 6. The Figgie reading

1. **Response law.** $\rho$ is the quote schedule: the price at which a [last-quote support](../foundations/Equilibria.md) maximizing quote exists. By Theorem 1 the log-odds is a random walk whose increments are the log-likelihood ratios of observed book states; the response law enters only through the state-dependence of those increments.
2. **Drift.** A price martingale test is a test of $\mathbb E[\Delta\mu]=0$, which holds identically; the informative content is in the *conditional variance* of the belief innovation and in the curvature of $\rho$ through $\mathbb E[\rho(\mu')-\rho(\mu)]=\tfrac12\rho''\operatorname{Var}(\mu')+o(\operatorname{Var})$ for a $C^2$ response law (Taylor, valid when $\rho$ is $C^2$; with integer quotes it is replaced by a sum over atoms). This second-order expansion is the only correct version of "convex quotes drift".
3. **Multiplicity.** Theorem 11 is the mechanism behind [disconnected support](../../CommonInformation.md): when the price feeds back into the observed book, two beliefs can each reproduce themselves, and no public history distinguishes them.
4. **Never merge.** Corollary 8: without a mixing transition the public belief does not converge to a common value; disagreement in log-odds is a martingale, not a vanishing quantity.

## 7. Obstructions

1. **No driftless nonlinear law.** Let $\rho$ be measurable and locally bounded on an interval $I$ and suppose $\mathbb E[\rho(\mu')\mid\mathcal F]=\rho(\mu)$ for every binary signal with prior in $I$. Then $\rho$ is affine on $I$. *Proof.* For any $p^-<p<p^+$ in $I$ put $w=(p-p^-)/(p^+-p^-)$; the binary signal with posteriors $p^\pm$ and prior $p$ has weights $w,1-w$, so the hypothesis reads $w\rho(p^+)+(1-w)\rho(p^-)=\rho(wp^++(1-w)p^-)$, i.e. Jensen's equation for all rational $w$. Local boundedness makes $\rho$ both convex and concave, hence affine. $\square$ The earlier proof used a symmetric $\pm\delta$ signal with weights $\tfrac12$, which need not exist for a given prior; the argument above is the valid one.
2. **Theorem 2 cuts both ways.** Robustness to a *wrong* prior is governed by $\max(\ell,1/\ell)$, which is unbounded in the evidence: a very informative observation maps two nearby priors to posteriors that differ by almost the whole interval. No TV-based stability claim about Bayesian inference can be true without a bound on the likelihood ratio.
3. **Theorem 7 is not available with observable state.** If the state is observed (or the deck is revealed), $\kappa=0$ on the revealed coordinate and the contraction is trivial; the interesting case is the hidden one.

[Blackwell and Dubins, Merging of opinions with increasing information](https://doi.org/10.1214/aoms/1177704456) · [Birkhoff, Extensions of Jentzsch's theorem](https://doi.org/10.1090/S0002-9947-1957-0087032-6) · [Kifer, Random perturbations of dynamical systems](https://doi.org/10.1007/BFb0081986) · [Smith and Sørensen, Pathological outcomes of observational learning](https://doi.org/10.1111/1468-0262.00130).
