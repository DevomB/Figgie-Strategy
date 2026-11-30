# Deck inference and the trading ledger

These results use the [deck, deal and payout notation](../../Figgie.md#rules-and-objective). The opening posterior comes entirely from the deal. Quote evidence adds behavioral assumptions.

## The opening posterior

For a starting hand $h=(h_S,h_C,h_H,h_D)$, Bayes' rule gives
$$
w_d(h)=\prod_s\binom{d_s}{h_s},\qquad
\Pr(d\mid h)=\frac{w_d(h)}{\sum_e w_e(h)},\qquad
\Pr(g=s\mid h)=\sum_{d:g(d)=s}\Pr(d\mid h).
$$
Every size-$m$ subset of the deck is equally likely. Choosing $h_s$ cards independently from each labeled suit counts the hands of that composition, so $\binom{40}{m}$ is the common likelihood denominator. Take $\binom{a}{b}=0$ for $b>a$. Four of the 12 decks have $G=8$ and eight have $G=10$. Each named suit has prior probability $1/4$ of being the goal. A random physical card has probability $\mathbb E[G]/40=7/30$ of paying, including after revealing only its suit by suit symmetry. The expected face payment for that card is $7/3$ dollars.[^opening]

Within a color, observing more of one suit favors its mate as the goal. To see this, pair the deck types by swapping the two same-color suit labels and hold the opposite color fixed. If your counts are $b\ge a$ and the shorter suit in that pair has size $q\in\{8,10\}$, putting the 12-card suit on the larger observation gives the larger weight. Where both binomial coefficients are positive, the ratio $\binom{12}{t}/\binom qt$ increases with $t$ because its successive multiplier is $(12-t)/(q-t)$. Above $q$, the impossible assignment has weight zero. Sum the paired comparisons to obtain the statement about goal probabilities.[^opening]

Conditional on $d$ and $h$, fix any suit $s$ and put $r=d_s-h_s$. The distribution of its remaining counts among the named rival seats is
$$
\Pr((K_{js})_{j\ne i}=a\mid d,h)=
\frac{\prod_{j\ne i}\binom{m}{a_j}}{\binom{(n-1)m}{r}},
\qquad \sum_{j\ne i}a_j=r.
$$
The $r$ remaining cards of that suit occupy a uniformly chosen subset of the rival seats' slots. The denominator equals the sum of the numerators because selecting a subset and counting it by the number of slots selected in each seat are two counts of the same objects. In particular, a named rival holds none of the suit with probability $\binom{(n-2)m}{r}/\binom{(n-1)m}{r}$. This marginal suffices for an opening payoff on a known deck. Different suit columns are coupled by the fixed hand sizes.

## Evidence during trading

### What the ledger proves

Let $X_{is}$ be seat $i$'s initial count and $D_{is}(t)$ be the cumulative buys minus sells through event $t$, with $D_{is}(0)=0$. The live count is $K_{is}(t)=X_{is}+D_{is}(t)$. Compatibility with every transfer in the ledger is equivalent to
$$
X_{is}\ge L_{is},\qquad L_{is}=\max_{0\le t\le T}(-D_{is}(t)).
$$
Each prefix must leave a nonnegative count. Conversely, if all prefixes do, a seller's count before each unit sale was at least one. This uses the deepest deficit, which can be earlier than the current position. For example, two sales followed by two purchases leave zero net displacement and still certify two initial cards. At deck level, $\sum_i L_{is}\le d_s$ is necessary. If a ledger certifies at least 11 cards of one suit, that suit is the 12-card suit and its mate is the goal.[^ledger]

For a fixed deck, all candidate initial count matrices satisfy $\sum_s X_{is}=m$ and $\sum_i X_{is}=d_s$, in addition to the ledger bounds and your fixed row $h$. The deal weight of a matrix is proportional to
$$
W_d(X)=\prod_s\frac{d_s!}{\prod_i X_{is}!}.
$$
For each suit, allocate its labeled cards to the seats with those counts. The four allocations together determine the deal. Each deck has the same $40!/(m!)^n$ possible deals, so no deck-specific denominator is needed when normalizing across $d$ and $X$.

An exact sum over the feasible matrices can be written as a coefficient extraction. For each suit let $A_s(d)$ contain its allowed column vectors $a$, including the fixed entry $a_i=h_s$. Then the total feasible deal weight for $d$ is
$$
[z_1^m\cdots z_n^m]\;
\prod_s\left(
\sum_{a\in A_s(d)}\frac{d_s!}{\prod_j a_j!}
\prod_j z_j^{a_j}
\right).
$$
Each product term picks one column per suit. Its exponent at seat $j$ is that seat's hand size. A marked column or direct summation gives the distribution of the live counts needed for a particular trade. A quote imposes a possession constraint only if the trading mechanism validates possession at posting. An executed sale always imposes the constraint.

### What actions suggest

Write $\omega=(d,X)$ for a candidate world. Starting with the deal weights, an opponent's observed action $a_t$ multiplies the weight of $\omega$ by the probability that the opponent would choose it with their private information in that world.
$$
\mu_T(\omega)\ \propto\ \Pr(\omega\mid h)
\prod_{t:\,\mathrm{opponent}}\Pr(a_t\mid\omega,H_{t-1},\text{policy model}).
$$
Include mechanical feasibility in these probabilities or as explicit indicators. Use the chain rule on the whole record. Repeated quotes from the same seat are typically related through that seat's private information and evolving public beliefs. Our own decision to act changes the public state, and our posterior about hidden hands updates from what we observe in response. Reweighting by our own choice would reuse information we already had. If opponent policies themselves are uncertain and persistent, treat the policy type as a hidden variable and marginalize it only after updating.

With clock data, the same calculation can be expressed using marked event intensities $\lambda_a(u\mid\omega,H)$. A no-action interval $[t,t']$ contributes $\exp(-\int_t^{t'}\sum_a\lambda_a(u)\,du)$. A subsequent action with mark $a$ multiplies this by $\lambda_a(t')$. This follows by multiplying the no-event probabilities $1-\sum_a\lambda_a(u)\,du+o(du)$ and taking the limit. Waiting is informative only to the extent that the model predicts different waiting times in different worlds.

Weighting feasible worlds only by $W_d(X)$ gives a reference distribution for a fixed, externally specified ledger subject to feasibility. For an endogenously selected ledger it is the baseline obtained by taking behavioral likelihoods constant over feasible worlds. It is useful for pricing under explicit assumptions and for testing how much an inferred signal matters.

### Sensitivity to seller behavior

Suppose a feasible quote has a behavioral likelihood $\ell(\omega)>0$ whose largest value is at most $\kappa\ge1$ times its smallest. An event with reference probability $q$ can move to any probability in the interval
$$
\left[\frac{q}{q+\kappa(1-q)},\
      \frac{\kappa q}{1-q+\kappa q}\right].
$$
The updated odds are the original odds multiplied by the ratio of the mean likelihood inside the event to the mean likelihood outside it. Setting the likelihood at opposite extremes on the two sets attains each bound. Take $q=0$ and $q=1$ by direct substitution.

For a specific transaction let $Y(\omega)$ be its dollar gain at the quoted price, including the cash leg. With weights scaled to $\ell\in[1,\kappa]$, the worst-case updated mean is nonnegative exactly when
$$
\mathbb E_0[Y_+]\ \ge\ \kappa\mathbb E_0[Y_-],
\qquad
Y_+=\max(Y,0),\quad Y_-=\max(-Y,0).
$$
The normalization in the updated mean is positive. The smallest numerator assigns weight $1$ to gains and $\kappa$ to losses independently in each world. Thus the ratio $\mathbb E_0[Y_+]/\mathbb E_0[Y_-]$, when the denominator is positive, is the likelihood-ratio distortion the trade can survive. A signal that rules out feasible worlds lies outside any finite $\kappa$ of this form. The last-quote example below gives exactly that kind of selection.[^sensitivity]

[^opening]: Lean enumerates [the deck prior and card prior](../../proofs/Figgie/Rules.lean#L56), checks the paired binomial inequality for all legal individual starting counts, and checks both [example posteriors](../../proofs/Figgie/Inference.lean#L31). The sampling formulas follow by the labeled-card and slot counts in the text.
[^ledger]: [feasible_iff_required](../../proofs/Figgie/Inference.lean#L42) proves the prefix bound for an arbitrary integer trace. The coefficient formula follows by multiplying the per-suit allocation counts and retaining exactly the terms with the prescribed row totals.
[^sensitivity]: The finite-state numerator bound is checked in [adverse_likelihood_minimizes](../../proofs/Figgie/Decision.lean#L19). The same weights attain the bound whenever the ratio is at least one. The normalization has positive sign, so the checked numerator inequality gives the stated sign test.
