# Asymmetric bargaining with dependent types and outside options

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A seller of goal cards has private cost $c$ (the value of the card in its own final inventory, including the settlement it forgoes) and a buyer has private value $v$; both are drawn from a joint law on $[0,\bar c]\times[0,\bar v]$. The [one-sided bargaining](../../Bargaining.md) model of the repository fixes independent types, a single take-it-or-leave-it offer and no outside option. This note keeps the one-sided protocol and generalizes the three restrictions separately. Each generalization is stated under its own hypotheses, because the three do not commute: dependence changes the offer schedule *and* can restore efficiency, an outside option has a value and a cost that move the offer in opposite directions, and the Myerson–Satterthwaite impossibility is a theorem about two agents, independent types and a single instrument — it does not survive the removal of any of the three.

The payoff uses no deck structure: $c$ and $v$ are terminal settlement values of the [parameterized model](../../Figgie.md#settlement-and-objective), so every statement holds for any seat count, capacity vector and redemption vector.

## 1. The optimal offer under dependent types

**Theorem 1 (inverse-hazard pricing, with its hypotheses).** Assume

1. $F(p\mid v)=\mathbb P(c\le p\mid v)$ is continuous in $p$ on $[0,\bar c]$ for $G$-almost every $v$, so $\pi(p,v)=(v-p)F(p\mid v)$ is continuous on the compact $[0,v]$ and its maximum is attained;
2. on a neighbourhood of the candidate $p^\ast$ the conditional density $f(\cdot\mid v)$ exists, is continuous and *strictly positive*;
3. $p^\ast\in(0,v)$ satisfies $v-p^\ast=\eta(p^\ast,v)$ with $\eta=F/f$;
4. the second-order condition $1+\partial_p\eta(p^\ast,v)>0$ holds;
5. no other critical point of $\pi(\cdot,v)$ in $(0,v)$ attains a value at least $\pi(p^\ast,v)$.

Then $p^\ast$ is optimal. If (5) is replaced by "$\eta(\cdot,v)$ is strictly increasing on $(0,v)$" then the critical point is unique when it exists, so (5) is automatic.

*Proof.* Write $\partial_p\pi=f\cdot\bigl(v-p-\eta(p,v)\bigr)$, which by (2) has the sign of $v-p-\eta$. Hence $\partial_p\pi>0$ exactly where $v-p>\eta$. If $\eta$ is strictly increasing and (3) holds, $\partial_p\pi$ is positive on $(0,p^\ast)$ and negative on $(p^\ast,v)$, so $p^\ast$ is the unique maximizer; in the general case (3) plus (5) gives the global maximum by comparing the finitely many critical values with $\pi(0,v)=\pi(v,v)=0$. $\square$

Hypothesis (3) alone is *not* sufficient: an interior solution of the first-order condition can be a local minimum when $\eta$ decreases faster than $v-p$, and it can be a local maximum that is not global. Hypothesis (2) is what licenses the quotient $F/f$; without a density the first-order condition does not exist and the correct statement is the subgradient inclusion $0\in\partial_p\pi$, treated in [PolicySensitivity](PolicySensitivity.md).

## 2. When pass-through exceeds one

**Theorem 2 (exact pass-through and the iff).** Let $v\mapsto p^\ast(v)$ be a selection of interior maximizers on an interval, C¹ there, with hypotheses 1–4 of Theorem 1 holding along the selection. Then
$$
\frac{dp^\ast}{dv}=\frac{1-\partial_v\eta(p^\ast,v)}{1+\partial_p\eta(p^\ast,v)},
$$
and consequently
$$
\boxed{\ \frac{dp^\ast}{dv}>1\iff \partial_v\eta+\partial_p\eta<0\ }
$$
at $(p^\ast(v),v)$, jointly with the standing hypotheses 3–4.

*Proof.* Differentiate $v-p^\ast(v)=\eta(p^\ast(v),v)$ in $v$: $1-p'=\eta_p p'+\eta_v$, so $p'(1+\eta_p)=1-\eta_v$ and the formula follows. Since $1+\eta_p>0$ by (4), $p'>1$ iff $1-\eta_v>1+\eta_p$, i.e. $\eta_v+\eta_p<0$. $\square$

The previous version asserted that $\partial_v\eta<0$ together with $\partial_p\eta>0$ is *the* condition. Those two inequalities are sufficient but neither is necessary: $\eta_v=0.4$, $\eta_p=-0.5$ (decreasing inverse hazard, which violates single-crossing) gives $\eta_v+\eta_p=-0.1<0$ and $p'=(1-0.4)/(1-0.5)=1.2>1$, while $\eta_v=-0.1$, $\eta_p=0.2$ gives $\eta_v+\eta_p=0.1>0$ and $p'=1.1/1.2=0.9167<1$ despite the positive dependence $\eta_v<0$. The correct object is the total derivative of $\eta$ along the equilibrium graph, not the two partial signs separately, and the inequality is meaningful only where the second-order condition holds.

**Corollary 3 (independence benchmark).** With $v,c$ independent uniform on $[0,1]$, $p^\ast=v/2$; the unconditional trade probability is $\tfrac14$, while the efficient probability is $\mathbb P(v>c)=\tfrac12$.

*Proof.* $\eta(p)=p$, so $v-p=p$; $\mathbb P(c\le v/2\mid v)=v/2$ and $\mathbb E[v/2]=\tfrac14$. $\square$

## 3. Outside options: value and exercise cost are different objects

Let the seller's alternative be to reset the book. Declining the trade yields the **gross outside value** $z$ (the expected proceeds of re-quoting into the [reset kernel](../../Figgie.md#parameters-and-admissibility)) at **exercise cost** $\kappa$ (the spread paid to clear and re-open), so the *net* outside value is $u=z-\kappa$. The seller's reservation price is $c+u$ and it accepts $p$ iff $p\ge c+u$, i.e. $c\le p-u$.

**Theorem 4 (offer with a costly outside option).** The buyer solves $\max_{0\le p\le v}(v-p)F(p-u\mid v)$. Under hypotheses 1–4 of Theorem 1 with $\eta$ evaluated at $p-u$,
$$
v-p^\ast=\eta(p^\ast-u,v),\qquad
\frac{\partial p^\ast}{\partial z}=-\,\frac{\partial p^\ast}{\partial \kappa}=\frac{\partial_p\eta}{1+\partial_p\eta}\in(0,1)
$$
when $\partial_p\eta>0$.

*Proof.* Put $q=p-u$; the first-order condition is $v-q-u=\eta(q)$, and $q$ depends on $u$ through $-(1+\eta_q)dq=du$, i.e. $dq/du=-1/(1+\eta_q)$, hence $dp/du=1+dq/du=\eta_q/(1+\eta_q)$. The derivative in $z$ is $+dp/du$ and in $\kappa$ it is $-dp/du$ because $u=z-\kappa$. $\square$

The previous version described $\kappa$ as "the outside option", which is the error: $z$ and $\kappa$ enter the reservation price with *opposite* signs and have equal and opposite pass-through. Raising the gross outside value makes the seller demand more; raising the exercise cost makes the outside option less attractive and lowers the demand. Both move the *offer* by less than one-for-one, so part of the change in the reservation price is absorbed by the buyer. The reservation price itself moves one-for-one with $z-\kappa$; the wedge between the two is the buyer's incidence, exactly as in a tax-incidence calculation with the inverse hazard playing the role of the supply elasticity.

## 4. Buyer rent is monotone in the acceptance threshold

**Theorem 5 (envelope/monotonicity).** Fix $v$ and let $\theta$ be a seller-side acceptance threshold: the seller trades iff $c\le p-\theta$, so that $\theta$ is an additive shift of the reservation price. Then
$$
\rho(\theta)=\max_{0\le p\le v}(v-p)F(p-\theta\mid v)
$$
is nonincreasing in $\theta$, and strictly decreasing wherever the maximizer satisfies $p^\ast<v$ and $F(\cdot\mid v)$ is strictly increasing near $p^\ast-\theta$.

*Proof.* For $\theta'\ge\theta$ and every $p$, $F(p-\theta'\mid v)\le F(p-\theta\mid v)$, hence $(v-p)F(p-\theta'\mid v)\le(v-p)F(p-\theta\mid v)$ for all $p$; taking maxima gives $\rho(\theta')\le\rho(\theta)$. If $p^\ast(\theta)<v$ and $F$ is strictly increasing, then at the fixed $p=p^\ast(\theta)$ the integrand has strictly decreased, so the maximum strictly decreases. $\square$

If in addition $F$ is differentiable and $p^\ast$ interior, the envelope theorem gives the exact derivative $\rho'(\theta)=-(v-p^\ast)f(p^\ast-\theta\mid v)\le0$.

The previous version claimed that the buyer's optimized rent is *hump-shaped* in the seller's threshold, rising "while the price effect dominates". That claim is false, and the reason is instructive: the buyer chooses the offer *after* observing the threshold, so there is no price effect to trade off against a volume effect — the only effect is that a higher threshold makes every fixed offer weakly less likely to be accepted. A hump-shaped rent requires the buyer to be committed to a price before the threshold is realized, or the threshold to enter the buyer's information set as a signal, neither of which holds here.

The *total* surplus is a different object and *is* hump-shaped in general: $\sigma(\theta)=\mathbb E[(v-c)\mathbf 1_{c\le p^\ast(v)-\theta}]$ falls for large $\theta$ and is zero at $\theta\ge\bar v$; the monotonicity of $\rho$ and the unimodality of $\sigma$ are consistent because the seller's share $\sigma-\rho$ moves the other way.

## 5. Two-sided information with one instrument

**Theorem 6 (efficiency bound).** If only the buyer moves, the realized trade probability is $\mathbb P(c\le p^\ast(v))$, which is strictly below $\mathbb P(v>c)$ whenever $\mathbb P(p^\ast(v)<c<v)>0$.

*Proof.* Trade requires $c\le p^\ast(v)$; efficiency requires $c<v$. The set $\{p^\ast(v)<c<v\}$ is the loss. $\square$

**Theorem 7 (posted-price efficiency criterion, exact).** A single price $p$ realizes every efficient trade iff
$$
p\in[A,B],\qquad A=\sup\{c\in\operatorname{supp}F:\ \exists v\in\operatorname{supp}G,\ c<v\},\quad B=\inf\{v\in\operatorname{supp}G:\ \exists c\in\operatorname{supp}F,\ c<v\}.
$$
If $\sup\operatorname{supp}F\le\inf\operatorname{supp}G$ then $[A,B]$ is nonempty and the separated-support condition is sufficient; the converse fails, so separation is sufficient but not necessary.

*Proof.* Full performance at $p$ means: for every realizable pair with $c<v$, $c\le p\le v$. The first inequality over all such pairs is $p\ge A$, the second is $p\le B$, so a price exists iff $A\le B$, and then every $p\in[A,B]$ works. Under separation, $A\le\sup\operatorname{supp}F\le\inf\operatorname{supp}G\le B$, so separation is sufficient. It is not necessary: with $F=G$ supported on $\{0,2\}$, $A=0$ (no $c$ in the support has a strictly larger $v$ above $2$) and $B=2$ (no $v$ has a strictly smaller $c$ below $0$), so $[A,B]=[0,2]$ and $p=1$ performs every efficient trade, while $\sup\operatorname{supp}F=2>\inf\operatorname{supp}G=0$. $\square$

The operative statement is "no resale at a loss": a single price performs every efficient trade exactly when the seller's highest price that some buyer still exceeds does not exceed the buyer's lowest value that some seller beats. On a common support this holds as soon as the extreme types are not strictly opposed, as in the $\{0,2\}$ example; when the supports genuinely interlace it fails: for $F$ uniform on $[0,1]$ and $G$ uniform on $[0.5,1.5]$, $A=1$ and $B=0.5$, so $[A,B]=\emptyset$ although both distributions have a density on an interval.

**Theorem 8 (Myerson–Satterthwaite, cited, exact hypotheses).** Two agents, quasi-linear utilities $vq-t$ and $t-cq$, independent types with continuous positive densities on intervals $[\underline v,\bar v]$, $[\underline c,\bar c]$ whose interiors overlap, no outside option, ex-interim individual rationality, budget balance, and Bayesian incentive compatibility for a direct revelation mechanism. Then no such mechanism realizes the efficient allocation $q=\mathbf 1_{\{v>c\}}$ with probability one.

The classical theorem is *not* stated for correlated types, is *not* stated for three or more agents, and is *not* stated when a third instrument (a subsidy, a lottery, a resale market) is available. Each of those extensions needs its own proof, and two of them are false as stated below.

## 6. Where the generalizations of Theorem 8 stop

**Correlated types can restore efficiency.** With $v$ and $c$ perfectly correlated, the pair $(v,c)$ carries one dimension of private information: if $v=\phi(c)$ with $\phi$ strictly increasing and known, the allocation "trade iff $v>c$" is a function of the single reported type and is implementable by the mechanism that asks only $c$, since misreporting moves both coordinates together. More generally, [Crémer and McLean](https://doi.org/10.2307/1911360) show that with correlated types the full surplus can be extracted, so independence in Theorem 8 is a substantive hypothesis, not a technicality. The previous version's claim that "no amount of correlation closes that gap" is wrong.

**Alternative instruments change the conclusion, in both directions.** A budget-breaking subsidy realizes efficiency (pay each side its opportunity cost and fund the deficit), which is exactly why Theorem 8 assumes budget balance. A resale market after the initial trade can *restore* efficiency rather than destroy it, because the initial misallocation is corrected downstream. A posted-price-plus-reset protocol — the Figgie protocol — is a two-parameter mechanism whose achievable set is strictly larger than that of a single posted price but still smaller than the efficient frontier; the [finite-game equilibria](../foundations/Equilibria.md) are therefore stated for the specific mechanism, not for the abstract problem.

**More than two agents, or externalities, change the benchmark itself.** With $n$ agents and interdependent values or allocative externalities, "efficient" is no longer the pointwise-maximal allocation of a bilateral surplus, so a Myerson–Satterthwaite statement cannot even be formulated without choosing a social choice correspondence and a notion of implementability; the $n$-agent analogues use the revenue-equivalence machinery of [Williams](https://doi.org/10.1007/s001990050248) and require the payoff environment (private values, no externalities) as a hypothesis. Externalities also interact with the *single-crossing* condition that drives Theorem 1, so Theorem 1's dependent-type formula does not transfer to them either.

**Obstruction 9 (a single instrument cannot separate two-sided information — only under Theorem 8's hypotheses).** Theorem 6 is not an artefact of take-it-or-leave-it: under independence, budget balance and no outside instrument it persists for every balanced mechanism by Theorem 8. The escape routes are the ones just listed — correlation, subsidy, additional instruments, or separation of supports (Theorem 7) — and Figgie has the second and third in reduced form (the pool $P$, the reset kernel) and the fourth only on part of the deck, since goal totals $8$ and $10$ coexist.

**Obstruction 10 (dependence changes existence as well as pass-through).** Theorem 2 says dependence moves the offer schedule; §6 says it can also remove the impossibility. The distinction that survives is between *comparative statics of a fixed protocol* (Theorems 2, 4, 5 — valid under their stated regularity) and *implementability of an allocation* (Theorems 7, 8 — hypotheses on the information structure, the number of agents and the available instruments).

[Bargaining.lean](../../proofs/Figgie/Bargaining.lean) proves `above_pooled_bid_threshold`, `incentive_compatible_allocation_antitone`, `minimum_seller_transfers`, `no_high_state_execution_below_threshold`, `buyer_route_threshold`, `strong_type_prefers_reset` and `adverse_selection_holdings` for the one-sided independent two-type model. Theorems 1, 2, 4 and 5 here are the dependent-type and outside-option generalizations, proved in the text; Theorems 7 and 8 are new-exact and classical-cited respectively, and the three paragraphs of §6 are qualifications of the citation, not new theorems.

[Myerson and Satterthwaite, Efficient mechanisms for bilateral trading](https://doi.org/10.1016/0022-0531(83)90048-0) · [Milgrom and Weber, A theory of auctions and competitive bidding](https://doi.org/10.2307/1912767) · [Crémer and McLean, Full extraction of the surplus](https://doi.org/10.2307/1911360) · [Williams, A characterization of efficient, Bayesian incentive compatible mechanisms](https://doi.org/10.1007/s001990050248).
