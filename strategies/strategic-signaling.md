# Signal or protect private information

**Use when** your action changes the other side’s beliefs and can change their willingness to trade or the price they demand.

[Playbook](../Strategy.md) · [Figgie rules](../RULES.md).

## Compare the incentives to send or imitate a signal

As sender, compare the benefit of being believed with the cash cost of the signal and the prices others can demand afterward. For every private type, check whether sending or imitating the signal would pay under the most favorable response. As receiver, update using those incentives and the route you observed before deciding whether to trade.

## Evidence and boundaries

The [last-quote games](../research/foundations/Equilibria.md#equilibrium-of-a-last-quote) show how the party naming the price changes who trades and who captures surplus. The [paid-reset equilibrium](../StrategicSignals.md) has a strong seller spend \$30 to make a \$95 offer credible. The weak seller cannot cover the cost even if the buyer takes. The proof characterizes the trading outcome under the protocol's price, fee, and prior conditions. [Signaling proofs](../proofs/Figgie/Signaling.lean).

Public information can also help a seller reprice. In the [shared-posterior monopoly example](../research/resets/Probe.md#let-the-seller-consent-in-every-world), an integer price chosen after the signal leaves at most one tick of buyer surplus.
