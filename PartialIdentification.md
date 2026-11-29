# Sharp trade intervals and selective probing

In the five-player parity position, separate cue frequencies can leave the value of a terminal purchase only bounded. With a free first cue, paying for the second only on one branch can be better than either never probing or always probing. [Original positions](MarketInference.md#two-marginals-hide-the-pivotal-event).

## Sharp intervals

Let $\alpha=\Pr(U=1)$, $\beta=\Pr(V=1)$ and $r=\Pr(U=1,V=1)$. The joint law in $(00,01,10,11)$ order is
$$
(1-\alpha-\beta+r,\ \beta-r,\ \alpha-r,\ r).
$$
Nonnegativity is equivalent to $\max(0,\alpha+\beta-1)\le r\le\min(\alpha,\beta)$. Both endpoints are feasible. For an arbitrary payoff table $(w_{00},w_{01},w_{10},w_{11})$, the unknown term in expected payoff is $r(w_{00}-w_{01}-w_{10}+w_{11})$. Its sign determines which endpoint minimizes payoff.

The pivotal probability in Figgie is $\Pr(U\ne V)$, with sharp bounds
$$
|\alpha-\beta|\le\Pr(U\ne V)\le\min(\alpha+\beta,2-\alpha-\beta).
$$
For a dual certificate, the mismatch indicator dominates both $U-V$ and $V-U$, and is dominated by both $U+V$ and $2-U-V$. Take expectations and use the endpoint distributions for tightness. The margin at price $p$ is 60 times the pivotal probability plus $10-p$.

## Optimal robust probe

Observe $U$ free. In each branch you can pass, take, or pay $c\ge0$ to see $V$ before choosing. The joint law is fixed before the round. Probing leaves the final quote and holdings in place. Use price $10\le p\le70$, gain $a=70-p$ on mismatch, loss $b=p-10$ on equality and enough cash to probe and buy.

For a branch of probability $s$ and joint pivotal mass $g$, the three weighted gains are $0$, $(a+b)g-bs$ and $ag-cs$. After probing, taking on mismatch and passing on equality weakly dominates all other response rules. The two branches' pivotal masses $\beta-r,\alpha-r$ both decrease with $r$. Consequently the same worst law, $r=\min(\alpha,\beta)$, minimizes every randomized policy built from these choices. This verifies a robust recursion for this coupled ambiguity set.

At that upper endpoint, pivotal states can only lie in one branch, with joint mass $d=|\alpha-\beta|$. Its probability is $s=\alpha$ and it is $U=1$ when $\alpha\ge\beta$; otherwise it is $U=0$ and $s=1-\alpha$. The other branch can pass. The exact guarantee is
$$
\max\{0,(a+b)d-bs,ad-cs\}.
$$
For $s>0$ write $q=d/s$. The probe strictly beats both alternatives exactly when $c<\min(aq,b(1-q))$. The Lean proofs give feasibility, monotonicity for randomized actions and the strict comparison. [Lean](proofs/Figgie/PartialIdentification.lean).

## Worked quote

At $(\alpha,\beta)=(0.7,0.2)$ and ask 40, the unconditional margin lies in $[0,24]$. At the worst joint the $U=1$ branch has pivotal mass $0.5$ and probability $0.7$. Taking there without a probe guarantees 9 chips. With a six-chip fee, probing only in that branch guarantees **10.8**. Paying in both branches guarantees 9. The selective probe strictly wins for fees below $60/7$.

This result depends on all relevant policies sharing one worst endpoint. A mixture cannot improve the branch optima because its payoff at that endpoint is a weighted average of the three pure decision payoffs. The [persistent-type counterexample](MarketInference.md#robust-strategies-when-the-opponent-type-persists) shows why a model cannot assume that property for arbitrary opponent ambiguity..
