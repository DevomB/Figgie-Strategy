# What order flow can identify in Figgie

Two quote streams can be individually useless for pricing a trade and jointly reveal the right decision. The same construction shows why worst-case strategies must specify whether an unknown opponent type persists through the round. In the worked game, keeping the type fixed gives a guaranteed \$10 without a probe. Allowing the worst case to change after an observation reduces that guarantee to zero.

The corresponding playbook entries cover [paying for information](strategies/information.md) and [choosing a policy across opponent models](strategies/robust-play.md).

The [asymmetric marginal extension](PartialIdentification.md) gives sharp payoffs and an optimal selective probe.

## Two marginals hide the pivotal event

Consider a five-player terminal market. The goal suit is known to have eight cards. A focal buyer holds two and seller A holds one. A offers a goal card at a precommitted price. A sale costs A \$10 in all four possible worlds, so A can profitably honor any ask used below. B and C each produce a visible marker quote if they hold at least one goal card. The marker is a scripted, nonexecuting quote. The two bits $U,V$ record its presence from B and C, respectively. The final trading opportunity is the same whether the marker details are shown or withheld.

| Bits $(U,V)$ | Goal counts in buyer, A, B, C, D order | Gross value to buy from A |
| --- | --- | ---: |
| $(0,0)$ | $(2,1,0,0,5)$ | \$10 |
| $(0,1)$ | $(2,1,0,2,3)$ | \$70 |
| $(1,0)$ | $(2,1,2,0,3)$ | \$70 |
| $(1,1)$ | $(2,1,1,4,0)$ | \$10 |

The four rows are feasible with a common full focal hand. In the two mismatch rows the purchase creates a two-way tie and gains half the \$120 bonus. In the other rows the buyer stays behind. The goal is already known. The economically relevant event is the disagreement of the two markers.[^positions]

Suppose the unknown conditional distribution over these positions has both marker probabilities equal to one half. The marginal constraints give precisely the one-parameter family
$$
p_{00}=p_{11}=(1-\theta)/2,\qquad
p_{01}=p_{10}=\theta/2,\qquad 0\le\theta\le1.
$$
Here $\theta$ is the chance of a pivotal buy. The family puts its probability mass on feasible allocations. The parameter represents the unknown dependence between the two cues after conditioning on the available quote.

A \$40 ask has expected margin $60\theta-30$. For example, at $\theta=1/4$ its EV is $-15$ dollars, and at $\theta=3/4$ its EV is $15$. A log that gives one marker per independent round has exactly the same likelihood for both models and cannot distinguish the two recommendations. This holds even if the analyst chooses which single marker to record based on past rounds. For each history, the next recorded bit still has the same law under both models. Paid outcomes, full revealed holdings, or paired markers can supply the missing evidence.[^weights]

For any fixed $\theta$, either single bit is independent of the payoff class. Seeing just one therefore has zero decision value, even if the prior is known. Seeing both tells you whether to take. At \$40 the latter policy earns $30\theta$ before any information fee, while the prior-optimal policy earns $(60\theta-30)_+$. The difference is
$$
30\min(\theta,1-\theta).
$$
It reaches exactly \$15 when $\theta=1/2$. At that prior, the markers together reveal one bit about whether the transfer is pivotal, with zero marginal information from either marker. Measuring only the predictive power of each order stream individually misses this interaction.[^paired]

## A general criterion for a useful observation design

Let $K_{o,w}$ be the probability of observing record $o$ in world $w$ under a fixed observation design. Let $\pi$ be the unknown vector of world weights. The law identifiable from an unlimited log of such records is $K\pi$. For a vector of world-specific dollar margins $v$, ask whether $v^\top\pi$ is determined by that law for every possible $\pi$ on the modeled support.

The exact condition is that $v$ lies in the row span of $K$. If $v=K^\top b$, then $v^\top\pi=b^\top K\pi$. Otherwise some $d\in\ker K$ has $v^\top d\ne0$. The columns of $K$ sum to one, so $\sum_w d_w=0$. Starting with a strictly positive baseline distribution $\pi_0$, choose $\epsilon>0$ small enough that $\pi_0\pm\epsilon d$ both remain valid distributions. They have the same observed law and different expected margins. This proves necessity as well as sufficiency. For a specified observed mark, the posterior margin has numerator given by the worldwise product of the mark likelihood and $v$, and denominator given by the observed mark probability. If the denominator is positive, apply the criterion to that numerator.[^projection]

For separate B and C logs, the missing contrast in the table is proportional to $(1,-1,-1,1)$, in $(00,01,10,11)$ order. It sums to zero in each marginal row and column. The trade margin has nonzero pairing with it. A joined log, with both markers recorded in the same round, recovers the contrast. An inverse model that fits both marginals perfectly can still miss a \$30 swing in valuation.

With $N$ independent paired records, the estimate $\hat\theta$ is the fraction of mismatches. It has variance $\theta(1-\theta)/N$. If $\theta\ne1/2$, a trade decision using the \$40 estimated cutoff can be wrong only if the estimation error has magnitude at least $|\theta-1/2|$. Taking the expectation of the squared error bounds that probability by $\theta(1-\theta)/(N(\theta-1/2)^2)$. For either $\theta=1/4$ or $\theta=3/4$, the bound is $3/N$. Reliable calibration depends on recording the joint observation and on keeping the distribution of rounds stable.[^sample]

## Robust strategies when the opponent type persists

Change the final ask to \$30. A pivotal buy gains \$40 and a nonpivotal buy loses \$20. The first marker $U$ is observed and fair. There are now two possible population models. In one, $V=0$ throughout the round. In the other, $V=1$. The buyer does not know which model applies. Both models use the legal positions from the table. The other marker is hidden unless the buyer pays $c\ge0$ for a probe. This can be a scripted purchase of a non-goal card that triggers disclosure of C's cue before the final offer. The final quote is freshly posted in either branch. Both fee and final price are affordable, and they are evaluated relative to passing.

Let the ambiguity set consist of distributions with the opponent model chosen before $U$ and held fixed. A rule that always takes without probing gets $(40-20)/2=10$ dollars in both models. A rule that always probes and takes on disagreement gets $20-c$ in both models. These attain the robust optimum
$$
\max(10,20-c).
$$
To prove no contingent or randomized strategy can improve it, average the two model values with equal weight. The worst of the two values is bounded by their average. Under that mixture, after either value of $U$, the unobserved $V$ is still fair. Without the probe the optimal increment is \$10. With it, the buyer takes in the good state and passes in the bad one, for $20-c$. Any choice of probing probabilities or purchase probabilities after either mark is bounded above by the larger of those two numbers. Since each attaining policy has the same value under both models, the upper bound is sharp.[^robust]

At a \$6 fee the guarantee is **\$14**, against \$10 without probing. An oracle that knows the fixed opponent model earns \$20. Therefore worst-case regret against that oracle is $\min(c,10)$ dollars under an optimal robust policy. The guarantee is the expected chip gain in this model.

Now permit the adversary to choose the continuation model separately at each $U$. They can set $V=U$ on both branches. Every buy then costs \$20 net, and observing $V$ still earns no opportunity. The optimal worst-case value becomes zero. This larger ambiguity set admits a dependence between the markers that neither persistent model allows. A robust Bellman recursion that minimizes separately after every observation answers this larger model unless the admissible continuations actually can be recombined that way.[^rectangular]

[^positions]: [joint_cue_value and joint_cue_seller_cost](proofs/Figgie/Identification.lean) prove the transfer values and seller costs in all four positions.
[^weights]: [fair_cues_force_joint_weights](proofs/Figgie/Identification.lean) proves the four probabilities from the marginal and disagreement constraints. [joint_cue_margin](proofs/Figgie/Identification.lean) checks the implied margin at any price.
[^paired]: The joint rule takes exactly the disagreement cases. [paired_cue_value](proofs/Figgie/Identification.lean) proves the incremental-value formula on both sides of the cutoff.
[^projection]: The row span is the orthogonal complement of the nullspace in the finite-dimensional Euclidean inner product. Restrict the columns to worlds with feasible support before applying the criterion.
[^sample]: The mismatch indicators are independent Bernoulli draws under the model. Their average has the stated variance; the squared estimation error is nonnegative and at least $(\theta-1/2)^2$ on a wrong-side decision.
[^robust]: [Robustness](proofs/Figgie/Robustness.lean) proves the bound for arbitrary mixtures after each observation, with separate probabilities of probing and taking. It verifies that the always-take and always-probe policies attain their claimed values under both fixed types.
[^rectangular]: The branchwise ambiguity replaces a single initial choice with two conditional choices. [rectangular_counterexample](proofs/Figgie/Robustness.lean) checks that no chosen probing or taking probabilities can give a positive branch value in the losing world.
