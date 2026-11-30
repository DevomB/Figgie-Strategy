# Quote resets as control and information in Figgie

A Figgie execution cancels every quote across all four suits. A player can therefore change the book by trading a card with zero settlement value. There are two payoffs to measure. Removing a standing order can delay a rival trade. The order flow after the reset can also reveal information that changes a later decision.

The supplied research brief points to both effects. The notes below isolate them in continuous-time models with fixed opponent response laws. The first has an optimal reset time strictly between the opening and settlement. The second has a paid experiment that is profitable when you see the exact quote time and unprofitable when you see only whether a quote arrived. Both use legal Figgie positions and a non-goal reset purchase. [Supplied rules](RULES.md) · [Earlier finite-window reset example](research/positions/SequenceDefense.md#value-a-reset-that-protects-the-lead).

The follow-on studies derive a [strategic signaling equilibrium](StrategicSignals.md), show [what marginal order flow can identify and how persistent opponent types change robust value](MarketInference.md), and construct a [disconnected inventory posterior](InventorySampling.md).

The [defensive reset](strategies/defensive-resets.md) and [information acquisition](strategies/information.md) pages give the two corresponding decision rules.

<a name="treat-waiting-as-an-observation"></a>
<a name="write-the-reset-as-a-stopping-problem"></a>

- [Quote arrivals, silence and impulse control](research/resets/Filtering.md#treat-waiting-as-an-observation)

<a name="a-reset-that-delays-a-rival-fill"></a>
<a name="require-a-repost-and-then-a-fill"></a>

- [Using a quote reset to delay a rival fill](research/resets/Defense.md#a-reset-that-delays-a-rival-fill)

<a name="a-reset-that-buys-information"></a>
<a name="charge-for-revealing-the-probe"></a>
<a name="let-the-seller-consent-in-every-world"></a>

- [Using a quote reset to buy information](research/resets/Probe.md#a-reset-that-buys-information)

<a name="inference-from-the-duration-of-each-book-state"></a>

- [Inference from the duration of each book state](research/resets/Filtering.md#inference-from-the-duration-of-each-book-state)
