# Signal or protect private information

[Canonical parameters, admissibility and settlement](../Figgie.md).

**Use when** your action changes the other side’s beliefs and can change their willingness to trade or the price they demand.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Compare the incentives to send or imitate a signal

As sender, compare the benefit of being believed with the cash cost of the signal and the prices others can demand afterward. For every private type, check whether sending or imitating the signal would pay under the most favorable response. As receiver, update using those incentives and the route you observed before deciding whether to trade.

## Evidence and boundaries

The [last-quote games](../research/foundations/Equilibria.md#equilibrium-of-a-last-quote) show how the party naming the price changes who trades and who captures surplus. The [paid-reset classification](../AlgebraicEquilibria.md) compares the fee to type-specific execution gains and the buyer's posterior cutoff. For arbitrary finite messages apply the [support tests](../research/foundations/Equilibria.md#equilibrium-of-a-last-quote). [Signaling proofs](../proofs/Figgie/Signaling.lean).

Public information can also help a seller reprice. In the [shared-posterior monopoly example](../research/resets/Probe.md#let-the-seller-consent-in-every-world), an integer price chosen after the signal leaves at most one tick of buyer surplus.
