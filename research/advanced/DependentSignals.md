# Walsh–Fourier analysis of dependent signals

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Encode each signal $i\in[m]$ as $x_i\in\{\pm1\}$ — a suit is long or short, a quote is above or below its median, a book state is one of two regimes — and let $\pi$ be any law on $\{\pm1\}^m$. For $S\subseteq[m]$ write $\chi_S(x)=\prod_{i\in S}x_i$. The [existing Fourier analysis](../signals/FourierSignals.md) works on product laws, where the characters are orthonormal and the coefficients are projections. This note keeps the characters and replaces orthonormality by the exact Gram matrix, which is all that a dependent signal structure requires.

## Orthogonality fails exactly through the correlation function

Define the correlation function $\rho_U=\mathbb E_\pi[\chi_U]$ for $U\subseteq[m]$, with $\rho_\varnothing=1$.

**Theorem 1 (Gram matrix).** $\mathbb E_\pi[\chi_S\chi_T]=\rho_{S\triangle T}$. The characters are orthonormal if and only if $\pi$ is uniform on $\{\pm1\}^m$.

*Proof.* $\chi_S\chi_T=\chi_{S\triangle T}$ pointwise. Orthonormality means $\rho_U=0$ for every $U\ne\varnothing$, i.e. all mixed moments vanish, which forces independence of the coordinates and $\mathbb E_\pi[x_i]=0$, i.e. the uniform law. $\square$

So dependence enters through the off-diagonal entries $\rho_{S\triangle T}$ and nothing else. Any statement about a dependent signal structure is a statement about the correlation function.

**Theorem 2 (exact Parseval, two signals).** Let $m=2$ with $\rho=\rho_{\{1,2\}}$ and symmetric marginals ($\rho_{\{1\}}=\rho_{\{2\}}=0$). For any $f$ with raw coefficients $\hat f(S)=\mathbb E_\pi[f\chi_S]$,
$$
\mathbb E_\pi[f^2]=\hat f(\varnothing)^2+\hat f(\{1,2\})^2+\frac{\hat f(\{1\})^2-2\rho\,\hat f(\{1\})\hat f(\{2\})+\hat f(\{2\})^2}{1-\rho^2}.
$$

*Proof.* $\mathbb E[f^2]=\sum_{S,T}\hat f(S)\hat f(T)\rho_{S\triangle T}$. The character $\chi_{\{1,2\}}$ has $\rho_{\{1,2\}\triangle\varnothing}=\rho_{\{1,2\}}$, $\rho_{\{1,2\}\triangle\{1\}}=\rho_{\{2\}}=0$ and $\rho_{\{1,2\}\triangle\{1,2\}}=1$, so it is orthogonal to the constant and to both singletons; the singletons carry the $2\times2$ Gram block $\begin{pmatrix}1&\rho\\ \rho&1\end{pmatrix}$ with inverse $\frac{1}{1-\rho^2}\begin{pmatrix}1&-\rho\\ -\rho&1\end{pmatrix}$. $\square$

For $\rho=0$ this is the classical Parseval identity. For $\rho\ne0$ the singleton block is inflated by $1/(1-\rho^2)$, and the sign of the cross term matters: positively correlated signals with coefficients of the same sign contribute *less* energy than the naive sum.

**Theorem 3 (least-squares coefficients).** The coefficients reproducing $f$ in $L^2(\pi)$ are $c=G^{-1}\hat f$; for the pair,
$$
c_1=\frac{\hat f_1-\rho\hat f_2}{1-\rho^2},\qquad c_2=\frac{\hat f_2-\rho\hat f_1}{1-\rho^2}.
$$

*Proof.* Minimising $\mathbb E_\pi[(f-\sum_S c_S\chi_S)^2]$ gives the normal equations $Gc=\hat f$. $\square$

**Theorem 4 (sharp inflation bound).** $\displaystyle |c_1-\hat f_1|\le\frac{|\rho|}{1-\rho^2}\sqrt{\hat f_1^2+\hat f_2^2}$.

*Proof.* $c_1-\hat f_1=\frac{\rho(\rho\hat f_1-\hat f_2)}{1-\rho^2}$ and Cauchy–Schwarz bounds $|\rho\hat f_1-\hat f_2|\le\sqrt{\hat f_1^2+\hat f_2^2}$. $\square$

The bound is attained when $(\hat f_1,\hat f_2)$ is parallel to $(\rho,-1)$; it shows that the error from ignoring dependence is controlled by $|\rho|/(1-\rho^2)$ and by the size of the coefficients, and that it is *not* controlled by $\rho$ alone.

## Comparative statics in the dependence

1. **Local sensitivity.** $\partial c_1/\partial\rho\big|_{\rho=0}=-\hat f_2$. Two positively correlated signals with coefficients of the same sign have their individual effects *shrunk* relative to the independent-signal reading, by exactly the other coefficient. This is the precise form of the familiar multicollinearity correction, and it is first-order in $\rho$ with no curvature at the origin.
2. **Monotone inflation.** $\partial^2c_1/\partial\rho^2$ at $\rho=0$ is $2\hat f_1$, so the correction is convex in $\rho$ for positive coefficients: the distortion accelerates as the signals become more redundant.
3. **Divergence at perfect dependence.** As $|\rho|\to1$ the correction diverges. At $|\rho|=1$ the characters are linearly dependent and no unique coefficient vector exists: any split of the common component between the two signals reproduces $f$ equally well.

**Theorem 5 (identification failure at perfect dependence).** If $|\rho|=1$ then the Gram matrix is singular and the coefficient vector is identified only modulo the kernel direction $(1,\mp1)$.

*Proof.* At $\rho=1$, $\chi_{\{1\}}=\chi_{\{2\}}$ on the support, so $\hat f(\{1\})+\hat f(\{2\})$ is identified while each separately is not; the kernel of $G=\begin{pmatrix}1&1\\1&1\end{pmatrix}$ is spanned by $(1,-1)$, and similarly at $\rho=-1$. $\square$

## The Figgie deck makes one coefficient unidentifiable

The [official specialization](../../Figgie.md#official-specialization) has four suits and one long suit. Encode $x_s=+1$ if suit $s$ is the long suit and $x_s=-1$ otherwise. On every admissible deck exactly one suit is long, so
$$
\prod_{s\in S}x_s=-1\quad\text{on the support},
\qquad\text{hence}\qquad \chi_{\{S,C,H,D\}}\equiv-\chi_\varnothing .
$$

**Theorem 6 (top interaction is confounded).** For any payoff $f$ of the deck, the coefficient $\hat f(\{S,C,H,D\})$ is not identified separately from $\hat f(\varnothing)$: the map from the coefficient vector to $f$ restricted to the support has a kernel of dimension $2^4-4=12$, and the top character lies in it together with the constant.

*Proof.* Since $\chi_{[4]}\equiv-1$ on the support, the term $\hat f([4])\chi_{[4]}$ equals the constant $-\hat f([4])$, which is indistinguishable from a shift of $\hat f(\varnothing)$. More generally the support consists of four decks, one per long suit, so the characters restricted to it span only the four-dimensional space of functions on those points and $16-4=12$ directions of the coefficient vector are annihilated. $\square$

The economic reading is exact: a four-way interaction of the four suit indicators cannot be estimated from deck data, because the deck constraint makes it a constant. Any claim of the form "the interaction of all four suits contributes $c$" is a relabelling of the constant term. What is identified is exactly the vector of payoff values on the four admissible decks; attributing those values to individual coefficients requires additional structure, and the same-color involution of the [official specialization](../../Figgie.md#official-specialization) ties spades to clubs and hearts to diamonds, shrinking the identified directions further.

## Relation to the existing module

`proofs/Figgie/FourierSignals.lean` proves `signed_signal_value` (the value of a signed posterior margin) and `integrated_binary_signal_variance` (the integrated variance of a weighted binary signal). Both are the $\rho=0$ instance of Theorems 2 and 3: with orthonormal characters the raw coefficients are the least-squares coefficients and Parseval is the Pythagorean identity. The dependent case replaces the diagonal Gram matrix by $G$, which changes the coefficients by Theorem 3 and the energy by Theorem 2 while leaving the support of the expansion unchanged. `parity_trade_signals` and `parity_trade_settlements` are arithmetic witnesses for a single deck realization and carry no information about the dependence structure.

## Obstructions

1. **Singular support.** If $\pi$ is supported on $k<2^m$ points — which is the case for every deck law, since only finitely many compositions are admissible — the identifiable dimension is $\operatorname{rank}G=k$, and the number of unidentifiable directions is $2^m-k$. Theorem 6 is the case $k=4$.
2. **No orthogonality theorem without symmetry.** Theorems 2–4 used symmetric marginals to kill $\rho_{\{i\}}$. With biased signals, the singletons couple to the constant and the Gram matrix is full; the same formulas hold with the full $G$, but no closed form of the size above survives.
3. **Independence is not modularity.** As in [Möbius inversion](MobiusInformation.md), independent signals do not make the *value* additive; dependence is neither necessary nor sufficient for interaction in the value function. What dependence changes is the *representation* of a fixed payoff, not whether the payoff has interactions.

[Walsh, A closed set of normal orthogonal functions](https://doi.org/10.2307/2298258) · [O'Donnell, Analysis of Boolean Functions](https://doi.org/10.1017/CBO9781139814782).
