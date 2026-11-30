# Reset defense after passing in the two-trade position

Use the same positions and price menu as the [two-trade derivation](../../Sequences.md). This extension values clearing a rival's live bid.

## Value a reset that protects the lead

Consider a different terminal race with eight goal cards and counts $(3,2,2,1)$. You lead outright. A two-card rival will buy a card from the other two-card rival with probability $r$ if you pass. This changes the counts to $(3,3,1,1)$ and costs you \$60 of bonus. If you take an executable standing offer first, the reset cancels the competing bid, leaving no time to repost.

Buying the one-card rival's goal card adds \$10 and preserves your sole lead, so your cap including prevention is
$$
10+60r .
$$
Taking an unrelated non-goal offer changes no settlement value directly, yet the reset still prevents the rival trade. Its cap is $60r$ under the same race and timing assumptions. At $r=1/2$ these caps are \$40 and \$30. The extra value comes from what would happen after **passing**. If competitors can repost and execute anyway, recompute both branch probabilities.[^reset]

[^reset]: [reset_defense_values](../../proofs/Figgie/Sequence.lean) checks the \$60 lost from the rival fill and the \$10 face leg of the reset buy. Conditioning on the pass branch gives the direct cap.
