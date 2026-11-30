# Asymmetric bargaining with dependent types and outside options

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A seller of goal cards has private cost $c$ (the value of the card in its own final inventory, including the settlement it forgoes) and a buyer has private value $v$; both are drawn from a joint law on $[0,\bar c]\times[0,\bar v]$. The [one-sided bargaining](../../Bargaining.md) model of the repository fixes independent types, a single take-it-or-leave-it offer and no outside option. This note keeps the one-sided protocol and generalizes the three restrictions separately, proving what survives and what does not.

The payoff uses no deck structure: $c$ and $v$ are terminal settlement values of the [parameterized model](../../Figgie.md#settlement-and-objective), so every statement holds for any seat count, capacity vector and redemption vector.

## The optimal offer under dependent types

**Theorem 1 (conditional hazard pricing).** Suppose $(v,c)$ has a joint density with conditional law $F(\cdot\mid v)$ and conditional density $f(\cdot\mid v)$, and the buyer of value $v$ offers $p\le v$, trading iff $c\le p$. Then the optimal offer solves
$$
v-p^*=\eta(p^*,v),\qquad \eta(p,v)=\frac{F(p\mid v)}{f(p\mid v)} .
$$
Under independence $\eta$ does not depend on $v$ and $\eta=F/f$.

*Proof.* Buyer profit is $(v-p)F(p\mid v)$; differentiating gives $-F(p\mid v)+(v-p)f(p\mid v)=0$. $\square$

**Theorem 2 (pass-through with dependence).** Where the first-order condition has a unique interior solution,
$$
\frac{dp^*}{dv}=\frac{1-\partial_v\eta(p^*,v)}{1+\partial_p\eta(p^*,v)} .
$$
In particular, if types are positively dependent in the sense that $\partial_v\eta<0$ — a higher buyer value makes a cheap seller less likely — and $\partial_p\eta>0$, then $dp^*/dv>1$.

*Proof.* Differentiate $v-p=\eta(p,v)$ with respect to $v$. $\square$

Positive dependence steepens the offer schedule: the buyer tracks its own value more than one-for-one, because a higher value also signals a higher seller cost, so shading the offer becomes more costly. Under independence ($\partial_v\eta=0$) and increasing inverse hazard ($\partial_p\eta>0$), $dp^*/dv\in(0,1)$: the offer rises less than the value, and the shortfall is the seller's information rent. This is the exact form of the familiar "bid shading" statement, and it shows that *dependence, not asymmetry per se*, determines how much of a value increase is passed through.

**Corollary 3 (the sharp independence benchmark).** With $v,c$ independent uniform on $[0,1]$, $p^*=v/2$, the unconditional trade probability is $\tfrac14$, while the efficient trade probability is $\mathbb P(v>c)=\tfrac12$. Exactly half of all efficient trades are lost to the single instrument.

*Proof.* $\eta(p)=p$, so $v-p=p$ gives $p^*=v/2$; $\mathbb P(c\le v/2\mid v)=v/2$ and $\mathbb E[v/2]=\tfrac14$. $\square$

## Outside options: the reset as a second instrument

In Figgie the seller's alternative to trading at $p$ is to reset the book — a costly action that clears the quote and re-opens the market, with cost $\kappa$ in the reduced form of the [market reset kernel](../../Figgie.md#parameters-and-admissibility). The seller accepts $p$ iff $p\ge c+\kappa$, so the participation set is a left-truncation at $p-\kappa$.

**Theorem 4 (offer with a costly outside option).** The buyer's problem becomes $\max_p(v-p)F(p-\kappa\mid v)$, whose solution satisfies
$$
v-p^*=\eta(p^*-\kappa,v),
\qquad
\frac{dp^*}{d\kappa}=\frac{\partial_p\eta}{1+\partial_p\eta}\in(0,1)
$$
under independence and increasing inverse hazard.

*Proof.* Substitute $q=p-\kappa$; the first-order condition is $v-q-\kappa=\eta(q)$. Differentiating in $\kappa$ gives $-dq/d\kappa-1=\eta'(q)dq/d\kappa$, so $dp/d\kappa=1+dq/d\kappa=\eta'/(1+\eta')$. $\square$

Two consequences follow, and they point in opposite directions. The offer rises with the reset cost, because the seller's participation constraint tightens; but it rises by less than the full cost, so part of the reset cost is borne by the buyer. The *adverse-selection* effect is the truncation itself: the accepting sellers are those with $c\le p-\kappa$, so the pool of sellers is a left-truncation of $F$ and the average accepted cost is $\mathbb E[c\mid c\le p-\kappa]$, which is decreasing in $\kappa$. A higher reset cost therefore makes the accepting pool *cheaper on average* while shrinking it — the two effects are the discrete version of the trade-off in the [pooled-bid thresholds](../../Bargaining.md) of the one-sided model.

**Corollary 5 (reset as a reserve price).** With $\kappa>0$ the trade probability $F(p^*-\kappa)$ is strictly below $F(p^*)$, while the buyer's rent $(v-p^*)F(p^*-\kappa)$ is not monotone in $\kappa$: it rises while the price effect dominates and falls once the volume effect dominates. The reset cost therefore acts as a reserve price on the seller's side, and the buyer's rent is hump-shaped in it.

## Two-sided information with one instrument

**Theorem 6 (efficiency bound).** If only the buyer moves, the realized trade probability is $\mathbb P(c\le p^*(v))$, and it is strictly below the efficient probability $\mathbb P(v>c)$ whenever $\mathbb P(p^*(v)<c<v)>0$.

*Proof.* Trade requires $c\le p^*(v)$; efficiency requires $c<v$. The set $\{p^*(v)<c<v\}$ is the loss. $\square$

**Theorem 7 (Myerson–Satterthwaite, cited).** With independent continuous types and overlapping supports, no incentive-compatible, individually rational, budget-balanced mechanism realizes trade in every state with $v>c$.

The elementary instance is a posted price: efficiency would need a price $p$ with $p\ge c$ and $p\le v$ for every gainful pair, hence $\sup\{c:\exists v>c\}\le p\le\inf\{v:\exists c<v\}$, which fails as soon as the supports overlap on both sides. Myerson and Satterthwaite show the impossibility survives every IC, IR, balanced mechanism, not only posted prices.

**Theorem 8 (sufficient condition for full efficiency).** If $\sup\operatorname{supp}F\le\inf\operatorname{supp}G$, then a single price in the intersection realizes every efficient trade.

*Proof.* Trade at any $p\in[\sup\operatorname{supp}F,\inf\operatorname{supp}G]$ occurs exactly when $v>c$, and both sides' participation constraints hold with equality or slack, so every efficient trade is realized. $\square$

So the obstruction is precisely *overlap*: when the supports are separated the bargaining problem is trivial, and when they overlap in both directions every balanced mechanism loses surplus. The condition is tight — it is both necessary for the posted-price construction and sufficient for it.

## Where the one-sided protocol fails

**Obstruction 9 (a single instrument cannot separate two-sided information).** Theorem 6 is not an artefact of the take-it-or-leave-it protocol: by Theorem 7 it persists under any balanced mechanism. The only escape routes are an outside subsidy (which breaks budget balance), a third instrument (the reset of Theorem 4, which is a *seller-side* option and therefore does not separate buyer types), or a restriction of the supports (Theorem 8). Figgie has all three in reduced form — the pool $P$, the reset kernel and the finite deck — which is why the [finite-game equilibrium](../foundations/Equilibria.md) results are stated for a specified mechanism rather than for an abstract bargaining problem.

**Obstruction 10 (dependence changes pass-through, not existence).** Theorem 2 shows that dependence moves the offer schedule, and Theorem 4 that an outside option moves it again, but neither removes the efficiency loss of Theorem 6. Dependence and outside options are *comparative statics* of the bargaining outcome; the impossibility of Theorem 7 is a statement about the number of instruments relative to the number of private types, and no amount of correlation closes that gap.

[Bargaining.lean](../../proofs/Figgie/Bargaining.lean) proves `above_pooled_bid_threshold`, `incentive_compatible_allocation_antitone`, `minimum_seller_transfers`, `no_high_state_execution_below_threshold`, `buyer_route_threshold`, `strong_type_prefers_reset` and `adverse_selection_holdings` for the one-sided independent-type model; Theorems 1, 2, 4 and 6 here are the dependent-type and outside-option generalizations and are proved in the text, with Theorem 7 cited.

[Myerson and Satterthwaite, Efficient mechanisms for bilateral trading](https://doi.org/10.1016/0022-0531(83)90048-0) · [Milgrom and Weber, A theory of auctions and competitive bidding](https://doi.org/10.2307/1912767).
