# Using a quote reset to delay a rival fill

Use the [canonical state](../../Figgie.md) and the [waiting and impulse model](Filtering.md). A live rival order can cause settlement loss $L\ge0$. A feasible intervention changes its time-to-fill law and costs $c\ge0$, net of its own direct settlement benefit. Assume a single available reset, no new decision-relevant observations before the harmful fill, and settlement effects determined by whether that fill occurs.

## A reset that delays a rival fill

Let $S_0(t)$ be standing-order survival and let $S_1(a,\tau)$ be survival over the remaining $\tau=T-a$ conditional on a reset at elapsed time $a$. A scheduled reset acts only if the order has survived to $a$. Its gain versus never resetting is
$$
G(a)=L[S_0(a)S_1(a,T-a)-S_0(T)]-c S_0(a).
$$
This subtracts the cost on surviving paths and compares the two terminal survival probabilities. Every ordinary pure rule before the harmful fill gives a deterministic first reset time along the unique no-event history. Averaging over private randomization cannot improve on the best feasible schedule. The exact intervention test compares the maximum of $G$ (or its attainable supremum) with zero. With hidden or evolving loss, condition the loss and survival jointly instead of multiplying their unconditional means.

Suppose the old rate is $\lambda$ and the post-reset effective rate is $\mu$, $0<\mu<\lambda$, with fixed $L>0,c>0$. Express the gain in remaining time:
$$
G=e^{-\lambda T}\left[L(e^{(\lambda-\mu)\tau}-1)-c e^{\lambda\tau}\right].
$$
The derivative has the sign of $L(\lambda-\mu)-c\lambda e^{\mu\tau}$, strictly decreasing in $\tau$. The maximizing remaining time is
$$
\tau_*=\min\{T,\max\{0,\mu^{-1}\log(L(\lambda-\mu)/(c\lambda))\}\}.
$$
Act only for positive gain. Thus the schedule, when active, moves weakly later as cost rises and weakly earlier as loss rises. For $c=0$ and positive horizon, reset immediately; for $L=0$ there is no positive gain. If post-reset survival is never better, a positive fee cannot be recovered.

Existence of a profitable reset at a given $T$ is equivalent to
$$
c<L(e^{-\mu u}-e^{-\lambda u}),\quad
u=\min\{T,\log(\lambda/\mu)/(\lambda-\mu)\}.
$$
The sign of the gain depends on the survival difference at its maximum. Its derivative changes sign where $\lambda e^{-\lambda u}=\mu e^{-\mu u}$. In particular the sharp cost ceiling across all horizons is $L(1-\mu/\lambda)(\mu/\lambda)^{\mu/(\lambda-\mu)}$. An interior reset can have positive value when resetting immediately loses: choose $T$ beyond the maximizing effective window far enough that its survival difference has dropped below $c/L$. Once the maximizing schedule is interior, the gain viewed from the round start decreases with $T$ via the factor $e^{-\lambda T}$, because reaching that schedule is less likely. Increasing the time opportunity therefore does not give a general monotone ordering.

### Require a repost and then a fill

With repost rate $\alpha>0$ and fill rate $\beta>0$, independent exponential waits give
$$
S_1(\tau)=e^{-\alpha \tau}+
\int_0^\tau \alpha e^{-\alpha v}e^{-\beta(\tau-v)}\,dv.
$$
This is $(\beta e^{-\alpha\tau}-\alpha e^{-\beta\tau})/(\beta-\alpha)$ when the rates differ and $e^{-\beta\tau}(1+\beta\tau)$ when they agree. The derivative of the schedule gain with respect to $\tau$ has the sign of $L-c e^{\alpha\tau}$ for either rate case, by substituting the survival formula with $S_0=e^{-\beta t}$. For positive cost and loss the optimal remaining time is $\min\{T,\max\{0,\log(L/c)/\alpha\}\}$; the same zero comparison determines whether to reset. For a short window the new fill probability is $\alpha\beta\tau^2/2+O(\tau^3)$, while a standing order fills with probability $\beta\tau+O(\tau^2)$. The missing repost step changes the first-order local value of clearing the book. Multistage repost paths with an independent transient Markov phase have survival $\nu^\top e^{A\tau}\mathbf1$, where $A$ is the transient generator and $\nu$ the reset phase law. This follows by solving its finite forward equation. Multiple interior maxima can require comparing all stationary points and endpoints in the resulting schedule.

### Official settlement witness

If the focal player leads with $x$ and a rival at $x-1$ buys from another rival with no rival above $x-1$, the focal shares change from one to one half. Thus $L=B/2$, independent of the number of spectators under those inequalities. The official goal row $(3,2,2,1)$ realizes this event. When $\lambda=2\mu$, putting $v=e^{\mu\tau}$ gives the clipped quadratic $Lv-L-cv^2$ up to the positive factor $e^{-\lambda T}$. The Lean module verifies the quadratic schedule and the settlement witness. [MarketReset](../../proofs/Figgie/MarketReset.lean).
