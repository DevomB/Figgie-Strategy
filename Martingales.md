# Martingales, quote survival, and optimal exercise

[Canonical parameters, admissibility and settlement](Figgie.md).

Let $\mathcal F_t$ contain the observations actually available to the focal player at decision time $t$, under one fixed, correctly specified probability law. For a suit $s$, $M_t=\mathbb E[\mathbf1_{\{g(D)=s\}}\mid\mathcal F_t]$ is a bounded martingale by the tower property. The same holds for the conditional mean of any fixed, integrable state payoff. A terminal named purchase at fixed price $p$ has such a payoff $X=\mathbf1_{\{g(D)=s\}}(r_s(D)+B(D)\Delta w)-p$, where $\Delta w$ is the change in bonus share in that world. The discontinuity in the share is included inside $X$. Suit probability alone generally cannot price it.

## Exact value of refinement

For a fixed take-or-pass decision available before and after observation, put $m_t=\mathbb E[X\mid\mathcal F_t]$. For $u\ge t$,
$$
\mathbb E[(m_u)_+\mid\mathcal F_t]-(m_t)_+
=\tfrac12\big(\mathbb E[|m_u|\mid\mathcal F_t]-|m_t|\big)\ge0.
$$
Use $z_+=(z+|z|)/2$ and the tower property. More specifically, if $m_t>0$ the gain is $\mathbb E[(-m_u)_+\mid\mathcal F_t]$. If $m_t\le0$ it is $\mathbb E[(m_u)_+\mid\mathcal F_t]$. Consequently learning has strictly positive value exactly when it can reverse a strictly favored decision, or when it can resolve a current tie into nonzero margins. At a current tie, a conditional mean of zero forces both signs to occur whenever margins are nonzero with positive probability.[^absolute]

For a fixed finite action menu with gains $X_a$, the value of extra information is the conditional expectation of the ex post improvement over a currently optimal act. Choose one current maximizer $a^*$ using any deterministic tie-break. The difference is
$$
\mathbb E\left[\max_a\mathbb E[X_a\mid\mathcal F_u]
                    -\mathbb E[X_{a^*}\mid\mathcal F_u]\ \middle|\ \mathcal F_t\right].
$$
It vanishes iff the current act remains optimal almost surely on the conditional branch. This allows competing trades in different suits, with arbitrary payoff correlation. The result only compares information about a fixed menu and fixed payoffs. Waiting can alter price or inventory, and a reset cancels the quote. [Blackwell, comparison of experiments](https://projecteuclid.org/euclid.bsmsp/1200500222) · [Information synergy](InformationSynergy.md).

## Stopping with lost quotes and changing prices

Consider finitely many exercise dates $0,\ldots,T$ and one eventual exercise opportunity. At date $t$ let $Z_t$ be the best conditional gain from taking an available quote immediately or ending with zero gain, using a fixed baseline and after accounting for the price. An expired quote has exercise reward zero unless replaced by an expressly modeled alternative. Under a fixed waiting law, define
$$
S_T=Z_T,\qquad S_t=\max\{Z_t,\mathbb E[S_{t+1}\mid\mathcal F_t]\}.
$$
Then $S$ is the least supermartingale dominating $Z$. Any other such process dominates $S_T$, and the backward recursion proves dominance at earlier dates. The first contact time $\tau=\inf\{t:S_t=Z_t\}$, started from the current date, attains the optimal expected reward. Until contact the recursion is equality with conditional continuation, so the stopped envelope is a martingale. For any other stopping time the envelope stopped there has weakly lower expectation, by summing the one-step supermartingale inequalities. Exercising only at the first contact and choosing the best observable quote gives an optimal rule for the specified protocol. Costs incurred while waiting can be deducted from every $Z_t$ at their accumulated realized amount. Actions that change the future signal or quote law require a controlled recursion. [Snell, Applications of martingale system theorems](https://doi.org/10.1090/S0002-9947-1952-0050209-9).


**Quote-lifetime threshold.** Suppose one future signal is offered, the quote survives independently with probability $q$, and on expiration the incremental payoff is zero. Set $E=(\mathbb E[X\mid\mathcal F_t])_+$ and $L=\mathbb E[(\mathbb E[X\mid\mathcal F_t,O])_+\mid\mathcal F_t]$. With $L>0$, waiting strictly improves iff $q>E/L$; if $L=0$ neither action strictly improves. Given a waiting cost $c$, use $q>(E+c)/L$. With state-dependent survival the correct value is $\int [\mathbb E(X\mathbf1_{\{\rm survives\}},O\in do\mid\mathcal F_t)]_+$, the total positive mass of the signed measure. The survival event itself can reveal information and is counted in the joint observation. If quotes become available only after waiting then the immediate exercise value uses its actually feasible menu.

For uniformly integrable martingales of the form $m_t=\mathbb E[X\mid\mathcal F_t]$ with $X\in L^1$, the refinement identity is also valid between bounded stopping times in a usual filtration, using the right-continuous version and optional sampling. The optimization over arbitrary stopping times in continuous time requires regularity of the exercise process as well; a supermartingale dominating the exercise reward still gives an upper bound by optional sampling under uniform integrability, with equality for any admissible contact time along which the stopped process is a martingale. [Impulse verification](research/resets/Filtering.md#verification-for-admissible-impulses).


For a pure belief trigger, $\Pr(\max_{u=t,\ldots,T} M_u\ge a\mid\mathcal F_t)\le M_t/a$ for $a>0$. Stop at the first crossing or at $T$. Nonnegativity on the complementary event and optional sampling give the bound. It constrains the probability of reaching a goal-confidence trigger under the maintained law. Pivotal trade margins need their own martingale, or a stopping model if availability is changing.

[^absolute]: [positive_part_absolute_identity and positive_part_value_of_refinement](proofs/Figgie/InformationValue.lean) verify the scalar identity and the finite weighted binary refinement inequality.
