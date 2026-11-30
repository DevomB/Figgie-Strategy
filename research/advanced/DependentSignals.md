# Walsh–Fourier analysis of dependent signals

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Encode each signal $i\in[m]$ as $x_i\in\{\pm1\}$ and let $\pi$ be a law on $\{\pm1\}^m$. For $S\subseteq[m]$ write $\chi_S(x)=\prod_{i\in S}x_i$ and $\rho_U=\mathbb E_\pi[\chi_U]$, with $\rho_\varnothing=1$. The characters are not orthonormal unless $\pi$ is uniform, and the whole content of this chapter is the exact linear algebra that replaces orthonormality. The version at revision `18997d4` used a Gram matrix that was wrong in one entry, and the error propagated into Parseval, the inflation bound and the identification statement.

## 1. The Gram matrix, exactly

**Theorem 1 (Gram matrix).** $\mathbb E_\pi[\chi_S\chi_T]=\rho_{S\triangle T}$. Hence the Gram matrix is $G_{S,T}=\rho_{S\triangle T}$, symmetric with $1$ on the diagonal, and the characters are orthonormal iff $\pi$ is uniform on $\{\pm1\}^m$.

*Proof.* $\chi_S\chi_T=\chi_{S\triangle T}$ pointwise. Orthonormality means $\rho_U=0$ for every nonempty $U$; all mixed moments vanishing is equivalent to the coordinates being independent and centred, i.e. uniform. $\square$

**Corollary 2 (the coupling that was missing).** For $m=2$ with symmetric marginals $\rho_{\{1\}}=\rho_{\{2\}}=0$ and $\rho=\rho_{\{1,2\}}$, ordering the characters $(\varnothing,\{1\},\{2\},\{1,2\})$,
$$
G=\begin{pmatrix}
1&0&0&\rho\\
0&1&\rho&0\\
0&\rho&1&0\\
\rho&0&0&1
\end{pmatrix},
\qquad
G^{-1}=\frac{1}{1-\rho^2}\begin{pmatrix}
1&0&0&-\rho\\
0&1&-\rho&0\\
0&-\rho&1&0\\
-\rho&0&0&1
\end{pmatrix}.
$$

The coupling is **between the constant and the top character**, because $\varnothing\triangle\{1,2\}=\{1,2\}$ has correlation $\rho\ne0$. Symmetric marginals kill the constant–singleton and singleton–singleton couplings only; they do not kill the constant–top coupling. The previous version's Gram matrix treated $\chi_{\{1,2\}}$ as orthogonal to $\chi_\varnothing$ and is therefore wrong for every $\rho\ne0$, and its hidden assumption was $\rho_{\{1,2\}}=0$ — that is, independence.

*Refutation of the previous formula.* With $\rho=\tfrac13$ and $f=\chi_{\{1\}}$, the true energy is $\mathbb E[f^2]=1$, and the previous display gives $\hat f(\varnothing)^2+\hat f(\{1,2\})^2+\bigl(\hat f(\{1\})^2-2\rho\hat f(\{1\})\hat f(\{2\})+\hat f(\{2\})^2\bigr)/(1-\rho^2)=0+0+(1-0+0)/(1-\tfrac19)=\tfrac98\ne1$.

## 2. Raw moments versus expansion coefficients

Two different objects appear, and they coincide only when $\pi$ is uniform:

* the **raw Fourier moment** $\hat f(S)=\mathbb E_\pi[f\chi_S]$, which is a correlation of $f$ with $\chi_S$;
* the **least-squares coefficient** $c(S)$ in $f\approx\sum_S c(S)\chi_S$, which solves the normal equations $Gc=\hat f$.

**Theorem 3 (least squares).** $\min_c\mathbb E_\pi\bigl[\bigl(f-\sum_Sc(S)\chi_S\bigr)^2\bigr]$ is attained at $c=G^{+}\hat f$; every minimiser differs from $G^{+}\hat f$ in $\ker G$. The minimum value is $\mathbb E[f^2]-\hat f^{\mathsf T}G^{+}\hat f$.

*Proof.* The objective is $\mathbb E[f^2]-2c^{\mathsf T}\hat f+c^{\mathsf T}Gc$; set the gradient to zero and use the Moore–Penrose pseudoinverse, which gives the minimum-norm solution and the orthogonal projection. $\square$

**Theorem 4 (dependent Parseval, exact).** For any $f$ and any $\pi$,
$$
\mathbb E_\pi[f^2]=\sum_{S,T}\hat f(S)\hat f(T)\rho_{S\triangle T}=\hat f^{\mathsf T}G\hat f,
$$
with the residual decomposition
$$
\mathbb E_\pi[f^2]=\hat f^{\mathsf T}G^{+}\hat f+\mathbb E_\pi\Bigl[\Bigl(f-\sum_S(G^{+}\hat f)(S)\chi_S\Bigr)^2\Bigr].
$$
For $m=2$ with symmetric marginals the first identity reads
$$
\mathbb E_\pi[f^2]=\frac{\hat f(\varnothing)^2-2\rho\,\hat f(\varnothing)\hat f(\{1,2\})+\hat f(\{1,2\})^2}{1-\rho^2}
+\frac{\hat f(\{1\})^2-2\rho\,\hat f(\{1\})\hat f(\{2\})+\hat f(\{2\})^2}{1-\rho^2}.
$$

*Proof.* $\mathbb E[f^2]=\sum_{S,T}\hat f(S)\hat f(T)\mathbb E[\chi_S\chi_T]$ and Theorem 1. The $m=2$ display inverts the two $2\times2$ blocks of Corollary 2. $\square$

**Corollary 4′ (when the energy is the pseudoinverse quadratic form).** The identity $\lVert f\rVert_{L^2(\pi)}^2=\hat f^{\mathsf T}G^{+}\hat f$ holds **iff** $f\in\operatorname{span}\{\chi_S\}$. Otherwise it is strict and the excess is exactly the squared least-squares residual of Theorem 3. Singular $G$ is therefore not an obstacle to the energy identity, but it does make the two quadratic forms easy to confuse: for a *coefficient* vector $b$ — meaning $f=\sum_Sb(S)\chi_S$ — the energy is $b^{\mathsf T}Gb$, whereas for a *moment* vector $m$ the energy of any function with $\hat f=m$ is $m^{\mathsf T}G^{+}m$ only after projection onto the range of $G$, that is $\lVert Pf\rVert^2=m^{\mathsf T}G^{+}m$ for $m\in\operatorname{range}G$. Substituting raw coefficients into the pseudoinverse form is precisely the identification error Theorem 4's residual forbids. On a support of $k$ points the span has dimension at most $k$, so for $k<2^m$ only $k$ directions are visible to every moment and the remaining $2^m-k$ are unidentifiable.

For $\rho=0$ this is the classical Parseval identity. For $\rho\ne0$ **both** blocks are inflated by $1/(1-\rho^2)$, with the sign of the cross term mattering in each: positively correlated signals with coefficients of equal sign contribute *less* energy to the singleton block, while a positive top correlation makes the $\varnothing$–$\{1,2\}$ block contribute *less* than $\hat f(\varnothing)^2+\hat f(\{1,2\})^2$ when $\hat f(\varnothing)\hat f(\{1,2\})>0$.

*Exact witness.* $\rho=\tfrac12$, $f=\chi_{\{1,2\}}$: then $\hat f(\varnothing)=\rho=\tfrac12$, $\hat f(\{1,2\})=1$, $\hat f(\{1\})=\hat f(\{2\})=0$, and the display gives $\bigl(\tfrac14-2\cdot\tfrac12\cdot\tfrac12\cdot1+1\bigr)/(1-\tfrac14)=\tfrac34\big/\tfrac34=1=\mathbb E[f^2]$.

## 3. Sharp inflation bound

**Theorem 5 (sharp).** With $c=G^{-1}\hat f$ (nonsingular case),
$$
\bigl\lvert c(\{1\})-\hat f(\{1\})\bigr\rvert
=\frac{\lvert\rho\rvert\,\bigl\lvert\rho\hat f(\{1\})-\hat f(\{2\})\bigr\rvert}{1-\rho^2}
\le \frac{\lvert\rho\rvert\sqrt{1+\rho^2}}{1-\rho^2}\sqrt{\hat f(\{1\})^2+\hat f(\{2\})^2},
$$
and the constant $\lvert\rho\rvert\sqrt{1+\rho^2}/(1-\rho^2)$ is exact, attained at $(\hat f(\{1\}),\hat f(\{2\}))\propto(\rho,-1)$.

*Proof.* $c(\{1\})-\hat f(\{1\})=\rho(\rho\hat f(\{1\})-\hat f(\{2\}))/(1-\rho^2)$. Maximise $\lvert\rho x-y\rvert$ over $x^2+y^2=1$: the maximum is $\sqrt{\rho^2+1}$, attained at $(x,y)=(\rho,-1)/\sqrt{1+\rho^2}$. $\square$

The previous version stated the bound with constant $\lvert\rho\rvert/(1-\rho^2)$; it is missing the factor $\sqrt{1+\rho^2}$ and is therefore not sharp and, at $\lvert\rho\rvert$ close to one, wrong by a factor $\sqrt2$.

## 4. Arbitrary signal count and singular support

**Theorem 6 (identification, general).** Let $\pi$ be supported on $k$ points $x^{(1)},\dots,x^{(k)}$ and let $E:\mathbb R^{2^m}\to\mathbb R^k$, $c\mapsto\bigl(\sum_Sc(S)\chi_S(x^{(j)})\bigr)_j$ be the restriction map. Then:

1. $\operatorname{rank}G=\operatorname{rank}E=\dim\operatorname{span}\{\chi_S|_{x^{(1:k)}}\}\le k$;
2. two coefficient vectors induce the same payoff on the support iff their difference lies in $\ker E\cong\ker G$;
3. the identifiable linear functionals of $c$ are exactly the rows of $E$, i.e. the coordinates of the payoff on the support, and any other functional is identified only up to $\ker E$.

*Proof.* $G=E^{\mathsf T}\operatorname{diag}(\pi)E$ with all $\pi_j>0$, so $\operatorname{rank}G=\operatorname{rank}E$; the rest is linear algebra of the quotient $\mathbb R^{2^m}/\ker E$. $\square$

So for a support of $k$ points the identifiable dimension is $k$ and the unidentifiable dimension is $2^m-k$; Theorem 3's Moore–Penrose inverse is the correct object when $G$ is singular, and the "coefficient" of a character is then defined only modulo the kernel.

**Theorem 7 (the deck constraint, stated correctly).** Encode $x_s=+1$ if suit $s$ is long. On every admissible deck exactly one suit is long, so $\sum_sx_s=4-2\cdot3=-2$ on the support and
$$
\chi_{[4]}(x)=\prod_sx_s=-1\quad\text{on the support},
$$
i.e. $\chi_{[4]}\equiv-\chi_\varnothing$ there. Consequently the direction $(c_\varnothing,c_{[4]})\mapsto(c_\varnothing-c_{[4]},c_{[4]})$ is not identified: adding $t$ to $c_{[4]}$ and subtracting $t$ from $c_\varnothing$ changes nothing on the support. The four admissible decks give $k=4$, so $\operatorname{rank}E=4$ and $2^4-4=12$ directions of the coefficient vector are unidentifiable; **one** of those twelve is the confound above, and the other eleven reflect that four points cannot determine sixteen coefficients.

*Proof.* $\chi_{[4]}=-1$ on the support by the long-suit constraint; the rest is Theorem 6 with $k=4$. $\square$

**Encoded pattern versus deck composition.** $\chi_{[4]}\equiv-1$ is a statement about the *encoding* $x_s=\pm1$ of "which suit is long". It is not a statement that the deck is determined by the sign pattern, nor that a four-way interaction measures a real effect: the map from decks to sign vectors is injective on four points, but the character algebra lives on sixteen. Any numerical claim about "the interaction of all four suits" is therefore a relabelling of the constant term, and the previous text's "kernel of dimension $2^4-4=12$, and the top character lies in it together with the constant" is right in substance and wrong in its arithmetic phrasing: the top character and the constant are confounded with each other in the *one-dimensional* direction $(1,1)$, which is one of the twelve.

## 5. Comparative statics in the dependence

1. **Local sensitivity.** $\partial c(\{1\})/\partial\rho\big|_{\rho=0}=-\hat f(\{2\})$, so same-signed coefficients are shrunk by exactly the other coefficient.
2. **Curvature.** $\partial^2c(\{1\})/\partial\rho^2\big|_{\rho=0}=2\hat f(\{1\})$, so the correction is convex in $\rho$ for positive coefficients.
3. **Divergence.** As $\lvert\rho\rvert\to1$ the correction diverges and the coefficient vector is identified only modulo $\ker G=\operatorname{span}\{(1,\mp1)\}$ in the singleton block.

**Theorem 8 (perfect dependence).** If $\lvert\rho\rvert=1$ then $\chi_{\{1\}}=\pm\chi_{\{2\}}$ on the support, $\hat f(\{1\})\pm\hat f(\{2\})$ is identified, each separately is not, and the kernel of the singleton block is spanned by $(1,\mp1)$.

*Proof.* At $\rho=1$, $x_1=x_2$ a.s., so $\chi_{\{1\}}=\chi_{\{2\}}$; the Gram block is $\binom{1\ 1}{1\ 1}$. $\square$

## 6. Relation to the module, and what is not formalised

`proofs/Figgie/FourierSignals.lean` proves `signed_signal_value`, `integrated_binary_signal_variance` and the parity arithmetic witnesses. All three are $\rho=0$ statements about a *product* law; none of them concerns the Gram matrix, the inversion, or the singular support. The previous version's "partial" status for this chapter was too generous: the dependent results (§§1–4, 6–7) are text-only, and the module's content is exactly the independent case.

## 7. Obstructions

1. **Independence is not modularity.** Independence makes the characters orthonormal; it does not make the value function additive in the signals. Dependence changes the *representation* of a fixed payoff, not whether the payoff has interactions — see [Möbius inversion](MobiusInformation.md).
2. **No closed form without symmetry.** Theorems 4 and 5 used symmetric marginals to decouple the blocks. With biased signals the constant couples to the singletons, the Gram matrix is full, and only the general formulas of Theorems 3, 4 and 6 survive.
3. **Support size, not signal count, bounds identification.** The identifiable dimension is the number of distinct encoded patterns, which for the deck is four — not $2^m$ and not the number of decks times the number of allocations.

[Walsh, A closed set of normal orthogonal functions](https://doi.org/10.2307/2298258) · [O'Donnell, Analysis of Boolean Functions](https://doi.org/10.1017/CBO9781139814782).
