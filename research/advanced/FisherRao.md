# Fisher–Rao geometry of posterior perturbations

[Canonical parameters, admissibility and settlement](../../Figgie.md).

Let $\Omega$ be finite with $m=\lvert\Omega\rvert$ and let $\mu$ be a belief. Observations generate the exponential family
$$
\mu_\theta(\omega)=\frac{\mu_0(\omega)e^{\theta T(\omega)}}{Z(\theta)},
\qquad
Z(\theta)=\sum_\omega\mu_0(\omega)e^{\theta T(\omega)}<\infty,
$$
with sufficient statistic $T:\Omega\to\mathbb R$ (a suit count, a quote, a duration) and natural parameter $\theta$. Everything below is a statement about this family; only finiteness of $\Omega$ and the integrability of $e^{\theta T}$ are used. The chapter at revision `18997d4` contained four false claims — a constant-speed geodesic statement, a conflation of exponential and metric geodesics, a mis-signed second-order tilt identity, and a heavy-tail discussion that confused a boundary singularity with a total breakdown — and each is corrected below with the exact computation that replaces it.

## 1. Score, covariance, information

**Theorem 1 (three identities).** On the interior of $\{\theta:Z(\theta)<\infty\}$, for $g$ with $\mathbb E_\theta\lvert g\rvert<\infty$,
$$
\frac{d}{d\theta}\log Z(\theta)=\mathbb E_\theta[T],
\qquad
\frac{d}{d\theta}\mathbb E_\theta[g]=\operatorname{Cov}_\theta(g,T),
\qquad
I(\theta):=\frac{d}{d\theta}\mathbb E_\theta[T]=\operatorname{Var}_\theta(T).
$$

*Proof.* Differentiate $\log Z$; differentiate $\mathbb E_\theta[g]=\sum_\omega\mu_0(\omega)g(\omega)e^{\theta T(\omega)}/Z(\theta)$ and collect the two terms. On a finite support this is differentiation of a finite sum. For general support the hypothesis is domination of $\lvert g\rvert e^{\theta T}$ and $\lvert T\rvert e^{\theta T}$ on a neighbourhood of $\theta$. $\square$

## 2. The linear tilt: the exact identity, corrected

For $\varepsilon$ with $1+\varepsilon T(\omega)>0$ on $\operatorname{supp}\mu_0$, put $w_\varepsilon(\omega)=\mu_0(\omega)(1+\varepsilon T(\omega))$ and $m_\varepsilon=\sum_\omega w_\varepsilon(\omega)=1+\varepsilon\mathbb E_0[T]$.

**Theorem 2 (exact normalised tilt).** For every $\varepsilon$ in that interval and every $g$,
$$
\mathbb E_\varepsilon[g]-\mathbb E_0[g]
=\frac{\varepsilon\operatorname{Cov}_0(g,T)}{1+\varepsilon\,\mathbb E_0[T]} .
$$

*Proof.* $\mathbb E_\varepsilon[g]=(A+\varepsilon B)/m_\varepsilon$ with $A=\mathbb E_0[g]$, $B=\mathbb E_0[gT]$, so
$$
\mathbb E_\varepsilon[g]-A=\frac{A+\varepsilon B-A(1+\varepsilon c)}{m_\varepsilon}
=\frac{\varepsilon(B-Ac)}{m_\varepsilon}=\frac{\varepsilon\operatorname{Cov}_0(g,T)}{m_\varepsilon},
\qquad c=\mathbb E_0[T]. \ \square
$$

The previous version wrote the second-order expansion with a spurious factor; the exact closed form is the ratio above, and its Taylor series is
$$
\mathbb E_\varepsilon[g]-\mathbb E_0[g]
=\varepsilon\operatorname{Cov}_0(g,T)-\varepsilon^2\operatorname{Cov}_0(g,T)\mathbb E_0[T]+O(\varepsilon^3),
$$
so the curvature of the rent in the evidence is $-\operatorname{Cov}_0(g,T)\mathbb E_0[T]$, of the sign the previous text attributed to it, but the identity it was derived from was wrong and the correction matters: the second-order term is *not* a separate "$\tfrac12\varepsilon^2\operatorname{Var}(g)$" object.

Theorem 2 is `tilted_sensitivity` in `proofs/Figgie/Covariance.lean`, in the unnormalised form
$$
\mathbb E_\varepsilon^{\text{tilt}}[g]-m_\varepsilon\,\mathbb E_0[g]=\varepsilon\operatorname{Cov}_0(g,T),
$$
for an arbitrary list of states `(probability, payoff, score)`; `tilted_score_shift` is the same identity at $g=T$. The normalised form above is that identity divided by $m_\varepsilon$; the Lean statement is the exact algebraic one and the text's division by $m_\varepsilon$ is the only step not in the kernel.

**Theorem 3 (feasible tilt radius, corrected).** With $T_{\max}=\max_{\operatorname{supp}\mu_0}T$ and $T_{\min}=\min_{\operatorname{supp}\mu_0}T$, the tilted weights are a probability vector exactly for
$$
\varepsilon\in\Bigl(\max\Bigl(-\frac{1}{T_{\max}},-\frac{1}{T_{\min}}\Bigr),\ \min\Bigl(-\frac{1}{T_{\max}},-\frac{1}{T_{\min}}\Bigr)\Bigr),
$$
i.e. $\varepsilon\in(-1/T_{\max},\ -1/T_{\min})$ when $T_{\min}<0<T_{\max}$, the interval $(-1/T_{\max},\infty)$ when $T_{\min}\ge0$, and $(-\infty,-1/T_{\min})$ when $T_{\max}\le0$.

*Proof.* $1+\varepsilon T(\omega)>0$ for every $\omega$ in the support, solved for $\varepsilon$ term by term. $\square$

The previous version's bound $\varepsilon\le1/\max_\omega\lvert T(\omega)\rvert$ is sufficient but neither necessary nor symmetric: a statistic with $\min T>0$ admits arbitrarily large positive tilts and only tilts above $-1/\max T$ in the negative direction.

## 3. Three different "informations"

The chapter used "information value", "sensitivity" and "rent" interchangeably. They are distinct functionals, and the distinction is quantitative, not stylistic.

**(a) First-order sensitivity.** $S(\theta)=\frac{d}{d\theta}\mathbb E_\theta[g]=\operatorname{Cov}_\theta(g,T)$. This is a derivative of a *linear* functional of the belief, and it is zero whenever $g$ is uncorrelated with the statistic — however informative $T$ is.

**(b) Expected information value.** For a price $p$ and information $\mathcal G$,
$$
J_{\mathcal G}(p)=\mathbb E\bigl[(\mathbb E[V\mid\mathcal G]-p)_+\bigr]-(\mathbb E[V]-p)_+ .
$$
This depends on the *whole posterior law*, is nonnegative by conditional Jensen, and is not a derivative and not linear in the belief. Its integrated version is $\tfrac12\operatorname{Var}(\mathbb E[V\mid\mathcal G])$ ([Hilbert spaces](HilbertSpaces.md), Theorem 5).

**(c) Economic information rent.** The surplus a seat actually captures in a trade, e.g. $(b-p)Q(p)$ in the one-sided protocol of [Bargaining](../../Bargaining.md). It requires a mechanism, an opponent and a price; it is not a functional of the belief alone.

**Witness separating (a) from (b).** Let $\Omega=\{-1,0,1\}$ uniform, $T=\omega$, $g=\omega^2$. Then $\operatorname{Cov}(g,T)=\mathbb E[T^3]-\mathbb E[T^2]\mathbb E[T]=0$, so the first-order sensitivity of the value to the evidence vanishes identically, while at $p=0.3$ the information value is $J=\tfrac23(1-0.3)-(\tfrac23-0.3)=0.4667-0.3667=0.1>0$. First-order insensitivity does not mean information is worthless; it means the payoff's dependence on the evidence is symmetric.

**Witness separating (b) from (c).** Two seats with the same $J_{\mathcal G}(p)$ can earn different rents, and a seat can earn zero rent with positive $J$: if the counterparty prices at the informed reservation value, no trade occurs and the rent is zero while the option value is unchanged. Rent is a price-theoretic object; $J$ is not.

## 4. Cramér–Rao, and what it does and does not say

**Theorem 4 (Cramér–Rao, finite support).** Let $\hat\theta$ be an unbiased estimator of $\theta$ with $\mathbb E_\theta\lvert\hat\theta\rvert^2<\infty$, and suppose $\theta\mapsto\mathbb E_\theta[\hat\theta]$ is differentiable with the derivative passing inside the sum. Then $\operatorname{Var}_\theta(\hat\theta)\ge1/I(\theta)$.

*Proof.* With score $S=T-\mathbb E_\theta[T]$, unbiasedness gives $\mathbb E_\theta[(\hat\theta-\theta)S]=1$, so $1=\operatorname{Cov}_\theta(\hat\theta,S)^2\le\operatorname{Var}(\hat\theta)\operatorname{Var}(S)$ by Cauchy–Schwarz, and $\operatorname{Var}(S)=I(\theta)$. $\square$

**Theorem 5 (sharp local sensitivity, with equality case).**
$$
\Bigl\lvert\frac{dV}{d\theta}\Bigr\rvert\le\sqrt{I(\theta)\operatorname{Var}_\theta(g)},
$$
with equality if and only if $g$ is affine in $T$ on the support of $\mu_\theta$.

*Proof.* Theorem 1 gives $dV/d\theta=\operatorname{Cov}_\theta(g,T)$; Cauchy–Schwarz in $L^2(\mu_\theta)$ gives the bound and its equality case. $\square$

**What Cramér–Rao is not.** The bound constrains the variance of an *unbiased estimator of the parameter* in a specified model. It does not say that "a trader cannot distinguish two decks closer than $1/\sqrt{tI}$": that sentence mixes three different objects — a parameter, an estimator, and two probability laws. The defensible statement is the two-point (Le Cam) bound below, which is a statement about *any* estimator and two *specified* laws.

**Theorem 6 (two-point bound).** Let $P_1,P_2$ be the laws of the data under $\theta_1\ne\theta_2$, $d=\lvert\theta_1-\theta_2\rvert$, and let $\hat\theta$ be any estimator. Then
$$
\sup_{i\in\{1,2\}}\mathbb E_i\bigl[(\hat\theta-\theta_i)^2\bigr]\ \ge\ \frac{d^2}{8}\bigl(1-\lVert P_1-P_2\rVert_{TV}\bigr).
$$

*Proof.* The events $A_i=\{\lvert\hat\theta-\theta_i\rvert\ge d/2\}$ are disjoint and their union is everything, so $\max_iP_i(A_i)\ge\tfrac12(1-\lVert P_1-P_2\rVert_{TV})$. On $A_i$ the squared error is at least $d^2/4$. $\square$

The constant is $1/8$, not $1$; the FR distance enters only through $\lVert P_1-P_2\rVert_{TV}\le\sqrt{\tfrac12\operatorname{KL}(P_1\|P_2)}$ (Pinsker), and $\operatorname{KL}$ is the exact Bregman quantity of the exponential family,
$$
\operatorname{KL}(\mu_{\theta_1}\|\mu_{\theta_2})=(\theta_1-\theta_2)\mathbb E_{\theta_1}[T]-\bigl(\log Z(\theta_1)-\log Z(\theta_2)\bigr).
$$
For $\theta_2=\theta_1+h$ this is $\tfrac12h^2I(\theta_1)+O(h^3)$, which is the only correct route from the Fisher information to a distinguishability statement.

## 5. The metric, its geodesics, and the speed of Bayes flow

The Fisher–Rao metric is $ds^2=I(\theta)\,d\theta^2$. Two exact evaluations:

1. **Bernoulli.** $\Omega=\{0,1\}$, $T=\omega$, $\mu_0$ uniform: $\mu_\theta(1)=\sigma(\theta)$, $I(\theta)=\sigma(\theta)(1-\sigma(\theta))=1/(4\cosh^2(\theta/2))$, and
$$
d(\theta_1,\theta_2)=2\bigl\lvert\arcsin\sqrt{\sigma(\theta_1)}-\arcsin\sqrt{\sigma(\theta_2)}\bigr\rvert\le\pi .
$$
2. **Location family.** $\Omega=\mathbb R$, $\mu_\theta=N(\theta,\sigma^2)$: $I=1/\sigma^2$ and $d=\lvert\theta_1-\theta_2\rvert/\sigma$.

**Theorem 7 (exponential geodesics are not metric geodesics).** The family $\{\mu_\theta\}$ is an $e$-geodesic: it is a straight line in the natural parameter. It is a geodesic of the Levi-Civita connection of the Fisher–Rao metric if and only if $I$ is constant along it.

*Proof.* A curve $\theta(s)$ is a metric geodesic iff $\frac{d}{ds}\bigl(I(\theta)\theta'\bigr)=\tfrac12I'(\theta)\theta'^2$. For $\theta(s)=\theta_0+s$ this reads $I'(\theta_0+s)=\tfrac12I'(\theta_0+s)$, i.e. $I'=0$. For Bernoulli, $I'(\theta)=-\tfrac14\sinh(\theta/2)/\cosh^3(\theta/2)\ne0$ for $\theta\ne0$, so the $e$-geodesic is not a metric geodesic; the metric geodesics are the curves affine in $s=2\arcsin\sqrt{p}$, not in $\theta$. For the Gaussian location family $I$ is constant and the two notions coincide. $\square$

This is the precise content of the standard warning in information geometry: $e$-geodesics are geodesics of the exponential connection $\nabla^{(1)}$, and they coincide with Levi-Civita geodesics only in the flat (constant-information) case.

**Theorem 8 (speed of the Bayes flow, corrected).** Let $\eta=t\theta$ be the natural parameter after $t$ conditionally independent observations with common log-likelihood ratio $\theta$. Then
$$
\frac{ds}{dt}=\theta\sqrt{I(t\theta)},
\qquad
s(t)=\int_0^{t}\theta\sqrt{I(u\theta)}\,du .
$$
Consequently the speed is **not** constant unless $I$ is constant; for Bernoulli with $\theta>0$,
$$
s(t)=2\arcsin\sqrt{\sigma(t\theta)}-2\arcsin\sqrt{\sigma(0)}\ \longrightarrow\ \frac{\pi}{2},
$$
the total Fisher–Rao distance from $\mu_0$ is bounded by the diameter of the binary simplex, and the per-observation increment $s(t+1)-s(t)=\int_t^{t+1}\theta\sqrt{\sigma(u\theta)(1-\sigma(u\theta))}\,\mathrm du$ satisfies $\sqrt{\sigma(u\theta)(1-\sigma(u\theta))}=e^{-u\theta/2}(1+o(1))$, so it decays geometrically with asymptotic ratio $e^{-\theta/2}$.

*Proof.* $\mu_t=\mu_{t\theta}$ because the likelihood of $t$ observations is $\exp(\eta T)$ with $\eta=\sum_k\theta_k=t\theta$; the speed of a curve in a metric is $\sqrt{g}\,\lvert\mathrm d\eta/\mathrm d t\rvert$. The Bernoulli evaluation is $2\arcsin\sqrt p$ as arc length. $\square$

So "the belief travels along an exponential family at constant speed" is false twice over: the speed is $\theta\sqrt{I(\eta)}$, and along the deterministic ray the movement decays rather than staying constant. The *statistical* statement that does hold is different: under i.i.d. sampling from a true $\theta^\star$, the posterior concentrates so that the Fisher–Rao distance from $\theta^\star$ is $\Theta(t^{-1/2})$ (local asymptotic normality: the posterior is asymptotically $N(\theta^\star,(tI(\theta^\star))^{-1})$ in the natural coordinate, and $d\approx\sqrt{I}\cdot\lvert\Delta\theta\rvert$). The two statements describe different objects — a deterministic ray of the family versus the random posterior under a true parameter — and the previous text ran them together.

## 6. Aligning the text with `Covariance.lean`

What the module proves, exactly:

| Lean name | Statement |
| --- | --- |
| `tilted_expectation` | $\mathbb E^{\text{tilt}}_\varepsilon[g]=\mathbb E_0[g]+\varepsilon\mathbb E_0[gT]$ |
| `tilted_mass` | $m_\varepsilon=1+\varepsilon\mathbb E_0[T]$ |
| `tilted_sensitivity` | $\mathbb E^{\text{tilt}}_\varepsilon[g]-m_\varepsilon\mathbb E_0[g]=\varepsilon\operatorname{Cov}_0(g,T)$ |
| `tilted_score_shift` | $\mathbb E^{\text{tilt}}_\varepsilon[T]-m_\varepsilon\mathbb E_0[T]=\varepsilon\operatorname{Var}_0(T)$ |

These are Theorem 2 (unnormalised), its $g=T$ case, and nothing else. In particular the module does **not** prove Theorems 1, 4, 5, 7 or 8; the previous audit's "yes (exact tilt)" is accurate only for §2, and the monograph's coverage table now says so.

## 7. Heavy tails: a boundary singularity, not a collapse

Take $\Omega=\mathbb N$, $T(k)=k$, $\mu_0(k)\propto k^{-2}$.

**Theorem 9 (the exact domain and the divergence).** $Z(\theta)<\infty$ iff $\theta\le0$. At $\theta=0$, $\mathbb E_0[T]=\sum_k k^{-1}\big/\zeta(2)=\infty$ and $I(0)=\infty$; for every $\theta<0$, $\mathbb E_\theta[T^2]<\infty$ and the family is a regular exponential family.

*Proof.* $k^{-2}e^{\theta k}\to\infty$ for $\theta>0$; for $\theta<0$ the sum converges and all moments are finite. At $\theta=0$ the series $\sum_kk^{-1}$ diverges. $\square$

Hence:

1. The parameter domain is $(-\infty,0]$, and the geometry on $(-\infty,0)$ is perfectly regular — the previous text's "no local information geometry at all" is false.
2. The distance from any interior $\theta$ to the boundary $\theta=0$ is infinite, because $\int_\theta^0\sqrt{I(u)}\,\mathrm du=\infty$; the family is geodesically incomplete at the boundary, which is the correct statement of the singularity.
3. Cramér–Rao at $\theta=0$ is vacuous ($I=\infty$), which is the standard statement that no unbiased estimator with finite variance exists there, not a statement that "every observation is infinitely informative".
4. Theorem 6 still applies and gives a finite, correct bound, because it uses TV distance and not the information.

## 8. The Figgie valuation

Take $g(D)=U_i(D,K_T)$ at a fixed final inventory and $T$ a public statistic (quoted goal count, observed suit count).

1. $dV/d\theta=\operatorname{Cov}_\theta(U_i,T)$: the valuation responds to evidence exactly through its covariance with the statistic, so §2's exact tilt identity prices a small change of evidence in closed form.
2. By Theorem 5 the maximal response for given information is $\sqrt{I\operatorname{Var}(U_i)}$, attained only for payoffs affine in $T$. The settlement payoff is piecewise linear in the deck with jumps at bonus boundaries, so $U_i$ is affine in $T$ only inside a [chamber](PolyhedralStrategy.md), and the bound is attained nowhere across a bonus boundary.
3. Theorem 6 prices a *seat's* inference: with two candidate decks at TV distance $\delta$ no estimator of the goal count from $t$ public quotes has sup-risk below $\tfrac18(1-\delta)$ in squared units — a statement about all estimators, with the constant displayed.
4. The three informations of §3 must be reported separately in any claim about "the value of information": the sensitivity is a derivative, the option value is an expectation of a positive part, and the rent requires a counterparty.

[Amari and Nagaoka, Methods of Information Geometry](https://doi.org/10.1090/mmono/191) · [Le Cam, Convergence of estimates under dimensionality restrictions](https://doi.org/10.1214/aos/1176342502) · [Chentsov, Statistical Decision Rules and Optimal Inference](https://doi.org/10.1090/mmono/053).
