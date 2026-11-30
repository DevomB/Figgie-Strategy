# Pay for information that changes a later action

**Use when** a quote, probe, or reset can change the evidence available before a later decision.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Price the improvement in decisions

Identify the later decision and the beliefs that would change it. Compare the evidence you can obtain by actively probing with the evidence you can observe by waiting. Include the fee, lost opportunities, and repricing risk.

If several observable quotes have joint margins $D_y$, responding separately earns $\sum_y(D_y)_+$. A policy forced to take all or pass all earns $\bigl(\sum_y D_y\bigr)_+$. The first is at least the second because it can choose either common response and can also avoid just the negative branches. For a costly information-gathering trade, compare the resulting improvement with the cost of obtaining that information and the fill opportunities it changes.[^information]

Silence, the exact quote time, the named counterparty and combinations of marks can all matter. A signal can tell you whether a trade is pivotal even when you already know the goal suit.

## Evidence and boundaries

In the [quote-timing study](../research/resets/Probe.md#let-the-seller-consent-in-every-world), a \$2 probe earns about \$0.494 net in one four-seat case with exact times and loses \$0.44 with only the terminal arrival bit. The [joint-cue example](../MarketInference.md#two-marginals-hide-the-pivotal-event) has zero decision value from either quote alone and up to \$15 from their joint record. Both results use specified response laws. [Order-flow proofs](../proofs/Figgie/OrderFlow.lean) · [Identification proofs](../proofs/Figgie/Identification.lean).

[^information]: The inequality follows by comparing to the feasible single response taken on all quote branches. Lean checks the two-branch [positive-part inequality](../proofs/Figgie/Decision.lean). Induction extends it to a finite number of branches.
