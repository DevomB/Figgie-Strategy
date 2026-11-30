# Information synergy measured in dollars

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

## Both directions occur in legal goal rows

In the five-seat parity model, the four equally likely goal rows give named purchase values of \$10 or \$70 according to whether the two binary signals agree or differ. At price \$30, the unconditional margin is \$10, each single signal leaves it unchanged, and the pair yields margins of −\$20 and \$40. The optimally signed conditional gains average \$20, so $V(U)=V(V)=0$ and $I=10$. In contrast, two observations that each reveal the same high/low outcome achieve $V(U)=V(V)=V(U,V)=10$ on that posterior, giving $I=-10$. This represents two reports with identical content, both obtainable in the reduced information model. Thus ordinary information acquisition for a Figgie trade need satisfy neither diminishing nor increasing returns. [Legal rows and equalizing observation likelihoods](MarketInference.md).

If observing $U$ costs $c_U$ and $V$ costs $c_V$, simultaneous acquisition of the pair beats every fixed one-step choice iff
$$
V(U,V)-c_U-c_V > \max\{0,V(U)-c_U,V(V)-c_V\}.
$$
Sequential purchasing can do better when the second signal matters only after specific results. With $U$ already observed, the exact willingness to pay for $V$ is $\mathbb E[(m_{UV})_+\mid U]-(m_U)_+$, so compare that branch's value to its cost. A deadline, forced execution, or adverse response to public acquisition changes the underlying action problem.
