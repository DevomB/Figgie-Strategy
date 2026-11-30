# What order flow can identify in Figgie

[Canonical parameters, admissibility and settlement](Figgie.md).

Two quote streams can be individually useless for pricing a trade and jointly reveal the right decision. The same construction shows why worst-case strategies must specify whether an unknown opponent type persists through the round. A persistent model can leave positive guaranteed trade surplus, whereas choosing a fresh worst case after each observation can eliminate it.

The corresponding playbook entries cover [paying for information](strategies/information.md) and [choosing a policy across opponent models](strategies/robust-play.md).

The [finite marginal theorem](PartialIdentification.md) gives sharp payoff intervals and optimal robust probing policies.

## A general criterion for a useful observation design

Let $K_{o,w}$ be the probability of observing record $o$ in world $w$ under a fixed observation design. Let $\pi$ be the unknown vector of world weights. The law identifiable from an unlimited log of such records is $K\pi$. For a vector of world-specific dollar margins $v$, ask whether $v^\top\pi$ is determined by that law for every possible $\pi$ on the modeled support.

The exact condition is that $v$ lies in the row span of $K$. If $v=K^\top b$, then $v^\top\pi=b^\top K\pi$. Otherwise some $d\in\ker K$ has $v^\top d\ne0$. The columns of $K$ sum to one, so $\sum_w d_w=0$. Starting with a strictly positive baseline distribution $\pi_0$, choose $\epsilon>0$ small enough that $\pi_0\pm\epsilon d$ both remain valid distributions. They have the same observed law and different expected margins. This proves necessity as well as sufficiency. For a specified observed mark, the posterior margin has numerator given by the worldwise product of the mark likelihood and $v$, and denominator given by the observed mark probability. If the denominator is positive, apply the criterion to that numerator.[^projection]


**Decision identification.** Even if the expected margin is not point-identified, the sign is identified whenever its [sharp payoff interval](PartialIdentification.md#sharp-payoff-bounds-and-identification) lies strictly on one side of zero. More generally, differing parameter values with the same distribution of observations obstruct any estimator from guaranteeing their respective strictly optimal actions. An adaptive observation design made of kernels $K_a$ whose laws agree at two parameter values preserves that indistinguishability by conditioning on each common history and updating recursively. A stacked family of fixed experiments identifies the payoff on the full simplex precisely when its concatenated row span contains the payoff vector.


## Two marginals hide the pivotal event

Consider a five-player terminal market. The goal suit is known to have eight cards. A focal buyer holds two and seller A holds one. A offers a goal card at a precommitted price. A sale costs A \$10 in all four possible worlds, so A can profitably honor any ask used below. B and C each produce a visible marker quote if they hold at least one goal card. The marker is a scripted, nonexecuting quote. The two bits $U,V$ record its presence from B and C, respectively. The final trading opportunity is the same whether the marker details are shown or withheld.

| Bits $(U,V)$ | Goal counts in buyer, A, B, C, D order | Gross value to buy from A |
| --- | --- | ---: |
| $(0,0)$ | $(2,1,0,0,5)$ | $r$ |
| $(0,1)$ | $(2,1,0,2,3)$ | $r+B/2$ |
| $(1,0)$ | $(2,1,2,0,3)$ | $r+B/2$ |
| $(1,1)$ | $(2,1,1,4,0)$ | $r$ |

The four rows are feasible with a common full focal hand. In the two mismatch rows the purchase creates a two-way tie and gains half the \$120 bonus. In the other rows the buyer stays behind. The goal is already known. The economically relevant event is the disagreement of the two markers.[^positions]

Suppose the unknown conditional distribution over these positions has both marker probabilities equal to one half. The marginal constraints give precisely the one-parameter family
$$
p_{00}=p_{11}=(1-\theta)/2,\qquad
p_{01}=p_{10}=\theta/2,\qquad 0\le\theta\le1.
$$
Here $\theta$ is the chance of a pivotal buy. The family puts its probability mass on feasible allocations. The parameter represents the unknown dependence between the two cues after conditioning on the available quote.


For any $r<p<r+B/2$, let $a=r+B/2-p>0$, $b=p-r>0$. Posterior margin is $a\theta-b(1-\theta)$. The exact take threshold $\theta_*=b/(a+b)$ lies in the interior, yet all $\theta$'s have identical marginal record laws. No adaptive recording of a single marker per independent round can distinguish parameters on opposite sides. Joined records identify $\theta$ as mismatch frequency. At a known $\theta$, each marker alone is independent of the payoff class. Seeing both gives value $a\theta-(a\theta-b(1-\theta))_+=\min(a\theta,b(1-\theta))$, zero at the extremes and maximal at $\theta_*$. The general [interaction identity](InformationSynergy.md) gives the same conclusion. [^weights] [^paired]

For $k$ independent joined records, the mismatch frequency estimator has variance $\theta(1-\theta)/k$. A plug-in take decision makes an error only when its estimation error is at least $|\theta-\theta_*|$, so for $\theta\ne\theta_*$ the error probability is at most $\min\{1,\theta(1-\theta)/(k(\theta-\theta_*)^2)\}$. This follows from Markov's inequality on squared estimation error. [^sample]

## Robust strategies when the opponent type persists


Use an ask in the interval above and write $a,b>0$ for the mismatch gain and matching loss. Let the free bit $U$ be fair, and let two possible persistent models fix $V=0$ or $V=1$, respectively. The buyer can buy directly or pay $c\ge0$ to observe $V$ before the final choice. When feasibility and quote terms are preserved, the exact worst-case value is
$$
\max\{0,(a-b)/2,a/2-c\}.
$$
Always passing, always taking and probing then taking on mismatch attain the three values under either model. An equal mixture of the models upper-bounds any guarantee. Under that mixture $U$ gives no payoff information, so the three Bayes alternatives attain exactly the three listed values. This is a saddle certificate of the [finite robust policy theorem](PartialIdentification.md#joint-robust-policy-with-arbitrary-finite-signals). The strict probe cap is $\min(a,b)/2$ and the fixed-model oracle value is $a/2$. [^robust]

If nature instead picks $V$ after seeing $U$, it can force $V=U$ in every branch. The guarantee drops to zero for any nonnegative fee. Such a branchwise choice creates a law impossible under a single model selected before $U$. A robust recursion that minimizes after every history needs a recombination assumption, or a state that preserves the coupling of model choices. [^rectangular]


[^positions]: [joint_cue_value and joint_cue_seller_cost](proofs/Figgie/Identification.lean) prove the transfer values and seller costs in all four positions.
[^weights]: [fair_cues_force_joint_weights](proofs/Figgie/Identification.lean) proves the four probabilities from the marginal and disagreement constraints. [joint_cue_margin](proofs/Figgie/Identification.lean) checks the implied margin at any price.
[^paired]: The joint rule takes exactly the disagreement cases. [paired_cue_value](proofs/Figgie/Identification.lean) proves the incremental-value formula on both sides of the cutoff.
[^projection]: The row span is the orthogonal complement of the nullspace in the finite-dimensional Euclidean inner product. Restrict the columns to worlds with feasible support before applying the criterion.
[^sample]: The mismatch indicators are independent Bernoulli draws under the model. Their average has the stated variance; the squared estimation error is nonnegative and at least $(\theta-1/2)^2$ on a wrong-side decision.
[^robust]: [Robustness](proofs/Figgie/Robustness.lean) proves the bound for arbitrary mixtures after each observation, with separate probabilities of probing and taking. It verifies that the always-take and always-probe policies attain their claimed values under both fixed types.
[^rectangular]: The branchwise ambiguity replaces a single initial choice with two conditional choices. [rectangular_counterexample](proofs/Figgie/Robustness.lean) checks that no chosen probing or taking probabilities can give a positive branch value in the losing world.
