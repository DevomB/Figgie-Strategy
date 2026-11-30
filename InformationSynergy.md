# Information synergy measured in dollars

[Canonical parameters, admissibility and settlement](Figgie.md).

Let $X$ be the net payoff of an executable named trade. All expectations below may be conditional on a fixed focal information event with positive probability. For any set of observations $D$, write $m_D=\mathbb E[X\mid D]$ and
$$
V(D)=\mathbb E[(m_D)_+]-(\mathbb E X)_+.
$$
This is the improvement in optimal take-or-pass value due to observation. The observations do not alter the trade menu, and may be correlated with each other. The expression measures decision value at the specified price. A change to price can change the sign of synergy even under the same experiment. [Chen and Waggoner, Informational Substitutes](https://arxiv.org/abs/1703.08636).

Define the interaction of two observations $U,V$ as $I=V(U,V)-V(U)-V(V)$. Then
$$
I=\tfrac12\left(\mathbb E|m_{UV}|-\mathbb E|m_U|-\mathbb E|m_V|+|\mathbb E X|\right).
$$
It follows immediately from the positive-part identity. In particular,
$$
-\min\{V(U),V(V)\}\le I\le
\mathbb E[X_+]-(\mathbb E X)_+-V(U)-V(V).
$$
The lower bound uses monotonicity under refinement. The upper bound uses the full-state decision, which weakly dominates every signal. At zero current margin, one signal has zero value iff its conditional expected margins vanish almost surely. Away from zero, use the sign condition in [Martingales](Martingales.md#exact-value-of-refinement).

Under a fair product model, Fourier expansion identifies which orders of interaction carry dollar value and which survive observation noise. A legal five-seat quote experiment realizes a pure third-order interaction. [Fourier theorem](research/signals/FourierSignals.md) · [Three-mark Figgie example](research/signals/ParityPosition.md).


## Bounds on economic value and leakage

For any finite unchanged action menu, let $R=\sup_a(\sup_w f_a(w)-\inf_w f_a(w))$, using the payoff in the canonical settlement comparison. Let $q_o$ be the posterior on $w$ after observing $o$, and $q$ the prior given the currently held information. The value of the signal lies in
$$
 0\le \mathbb E[\max_a q_o\cdot f_a]-\max_a q\cdot f_a
 \le R\,\mathbb E[\operatorname{TV}(q_o,q)]
 \le R\sqrt{I(W;O)/2}.
$$
Indeed the maximum is convex in belief, and each action expectation changes by at most $R\operatorname{TV}$. Pinsker's inequality and concavity of the square root give the last bound with logs in nats. The mutual information here includes the distribution of rival inventories and strategies. A signal can carry no bits about the deck or goal and still cross a pivotal trade threshold. Coarsening cannot raise the optimal value for the fixed action set, and a perfect refinement has no strict value when one old optimizer remains optimal almost surely. [Adaptive decisions and information-usage bounds](https://proceedings.mlr.press/v51/russo16.html) · [Martingale equality criterion](Martingales.md#exact-value-of-refinement).

For a realized quote whose likelihood on prior support has positive ratio at most $\kappa>1$, scale it to $1\le l\le\kappa$. Put $z=\mathbb E_q l$ and $a=\kappa\log\kappa/(\kappa-1)$. The conditional leakage satisfies
$$
D_{\rm KL}(q_o\|q)=z^{-1}\mathbb E_q[l\log l]-\log z
 \le a(1-1/z)-\log z\le a-1-\log a.
$$
The first inequality is the secant bound on the convex function $l\log l$. The second follows by differentiating in $z\in[1,\kappa]$, with unique maximum at $z=a$. Choose a prior with two likelihood levels, whose mean is $a$, to attain the bound for that observation. For $\kappa=1$ the posterior equals the prior. In a sequential record the expected leakage obeys the mutual-information chain rule conditional on the preceding public history; add the bounds only for steps at which the ratio premise holds for the conditional channel. Zeros can invalidate a finite distortion bound. [Likelihood ratio decision bounds](research/foundations/Inference.md#sensitivity-to-seller-behavior).

## Both directions occur in legal goal rows

In the [legal parity witness](MarketInference.md#two-marginals-hide-the-pivotal-event), let $a,b>0$ be the gain and loss at the ask and let $\theta\in(0,1)$ be the chance of mismatch. Each fair coordinate is individually independent of the payoff class. Their joint value is $\min(a\theta,b(1-\theta))>0$, so the interaction is strictly positive. If instead two reports each reveal the same payoff class, each alone achieves that value and jointly they add no more, yielding strictly negative interaction of the same magnitude. These two information designs for the same set of feasible settlement payoffs rule out a universal submodularity or supermodularity assumption.

If observing $U$ costs $c_U$ and $V$ costs $c_V$, simultaneous acquisition of the pair beats every fixed one-step choice iff
$$
V(U,V)-c_U-c_V > \max\{0,V(U)-c_U,V(V)-c_V\}.
$$
Sequential purchasing can do better when the second signal matters only after specific results. With $U$ already observed, the exact willingness to pay for $V$ is $\mathbb E[(m_{UV})_+\mid U]-(m_U)_+$, so compare that branch's value to its cost. A deadline, forced execution, or adverse response to public acquisition changes the underlying action problem.
