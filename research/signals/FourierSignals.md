# Fourier analysis of Figgie quote signals

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Let $U=(U_1,\ldots,U_k)$ be a vector of independent fair signs under the current conditional law. The signs could encode quote marks from different seats or from different moments in a fixed observation protocol. Fix an executable named trade. Put $f(U)=\mathbb E[X\mid U]$, where $X$ is the trade's net payoff. The legal deck and the settlement bonus are inside $X$. For a set of coordinates $S$, use the Walsh character $\chi_S(U)=\prod_{i\in S}U_i$ and coefficient $\widehat f(S)=\mathbb E[f(U)\chi_S(U)]$. The characters are orthonormal since the expectation of a product of distinct fair signs is zero. There are $2^k$ characters for a $2^k$-dimensional space, so
$$
f(U)=\sum_{S\subseteq[k]}\widehat f(S)\chi_S(U).
$$
This is standard Fourier analysis on the Boolean cube. The application below identifies which order-flow correlations control the trade decision. [O'Donnell, Analysis of Boolean Functions](https://arxiv.org/abs/2105.10386).

## What survives partial or noisy observation

Suppose the player sees coordinates $D$ through independent flips of probabilities $e_i\in[0,1/2]$, independent of $U$ and the payoff conditional on $U$. Let the observed signs be $Y_i$ and their reliabilities $\rho_i=1-2e_i$. Then
$$
\mathbb E[X\mid Y_D]=\sum_{S\subseteq D}\widehat f(S)\!\prod_{i\in S}(\rho_i Y_i).
$$
Given $Y_D$, an unobserved fair $U_i$ has mean zero and an observed coordinate has conditional mean $\rho_iY_i$. The coordinates stay conditionally independent. Taking conditional expectations term by term proves the formula. Every interaction that uses an unobserved coordinate disappears. With equal reliability $\rho$, a degree-$k$ interaction is multiplied by $\rho^k$.

The posterior trade margin is constant exactly when all the nonempty surviving coefficients vanish. This follows from uniqueness of the orthogonal expansion. A nonconstant margin can still leave the decision unchanged if it stays on one side of zero. Writing $m=\widehat f(\varnothing)$, the option value is $\mathbb E[(\mathbb E[X\mid Y_D])_+]-m_+$. By the positive-part identity, the triangle inequality and then Cauchy–Schwarz it is at most
$$
\tfrac12\sqrt{\sum_{\varnothing\ne S\subseteq D}\widehat f(S)^2\prod_{i\in S}\rho_i^2}.
$$
The bound prices the amount of economically relevant interaction that the observed and imperfect cues can still reveal. The fair product law is central. Strong dependence among raw cues requires a new conditional projection, so this degree-by-degree formula cannot be imposed on arbitrary market logs. [Information value and sign reversals](../../Martingales.md#exact-value-of-refinement).

## Exact value for a pure interaction

If $f(U)=m+a\chi_S(U)$ with $a\ge0$ and $S\ne\varnothing$, any observation omitting a coordinate in $S$ is worth zero. If it observes all of $S$, the posterior margin takes the equally likely values $m\pm a\prod_{i\in S}\rho_i$ and the net information value is
$$
\frac12\left(a\prod_{i\in S}\rho_i-|m|\right)_+.
$$
If the two possible margins have the same sign, the action remains constant. Otherwise only the higher margin contributes to the average positive part, and subtracting $m_+$ gives the formula. This yields a sharp noise threshold for changing the decision, and a sharp price for acquiring the signal.[^verified]


## Arbitrary finite channels and interaction spectra

Let $U_1,\ldots,U_k$ now be independent finite cues with arbitrary masses on their supports. Each reporting channel $P(Y_i\mid U_i)$ is independent conditional on the cues, and the report adds no payoff information conditional on the full cue vector. The conditional-expectation operator $T_i f=\mathbb E[f(U_i)\mid Y_i]$ is an $L^2$ contraction by Jensen's inequality, preserves constants, and maps centered functions to centered functions. Choose orthonormal right singular vectors on the centered space, with singular values $0\le s_{i,a}\le1$ including zeros, and augment by the constant basis function of value one with $s_{i,0}=1$. Their nonzero images, scaled to unit length, are orthonormal in output space because $T_i^*T_i$ is self-adjoint and diagonal in that basis.

The joint operator is the tensor product of the channels: conditional independence gives this on product functions, which span the finite product space. If a conditional gross payoff expands with tensor coefficients $g_{\mathbf a}$, its forecast after reports has variance
$$
\sum_{\mathbf a\ne\mathbf0}|g_{\mathbf a}|^2 \prod_{i=1}^k s_{i,a_i}^{\,2}.
$$
Omitting a coordinate corresponds to replacing its channel by a constant and kills all centered modes there. The Boolean formula uses a one-dimensional centered space with singular value $|1-2e_i|$. Dependent cues admit the single joint conditional-expectation operator and its singular values, while the product factorization requires the independent law and channels. The result removes binary or fair restrictions from the price-integrated valuation and gives a bound at a specific price by the same Cauchy–Schwarz step.

## Integrating information value across prices

Keep the posterior and availability fixed while varying the price. Let $Z$ be the gross value of buying, $F=\mathbb E[Z\mid Y_D]$ its forecast after observation, and $\bar z=\mathbb E Z$. At ask $p$ the value of the experiment is $I(p)=\mathbb E[(F-p)_+]-(\bar z-p)_+$. If $F\in[L,H]$, both terms cancel outside $[L,H]$ and
$$
\int_{\mathbb R} I(p)\,dp=\tfrac12\operatorname{Var}(F).
$$
Indeed, for every $z\in[L,H]$, integrating $(z-p)_+$ from $L$ to $H$ gives $(z-L)^2/2$. Subtract the corresponding expression at $\bar z$ and use $\mathbb E F=\bar z$. Writing $g(U)=\mathbb E[Z\mid U]$, orthogonality turns the variance into an exact sum of squared coefficients:
$$
\int_{\mathbb R} I(p)\,dp =
\tfrac12\sum_{\varnothing\ne S\subseteq D}\widehat g(S)^2\prod_{i\in S}\rho_i^2.
$$
Thus a degree-$k$ signal with equal reliability $\rho$ contributes a factor $\rho^{2k}$ to price-integrated decision value. This comparison treats price as an external parameter. A strategic quote whose price changes the buyer's posterior need not follow the same curve.

[^verified]: [FourierSignals](../../proofs/Figgie/FourierSignals.lean) verifies the two-margin payoff identity, the binary integrated variance identity after integration, and the marks and settlements in the five-seat example. [A legal Figgie position with three necessary cues](ParityPosition.md).
