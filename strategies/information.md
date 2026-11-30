# Pay for information that changes a later action

[Canonical parameters, admissibility and settlement](../Figgie.md).

**Use when** a quote, probe, or reset can change the evidence available before a later decision.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Price the improvement in decisions

Identify the later decision and the beliefs that would change it. Compare the evidence you can obtain by actively probing with the evidence you can observe by waiting. Include the fee, lost opportunities, and repricing risk.

If several observable quotes have joint margins $D_y$, responding separately earns $\sum_y(D_y)_+$. A policy forced to take all or pass all earns $\bigl(\sum_y D_y\bigr)_+$. The first is at least the second because it can choose either common response and can also avoid just the negative branches. For a costly information-gathering trade, compare the resulting improvement with the cost of obtaining that information and the fill opportunities it changes.[^information]

Silence, the exact quote time, the named counterparty and combinations of marks can all matter. A signal can tell you whether a trade is pivotal even when you already know the goal suit.

## Evidence and boundaries

The [timing theorem](../research/resets/Probe.md#a-reset-that-buys-information) gives the exact fee cap from a signed gain density and identifies when the arrival bit is insufficient. The [finite marginal theorem](../PartialIdentification.md) gives sharp robust probe values when only frequencies are known. [Order-flow proofs](../proofs/Figgie/OrderFlow.lean).

[^information]: The inequality follows by comparing to the feasible single response taken on all quote branches. Lean checks the two-branch [positive-part inequality](../proofs/Figgie/Decision.lean). Induction extends it to a finite number of branches.
