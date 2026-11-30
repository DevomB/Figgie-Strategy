# Public beliefs and two-window trading

A first seller's consent prices the whole continuation the sale induces. The public filter and deviation test below apply to the [canonical model](Figgie.md). Two reduced protocols exhibit how outsider bonus loss and downstream pricing change consent.


## Public filter and strategic sufficiency

Let $\pi_t$ be the conditional law of $(Z_t,\zeta_{1t},\ldots,\zeta_{nt})$ given $\mathcal F_t^0$, where $Z_t$ contains the hidden canonical state and $\zeta_{it}$ is player $i$'s retained private state. For a public context $s_t$, a prescription profile $\gamma_t$ draws actions from $\gamma_{it}(\cdot\mid s_t,\zeta_{it})$ independently conditional on the underlying state, with any coordinating randomness included in the public context. Define the joint kernel $L_t(w',o\mid w,\gamma_t)$ by summing the canonical transition and observation probabilities over those actions. The public observation $o$ may include quotes, executions and resets.
$$
 \pi_{t+1}(w')=
 \frac{\sum_w\pi_t(w)L_t(w',o\mid w,\gamma_t)}
 {\sum_{v,w}\pi_t(w)L_t(v,o\mid w,\gamma_t)} .
$$
This is Bayes' rule at positive mass and permits any number of players, correlated private states and sequential or simultaneous stages. At zero mass use beliefs consistent with the chosen refinement. Each player further conditions on their private state, including unshared observations. A focal intervention is an action in the controlled transition; the public observer uses its modeled prescription to learn from it.

**Deviation sufficiency.** Fix an assessment and history compression. At any two histories with the same compressed public/private state, require identical feasible actions, current conditional payoff for each unilateral action and conditional next-summary law under the prescribed rivals. Check this at histories reached by a unilateral deviation as well as on path, and match terminal payoff. Backward induction gives an unrestricted best response in summary form, because every action's recursively computed value agrees across histories in the same class. Conversely, differing next-summary probabilities change the value of some bounded indicator continuation. The required criterion concerns controlled transitions; equality of public belief vectors alone is insufficient.

For a finite perfect-recall game the assessment is sequentially rational if at every information set the supported actions maximize their expected one-step reward plus prescribed continuation value under the assessment. This follows from backward induction or the one-shot deviation principle. If the controlled summary criterion holds, compute these conditional action values using its public Bayes step and each private conditional law. The joint consistency condition still requires one profile of completely mixed perturbations. In particular a deviator does not recompute rivals' future prescriptions under an alternate announced law unless the mechanism actually discloses that law. Such a recursion characterizes equilibria within a summary whenever its hypotheses hold. Arbitrary games can require the full histories. [Common information and dependent types](https://arxiv.org/abs/1510.07001) · [Sequential consistency](EquilibriumRefinements.md).


## Best-response bounds

For a fixed opponent profile, let $f(s)$ be the sum of terminal payoffs associated with the deviator's sequence $s$, weighted by the chance and opponent probabilities along those histories. The deviator controls its own action, so its strategy weights enter separately as realization weights. An information set $I$ retains the public history and the player's private observations. Let $s_I$ denote its parent sequence.

For each sequence $s$ define
$$
D(s)=f(s)+\sum_{I:s_I=s}y_I,\qquad y_I=\max_a D(s_I+(I,a)).
$$
All terms can be defined from the leaves backward. If $s=s_I+(I,a)$, the inequality $y_I\ge D(s)$ bounds the payoff and descendant dual terms of that sequence. The root inequality uses $D(\varnothing)$. Multiply the inequalities by any feasible realization weights and add. Flow conservation cancels the terms indexed by information sets, leaving a best-response upper bound of $D(\varnothing)$. Choosing a maximizing action at each information set makes this bound tight. [Sequence-form reference](https://ai.stanford.edu/~koller/Papers/Koller%2Bal%3AGEB96.pdf).

The belief description gives the same recursion in probability terms. Condition on opponents' observed actions using their prescriptions. At one's own turn, condition on one's private information and optimize over the available actions. Giving the deviator the hidden world can only increase their optimum, provided opponents continue responding to their original observations. This gives an information-relaxation bound. A public posterior is sufficient only if the proposed state also determines the subsequent prescriptions and transitions. [Common-information framework](https://arxiv.org/abs/1510.07001).


## Reduced windows and exact deviations
<a id="the-reduced-protocols"></a>
<a id="g1-exact-deviations"></a>

The examples use the official settlement and a prescribed sequence of named seller offers and buyer decisions. Quotes expire between windows and fills clear the book. In **G1** there is one window and the two types in the [last-quote theorem](research/foundations/Equilibria.md#the-buyer-names-the-price). In **G2** seller A may offer first and seller B second regardless of the first outcome. Spectators keep their cards; cash feasibility is part of each price menu.

In G1 let $L,H$ have costs $W_L<W_H$ and buyer values $V_L<V_H$. At a price $p$ with $V_L<p<W_H$ and pooled cap above $p$, a pooling profile that both sells and buys has high-type seller deviation gain $\pi_H(W_H-p)$ when no higher ask is accepted and the low type covers its cost. A profile where only $L$ offers at $p$ and that offer fills instead leaves the buyer a gain $\pi_L(p-V_L)$ from refusing. Lower accepted prices cannot help either seller. These gains use the given buyer action at the quoted price and at all alternatives. The buyer knows the seller type at the separating quote. Only the private posterior and the selected margins enter the deviation calculation.

At any fixed goal-row model, the prior weight for a row $z$ after fixing the buyer's hand is $\prod_{j\ne i}\binom{h_j}{z_j}$ times the announcement likelihood. Permuting goal holdings between rivals gives equal weights only when their binomial products agree, in particular for equal capacities. The examples below can instead use arbitrary prior weights and the thresholds they exhibit.



## The G2 continuation externality

Compare the first seller's payout under the entire continuation after its sale and after its pass. The [coalition identity](CoalitionExternalities.md) still applies to a common realized pair of terminal outcomes. A private seller values the difference under their own conditional law. Suppose its first sale loses face value $r$ and a later fill after that sale removes an expected share $d_A$ that would be retained after passing. Then the reservation floor is $r+B d_A$ at fixed bonus and no other cash flows. In the official witness $(1,4,2,1)$, a sale from A alone leaves A with a sole lead at three, but a subsequent buy from B ties A. Thus $d_A=1/2$ when the second fill follows the first and never follows passing. A first price in $(r,r+B/2)$ looks acceptable from the immediate loss and fails the continuation comparison. This conclusion holds over the corresponding branchwise settlement inequalities and does not require a specific bonus or price.

## Two trades with an outsider bearing the bonus loss

Suppose the first purchase adds face $r$ to the buyer and costs A exactly $r$ over the eventual continuation. The final purchase, following a first fill, has posterior buyer cap $V_2$ and constant seller floor $W_2$, both under the common-belief assessment. Suppose without the first fill no final price is both executable by the buyer and profitable for seller B. With a finite final grid and strict acceptance, B selects the highest feasible ask $p_2<V_2$ that strictly exceeds $W_2$, if there is one. If no such price exists, its continuation contributes zero. With an accepted final price let $e=V_2-p_2>0$. The first buyer cap is $r+e$, the seller chooses its largest allowed $p_1<r+e$ if $p_1>r$, and a strictly beneficial active path exists exactly when both menu tests hold. If B reprices to within one tick of $V_2$, the residual surplus is at most one tick and may fall below the first menu's smallest acceptable markup. The inequalities supply the sequence switch under grid enlargement, even though either menu separately allows a profitable downstream trade.

If every world has the same feasible menus, a type-independent prescription with type-independent trembles leaves the prior unchanged after any public history. When A's cost and B's cost are invariant across types, the pointwise seller comparisons above are also optimal privately. Buyer optimization and these beliefs then verify sequential equilibrium in this reduced game. For an official witness use rows $(1,2,2,3)$ and $(1,1,1,5)$: neither seller holds a bonus share along an allowed path and the expected final cap following the first buy is $V_2=r+qB/2$ at favorable posterior $q$. The first cap can therefore finance markups totaling strictly less than $qB/2$. In the broader protocol when prices themselves reveal types, use the [public filter and private incentives](#public-filter-and-strategic-sufficiency).


## When the belief vector is insufficient

A compressed public state suffices if it determines terminal payoffs, private menus, opponent prescriptions, and the distribution of subsequent compressed states given actions. Backward induction then makes value a function of that key.

For a counterexample, return to $(1,4,2,1)$ and $(1,2,1,4)$. A chooses 12 or 20 with equal probability in each world, and the buyer passes in either case. Let B's fixed law be to offer at 8 following a declined 12 and pass following a declined 20. When B acts the posterior, cash, inventories, book and window are the same. The buyer's settlement value of a lone purchase from B is ten in both worlds. Thus the declined 12 creates two chips of continuation value relative to standing pat, while the declined 20 creates zero. A key dropping the past quote cannot recover those values. This is a counterexample for a best response against history-dependent prescriptions, with B willing to sell below cost.
