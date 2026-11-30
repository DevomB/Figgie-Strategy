# Figgie strategy from first principles

Figgie is a market for state-contingent claims with a contest for the largest position. A goal card pays \$10 on its own. Its remaining value comes from what the transfer does to the race for the bonus. Both the identity of the seller and the seller's willingness to trade can change the price a buyer should pay.

The practical policy is to infer the deck and the live positions jointly, value each transfer against its named counterparty, and reserve a premium for sequences of trades that can actually reach a useful position. The equilibrium analysis gives two exact results. Universal waiting is a Nash equilibrium of the ordinary trading game. A restricted last-quote game has a separating equilibrium with trade, and its price shows how an apparently profitable offer becomes a bad buy once seller selection is accounted for.

The [strategy by position and table size](Regimes.md) develops the leader-gap rules, provides a census of four- and five-seat openings, and derives what changes in a two-player variant.

The [strategy playbook](Strategy.md) groups the decisions by when to use them, with links to the [opening benchmarks](Benchmarks.md) and [two-trade puzzle](Sequences.md).

The [unified mathematical strategy](OptimalStrategy.md) derives how those decisions fit into one conditional optimization problem and identifies what can be solved exactly in each regime.

The [research note on quote resets](Research.md) develops continuous-time models of delaying a rival fill and buying information from fresh order flow.

The [public-belief models](CommonInformation.md) derive sequential incentives over two trade windows. [Inventory conditioning](InventoryConditioning.md) and [selective probing](PartialIdentification.md) give exact strategy inputs when quotes restrict or only partly identify the joint holdings.

## Rules and objective

Let $n\in\{4,5\}$ and $m=40/n$. Write the suits in order $S,C,H,D$, with same-color pairs $S,C$ and $H,D$. A deck type $d$ specifies a 12-card suit and a distinct 8-card suit. Assume a uniform draw among these 12 types and a uniform assignment of the 40 labeled cards to equal hands. Players start with \$350 and ante \$50 at four seats or \$40 at five. The public sources give conflicting Standard durations. Timed examples below state their own horizons. Treat exact fractional bonus shares as chips. The objective is expected net chips in one round, with cash feasibility imposed where the model requires it. A session objective such as probability of finishing first requires the bankroll vector and remaining rounds in the state. [Supplied rules](RULES.md).

Let $g(d)$ be the mate of the 12-card suit, $G=d_{g(d)}$, and $B(G)=200-10G$. If $k_i$ is seat $i$'s final goal count, its share and gross payout are
$$
T=\max_j k_j,\qquad
F_i(k)=\frac{\mathbf 1\{k_i=T\}}{\#\{j:k_j=T\}},\qquad
P_i(k;G)=10k_i+B(G)F_i(k).
$$
Net profit is $P_i$ plus receipts minus payments minus $200/n$. The goal counts sum to $G$, the shares sum to one, and every cash payment has two opposite entries. Thus the sum of net profits is zero on every completed round. Before the deal, each seat's expected net profit with universal waiting is zero by exchangeability. A particular hand can have a substantially higher or lower settlement value.[^payoff]

## Foundations by topic

<a name="the-opening-posterior"></a>
<a name="evidence-during-trading"></a>
<a name="what-the-ledger-proves"></a>
<a name="what-actions-suggest"></a>
<a name="sensitivity-to-seller-behavior"></a>

- [Deck inference and the trading ledger](research/foundations/Inference.md#the-opening-posterior)

<a name="pricing-cards-and-positions"></a>
<a name="the-final-transfer"></a>
<a name="who-funds-the-gains-from-trade"></a>
<a name="exact-opening-examples"></a>
<a name="complementarity-and-continuation"></a>

- [Pricing cards, positions and trade bundles](research/foundations/Valuation.md#pricing-cards-and-positions)

<a name="equilibrium-of-a-last-quote"></a>
<a name="the-buyer-names-the-price"></a>
<a name="game-theory-of-the-full-table"></a>
<a name="a-nash-equilibrium-with-universal-waiting"></a>
<a name="a-finite-model-for-active-play"></a>

- [Last-quote and full-table game theory](research/foundations/Equilibria.md#equilibrium-of-a-last-quote)

## A decision procedure for play

Track the [trade ledger](research/foundations/Inference.md#what-the-ledger-proves) and update the joint distribution of the deck and holdings. Use the [strategy playbook](Strategy.md) to find the decision rule for an immediate take, a quote you post, or a plan with later fills. Each rule names the information it uses and the alternative it prices against.

## Proof notes and mathematical background

The deck and ledger calculations use multivariate hypergeometric sampling and generating functions. Together they show why initial rival counts for one suit are easy to marginalize and why revealed transfers in several suits couple the calculation across columns.

The majority bonus connects the trade problem to discrete optimization. The bundle example is a concrete failure of a diminishing-returns assumption. The last-quote example connects the same payoff to information economics by showing that a seller’s opportunity cost and the buyer’s value depend on a common hidden state. Extensive-form game theory combines the two by making both the payoff from a transfer and the belief induced by the quote part of a single strategic model.

The Lean project uses Lean 4.31.0 and the standard library. Run `lake build` from the repository root. The proof notes distinguish kernel-checked theorems, numerical evaluations, and derivations in the text. [Lean umbrella module](proofs/Figgie.lean) · [Module map](Strategy.md#lean-modules).

[^payoff]: Lean proves the exact pot identity for any nonempty count vector in [pot_conservation](proofs/Figgie/Settlement.lean#L101) and conserves the buyer's and seller's combined cash in [cash_conservation](proofs/Figgie/Settlement.lean#L114). Exchangeability plus conservation gives the pre-deal zero expectation in the text.
