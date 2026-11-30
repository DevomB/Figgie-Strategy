# Quote arrivals, silence and impulse control

The [canonical model](../../Figgie.md) supplies the transition and reset kernels. The equations apply with fixed opponent policies and specified event intensities; the official reset clears the whole book. [Reset research index](../../Research.md).

## Treat waiting as an observation

Let $w$ index a finite set of hidden worlds consistent with the focal hand and transfer ledger. It can encode the deck, inventories and a persistent opponent type. Fix opponent policies. Between observed events assume $w$ is static, with elapsed time and mechanical changes to the public state tracked separately. Let $\lambda_m(t,w)$ be the conditional intensity of observable mark $m$, such as a named seat posting a bid, reposting an offer or executing a trade. The intensity depends on the public history and on what the focal player has chosen to do. Evaluate it along the public history where no new mark has occurred. Put $\Lambda(t,w)=\sum_m\lambda_m(t,w)$.

Given belief $b_w(t)$, the first draw of a mark has two components. The probability of surviving without a mark through $u$ conditional on the world is
$$
S_w(t,u)=\exp\!\left[-\int_t^u \Lambda(v,w)\,dv\right].
$$
This follows from the infinitesimal survival equation $dS_w/du=-\Lambda(u,w)S_w$. Conditional on that survival, the probability of mark $m$ in the next $du$ is $\lambda_m(u,w)\,du+o(du)$. Dividing the joint probabilities by their sums gives the updates
$$
b_w^0(u)=\frac{b_w(t)S_w(t,u)}{\sum_v b_v(t)S_v(t,u)},
\qquad
b_w^m(u)=\frac{b_w^0(u)\lambda_m(u,w)}
                   {\sum_v b_v^0(u)\lambda_m(u,v)} .
$$
A marked trade also transfers the holdings in each feasible world, updates cash and clears the quote book. A hidden transition conditional on the mark can be applied after the likelihood update.

During silence, differentiation gives $\dot b_w=b_w(\bar\Lambda-\Lambda(t,w))$, where $\bar\Lambda=\sum_v b_v\Lambda(t,v)$. For two worlds with constant total rates $\lambda_H,\lambda_L$, posterior log odds drift by $-(\lambda_H-\lambda_L)$ per unit time. The log likelihood ratio of the arrival mark is then added when it arrives. This makes the time of a quote a component of the signal. Coarsening the record to “quoted by the deadline” can discard the distinction between early and late arrivals.[^filter]

Your own decision enters the response law as an intervention. Other players can learn from that same decision. For example, a public observer who thinks your reset policy plays a given action $a$ with probability $\sigma(a\mid w,\mathcal H)$ reweights their belief by $\sigma(a\mid w,\mathcal H)$ on seeing it. The two updates address different observers. In a strategic model, their new beliefs can change their prices and intensities.


### Hidden motion between marks

For an unobserved finite-state jump chain with predictable rate matrix $A_t$ along the public no-mark path, and mark transition probabilities $Q_m(t,w,w')$, let $\eta$ be the unnormalized filter as a row vector. Between marks it solves
$$
\dot\eta=\eta A_t-\eta\,\mathrm{diag}(\Lambda(t,\cdot)).
$$
At a mark replace its coordinates by $\eta'_{w'}=\sum_w\eta_w\lambda_m(t,w)Q_m(t,w,w')$. Divide by total mass whenever it is positive. The no-mark equation follows by taking one short interval with either a single hidden jump or no observed arrival. Normalizing yields $\dot b=b A_t+b(\bar\Lambda-\Lambda)$ coordinatewise. The mass lost to the observed hazard reappears in the mark likelihood; a hidden jump and an observed jump are disjoint modeled transitions unless a joint update is explicitly included in $Q_m$. These formulas extend the static-world filter while retaining the exact quote reset kernel.

## Write the reset as a stopping problem

With fixed rival policies, let $I$ contain belief, live holdings known to the focal player, cash, the book and any public memory needed for future mark rates. Value $V(t,I)$ in future trading cash flows plus settlement. Current cash determines feasibility and is outside that payoff sum. While the focal player waits, a mark can change $I$ and realize cash flow $r_m$. If $z$ denotes the deterministic public coordinates, the waiting generator acting on $V$ has terms
$$
\mathcal L_t V
=\dot b\cdot\nabla_b V+\dot z\cdot\nabla_z V+
  \sum_m \bar\lambda_m\bigl(\mathbb E[V(t,I^m)+r_m]-V(t,I)\bigr),
\qquad \bar\lambda_m=\sum_w b_w\lambda_m(t,w).
$$
For an executable intervention $e$, pay its signed cash cost $c_e$ and update to $I_e$, including the cleared book and any observation from execution. The intervention value is
$$
(\mathcal M V)(t,I)=\max_e\{-c_e+\mathbb E[V(t,I_e)]\}.
$$
An offer that may be taken later remains a public state and affects future mark rates. Immediate execution is an intervention in this formulation.

Expanding one short interval of waiting yields $\partial_t V+\mathcal L_t V$. Where the value is differentiable, the local equations take the form
$$
\max\{\partial_t V+\mathcal L_t V,\ \mathcal M V-V\}=0.
$$
The waiting term is zero in a waiting region. The intervention term is zero where executing is optimal. At the state **after the last permitted action**, the terminal value is expected settlement. If there is a separate final take opportunity, take its maximum before applying settlement. This argument specifies the control equations for a given transition law. The two models below solve the decisions directly.[^control]


### Verification for admissible impulses

Suppose the belief and public state define a nonexplosive piecewise-deterministic Markov process under waiting. Assume bounded reward and integrable total absolute impulse and jump cash flows, a finite horizon, and admissible controls with finitely many impulses almost surely. Require a bounded candidate $v$ in the extended waiting generator domain with a true integrable compensated martingale along each waiting segment and enough integrability to telescope through random impulse counts. Assume $\partial_t v+\mathcal L_t v\le0$ and $v\ge\mathcal M v$ and that $v$ dominates the terminal settlement expectation. Then $v$ bounds the performance of every admissible control. The candidate plus earned cash has nonpositive conditional drift while waiting and nonpositive conditional mean jump at every impulse. Optional sampling on truncated impulse counts and uniform integrability (for example bounded $v$ and integrable total absolute cash flow) gives the bound at settlement.

If a feasible policy waits where the waiting residual is zero, takes a maximizing impulse when the intervention residual is zero, and stops with terminal equality, the same calculation gives equality and verifies optimality. This requires actual attainment, information-adapted intervention times and a nonaccumulating intervention path. The formal local maximum equation alone does not imply these. A finite intervention budget with attained maxima and well-defined first contact is one way of meeting the switching requirements. [Davis, piecewise-deterministic Markov processes](https://doi.org/10.1111/j.2517-6161.1984.tb01308.x) · [Explicit defended order regions](Defense.md).

## Inference from the duration of each book state

A standing bid and a fresh book after a reset have different paths to execution. If the reset requires a new quote before a fill, no-event intervals should be weighted by the survival law of that two-stage process. For a constant rate $\lambda$, an interval of length $t$ with event indicator $d$ contributes $\lambda^d e^{-\lambda t}$. Pooling intervals that have the same rate gives the log-likelihood $N\log\lambda-\lambda S$, where $N$ counts observed events and $S$ sums their exposure. For $S>0$ its maximizer is $N/S$, with the zero-count boundary at zero. Separate repost and fill states use separate exposure sums. When the reset choice depends on private state, the likelihood must also condition on the policy producing that state. [Public-belief models](../../CommonInformation.md).

When the opponent chooses whether to reset, the likelihood must come from seller incentives and buyer beliefs together. A follow-up solves a two-route setting in which a seller pays for a reset to make their quote credible. Allowing both price and repost time to be chosen would add another strategic margin. [Paid-reset signaling](../../StrategicSignals.md).

[^filter]: Each posterior divides a world-specific event likelihood by the mixture likelihood. The silence derivative follows from the quotient rule. The exact survival and mark posteriors of the two-world example are checked in [OrderFlow](../../proofs/Figgie/OrderFlow.lean).
[^control]: Conditional on waiting for $dt$, the chance of a single mark is $\bar\lambda_m\,dt+o(dt)$, and deterministic state motion contributes a directional derivative. The local equation assumes finite rates and well-defined admissible interventions. It is an argument for the displayed operator, with no global regularity claim about the value function.
