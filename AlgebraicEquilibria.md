# Algebraic equilibrium regimes for strategic quote resets

A parameterized finite Figgie protocol can have genuinely different active equilibria. Here is a classification that allows randomized signals and randomized execution. The same model also shows which payoff equalities create boundaries.

## The protocol and the parameters

A privately informed seller is high type $H$ with probability $q\in(0,1)$ and low type $L$ otherwise. The seller can pass, post a fixed ask for free, or pay a reset fee $c>0$ and post the same ask. The fee is paid regardless of sale. One buyer then accepts or rejects. Suppose the buyer gains $d_H>0$ in the favorable state and loses $d_L>0$ in the unfavorable state upon execution. The seller's execution gains before any fee are $g_H>g_L>0$. Cash and route feasibility are given, and the route provides the only additional signal relevant to the buyer.

At a route with favorable posterior $q'$, the gain from accepting is $q'd_H-(1-q')d_L$. The indifference threshold is $t=d_L/(d_H+d_L)\in(0,1)$. Write $r_F,r_C$ for acceptance at the free and costly routes. Type $i$ gains $g_ir_F$ from free posting and $g_ir_C-c$ from resetting. These inequalities capture all seller deviations from pass, with pass worth zero.

## Exact active classification away from indifference surfaces

Assume $q\ne t$ and $c\notin\{g_L,g_H\}$. The following table lists **all** active sequential equilibrium outcomes. Weakly indifferent zero-payoff sellers may split any residual probability between passing and a route where they are rejected.

| Outcome | Exists exactly when | Posting and acceptance |
| --- | --- | --- |
| Free pooling | $q>t$ | Both post for free and the buyer accepts |
| Costly pooling | $q>t$ and $c<g_L$ | Both reset and the buyer accepts |
| Separating reset | $g_L<c<g_H$ | $H$ resets and is accepted. $L$ passes or posts for free and is rejected |
| Mixing on costly route | $q<t$ and $c<g_L$ | $H$ resets. $L$ resets with probability $q(1-t)/(t(1-q))$. The buyer accepts a reset with probability $c/g_L$ and rejects free posts |
| Mixing on free route | $q>t$ and $c<g_H$ | $L$ posts for free. $H$ posts for free with probability $t(1-q)/(q(1-t))$ and otherwise resets. The buyer accepts a free post with probability $1-c/g_H$ and always accepts a reset |

**Proof of completeness.** If no costly route is reached and the free route is accepted with positive probability, both types must post for free. Thus Bayes gives $q>t$ and full acceptance. Suppose the costly route is reached in an active equilibrium. It must be accepted with positive probability, since otherwise its payoff is strictly negative for both types. First consider $r_F>0$. If $L$ reset with positive probability, then $g_L(r_C-r_F)\ge c$ and hence $H$ would strictly prefer resetting. All free posts would then be from $L$, contradicting $r_F>0$ if free posting occurs. If free posting were unused, the only outcome with $L$ resetting and $H$ always resetting would be costly pooling, since $L$ strictly prefers free posting to passing at $r_F>0$. For an outcome using both routes with $r_F>0$, $L$ must therefore post for free. The costly route identifies $H$ and is accepted. The high type must split between the routes, since a free post by $L$ alone would be rejected. Indifference gives $r_F=1-c/g_H$. Bayes indifference on the free route gives the high posting probability in the last row, which lies strictly between zero and one exactly when $q>t$.

It remains to take $r_F=0$. Only the costly route can execute. If only $H$ uses it, the buyer accepts and $g_L<c<g_H$ is necessary. If only $L$ uses it, the buyer rejects, which is impossible. If both use costly posting, whenever $L$ weakly prefers resetting, $H$ strictly prefers resetting and does so for sure. If $r_C=1$, both use it fully and $q>t,c<g_L$. If $0<r_C<1$, the controlled posterior must be $t$. Since $q\ne t$ and $H$ always resets, $L$ must mix over whether to reset, requiring $r_C=c/g_L$ and giving the costly posting probability in the table by Bayes. Its being interior requires $q<t$.

**Proof of sufficiency and consistency.** Substitute each row into the two seller comparisons and the buyer posterior rule. For free pooling a reset can be rejected. For costly pooling an unused free route can be rejected, and for separating or costly mixing the free route is either low-only or unused. A pessimistic belief after any such unused route is the limit of completely mixed strategies where the low type trembles onto that route with probability $\epsilon$ and the high type with probability $\epsilon^2$. The two routes can receive these perturbations simultaneously. Positive-probability beliefs obey Bayes. This verifies sequential equilibrium of the reduced protocol. Passing by both types with both routes rejected is also sustainable at any prior with such off-path beliefs.[^rules]

**Figgie instance.** The legal strong row $(2,2,2,2)$ and weak rows $(2,3,0,3)$ and $(2,3,3,0)$ yield $g_H=55,g_L=25,d_H=5,d_L=25$ at a \$95 ask. At four seats the stated public conditioning gives $q=405/533$ and $t=5/6$. A \$15 fee yields costly mixing. The weak seller uses the reset with probability $81/128$, the buyer accepts a costly offer with probability $3/5$, and the high seller earns \$18 in expectation. A \$30 fee yields separation, certain acceptance on the costly route, and \$25 for the high seller. With five seats the same rows append zero and the initial prior changes to $7/9$. The fee thresholds stay the same. If the public signal changes the prior above $5/6$, free pooling and mixing on the free route coexist for the \$30 fee. [Deal weights, reset availability and prior](StrategicSignals.md).

## Equality cases and unused routes

The following conditions parameterize all execution outcomes including $q=t$, $c=g_L$, and $c=g_H$.

- **Only free offers execute.** Both types post for free. If $q>t$ the buyer accepts surely, and if $q=t$ any positive acceptance probability is possible. At $q<t$ there is no such outcome. An unused costly route can be rejected.
- **Both routes execute.** The mixing-on-free row above still applies exactly when $q>t$ and $c<g_H$. Its proof uses neither excluded cost equality. In particular it remains possible at $c=g_L$ if $q>t$.
- **Only the costly route executes and it identifies $H$.** The buyer accepts for sure. This is possible iff $g_L\le c\le g_H$. The high seller always resets if $c<g_H$. At $c=g_H$ the high seller may reset with any positive probability.
- **Only the costly route executes and both types use it.** The high seller always resets. Let $\ell\in(0,1]$ be the low seller's reset probability and $r\in(0,1]$ the buyer's costly-route acceptance. The exact conditions are
  $$
  r\ge c/g_L,\qquad
  r>c/g_L\ Longrightarrow\ \ell=1,qquad
  \begin{cases}
  \ell\le \ell^*, & r=1,\\
  \ell=\ell^*, & 0<r<1,
  \end{cases}
  \quad \ell^*=\frac{q(1-t)}{t(1-q)}.
  $$
  The first two conditions are low-type optimality against passing and rejected free posting. The last condition is Bayes optimality for the buyer. At $c=g_L$ they allow certain acceptance with any $0<\ell\le\min(1,\ell^*)$. At $q=t$ and $c<g_L$ they allow both resetting for sure and $c/g_L\le r\le1$.

For costly-only outcomes an unused free route can be rejected with a pessimistic belief. If it is reached, Bayes requires the favorable posterior to be at most $t$ for rejection. The free offer can be used by any residual seller probability receiving zero payoff, provided this posterior condition holds. The same condition covers inactive play, where the costly route is unused and both types may pass or pool on a rejected free offer. Completeness follows from the same seller comparisons. If an unused free route was assigned positive acceptance in a costly pooling assessment, lowering its acceptance to zero leaves its execution outcome feasible.

## Why finite protocol regimes are semialgebraic

Consider a finite game tree of fixed structure, fixed information sets with perfect recall, fixed positive chance support, and polynomial chance probabilities and payoffs in a parameter $\theta$ restricted to a semialgebraic domain. Use strategy probabilities and values as variables. In the finite strategic form, require simplex constraints and
$$
v_i-U_i(s_i,\sigma_{-i};\theta)\ge0,\qquad
\sigma_i(s_i)\big[v_i-U_i(s_i,\sigma_{-i};\theta)\big]=0
$$
for each pure strategy $s_i$. These are exactly the support best-response conditions and are polynomial. Requiring a given support or a payoff comparison adds polynomial constraints. Projecting onto parameter space by Tarski–Seidenberg gives a finite description by polynomial signs. This also gives a conceptual classification when the number of supports precludes a short table.

For sequential equilibrium use belief variables at information sets. Given beliefs and behavior, expected continuation payoffs are polynomial, and sequential rationality is a finite collection of alternative-policy inequalities. Consistency is likewise a semialgebraic predicate. For every $\epsilon>0$ require a completely mixed behavior profile and its Bayes beliefs within $\epsilon$ of the candidate assessment. Bayes conditions are polynomial after multiplying by the positive reach probabilities. Quantifier elimination applies to the resulting formula. Thus parameter regions admitting a sequential equilibrium with a given support or payoff property are semialgebraic as well. Structurally impossible information sets can be dropped, and varying chance support requires partitioning first. The argument establishes existence of a finite algebraic description for a specified finite protocol. It gives no complexity or tractability guarantee for a full market. [Kreps and Wilson, Sequential Equilibria](https://doi.org/10.2307/1912767) · [Kubler and Schmedders, algebraic characterization of economic equilibria](https://people.inf.ethz.ch/~fukudak/semi/optpast/FS08/opt_abs/schmedders_paper.pdf).

[^rules]: [bargaining](proofs/Figgie/Bargaining.lean) formalizes the receiver's posterior threshold and the ordering of the two sellers' reset incentives. The classification and consistent belief construction are proved above.
