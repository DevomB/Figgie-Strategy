# Reset defense after passing in the two-trade position

Use the [canonical model](../../Figgie.md). This extension values clearing a rival's live bid.

## Value a reset that protects the lead

Compare the execution and pass counterfactuals at one information state. If a rival fill would cost $L$ and its probabilities are $q_0,q_1$ after pass and reset, respectively, the reset's prevention value is $L(q_0-q_1)$ when the cost of the modeled fill is the same on both paths. Add the direct payoff of the reset trade only if its payoff and this loss decomposition are consistent in both paths. With random or path-dependent losses, use the difference of their two joint expectations. Compare the total to the reset debit. For continuous reset timing, the path probabilities follow the [survival analysis](../resets/Defense.md).

Consider a different terminal race with eight goal cards and counts $(3,2,2,1)$. You lead outright. A two-card rival will buy a card from the other two-card rival with probability $r$ if you pass. This changes the counts to $(3,3,1,1)$ and costs you \$60 of bonus. If you take an executable standing offer first, the reset cancels the competing bid, leaving no time to repost.

Buying the one-card rival's goal card adds \$10 and preserves your sole lead, so your cap including prevention is
$$
10+60r .
$$
Taking an unrelated non-goal offer changes no settlement value directly, yet the reset still prevents the rival trade. Its cap is $60r$ under the same race and timing assumptions. At $r=1/2$ these caps are \$40 and \$30. The extra value comes from what would happen after **passing**. If competitors can repost and execute anyway, recompute both branch probabilities.[^reset]

[^reset]: [reset_defense_values](../../proofs/Figgie/Sequence.lean) checks the \$60 lost from the rival fill and the \$10 face leg of the reset buy. Conditioning on the pass branch gives the direct cap.
