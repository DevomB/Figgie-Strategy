# Danskin's theorem and the sensitivity of optimal policies

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A trader's problem at a belief $\mu$ is $\max_{a\in A}\langle u_a,\mu\rangle$ with $A$ finite. The value $W(\mu)=\max_a\langle u_a,\mu\rangle$ is piecewise linear and the optimal action is unique off a measure-zero set of ties, so the natural objects are the subdifferential of $W$ and the set-valued argmax. This chapter develops them, states exactly what can and cannot be concluded about the *action* as the belief moves, and separates sensitivity of a fixed-opponent optimum from sensitivity of an equilibrium.

## 1. Danskin's theorem, finite case

**Theorem 1 (directional derivative and subdifferential).** Let $A(\mu)=\arg\max_{a}\langle u_a,\mu\rangle$. For every direction $d$,
$$
W'(\mu;d):=\lim_{\epsilon\downarrow0}\frac{W(\mu+\epsilon d)-W(\mu)}{\epsilon}=\max_{a\in A(\mu)}\langle u_a,d\rangle,
$$
and
$$
\partial W(\mu)=\operatorname{conv}\{u_a:\ a\in A(\mu)\},
$$
the subdifferential in the sense of convex analysis. In particular $W$ is differentiable at $\mu$ iff the optimal action is unique, and then $\nabla W(\mu)=u_{a^\ast}$.

*Proof.* Each $\langle u_a,\cdot\rangle$ is affine, so $W$ is a maximum of finitely many affine functions: convex and positively homogeneous of degree one. For the directional derivative, $\frac{W(\mu+\epsilon d)-W(\mu)}{\epsilon}=\max_a\bigl[\langle u_a,d\rangle+\frac{\langle u_a,\mu\rangle-W(\mu)}{\epsilon}\bigr]$; the bracket is $\le0$ for all $a$ and equals $0$ exactly on $A(\mu)$ when $a\in A(\mu)$, while for $a\notin A(\mu)$ the negative term diverges as $\epsilon\downarrow0$, so the supremum is attained on $A(\mu)$ and equals $\max_{A(\mu)}\langle u_a,d\rangle$. The subdifferential formula follows from $W'(\mu;d)=\max_{s\in\partial W(\mu)}\langle s,d\rangle$ and the support function of a polytope. Differentiability holds iff that support function is linear, iff $A(\mu)$ is a singleton. $\square$

**Corollary 2 (support-function duality; chambers are normal cones).** $W$ is the support function of $P=\operatorname{conv}\{u_a:a\in A\}$. The chamber $C_a$ is the normal cone of $P$ at $u_a$ intersected with $\Delta$, and a tie $|A(\mu)|=k\ge2$ corresponds exactly to $\mu$ being normal to a face of dimension $k-1$.

*Proof.* $W(\mu)=\max_{u\in P}\langle u,\mu\rangle$ is the support function; the maximising set is the exposed face in direction $\mu$, and the set of directions exposing a given point is its normal cone. $\square$

Corollary 2 is the structural reason chambers are polyhedra ([DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 1) and the reason the number of chambers equals the number of *vertices* of $P$ that are exposed by some belief direction — not the number of actions: an action whose payoff vector is a convex combination of others is never uniquely optimal.

## 2. Envelope theorem for parameter paths

**Theorem 3 (path derivative).** Let $\theta\mapsto\mu(\theta)$ be differentiable and let $a\in A(\mu(\theta_0))$. Then
$$
\frac{d}{d\theta}W\bigl(\mu(\theta)\bigr)\Big|_{\theta=\theta_0}=\bigl\langle u_a,\mu'(\theta_0)\bigr\rangle,
$$
independently of which optimal $a$ is chosen, and $W\circ\mu$ is differentiable even where $W$ is not.

*Proof.* $W(\mu(\theta))=\langle u_a,\mu(\theta)\rangle$ on a neighbourhood of $\theta_0$ for each fixed $a\in A(\mu(\theta_0))$ — the inequality $\langle u_a-u_b,\mu(\theta)\rangle\ge0$ persists locally by continuity — so the derivative is the stated one and the value does not depend on the selection. $\square$

This is Danskin's envelope theorem in its simplest form and it is what licenses "the value's derivative is the payoff vector of any optimal action". It is *not* a statement about the derivative of the action: the action is locally constant, jumps at ties, and its derivative is zero wherever it exists.

## 3. The argmax correspondence

**Theorem 4 (upper hemicontinuity).** $A:\Delta\rightrightarrows A$ is upper hemicontinuous, compact-valued and has closed graph; each $C_a=A^{-1}(a)$ is closed and convex. If $A(\mu)$ is a singleton on a neighbourhood, the selection is locally constant.

*Proof.* $\langle u_a,\cdot\rangle$ is continuous and the maximiser of a continuous function over a compact set is upper hemicontinuous with compact values (Berge's maximum theorem in the finite case); the graph is closed because the inequalities are closed. Convexity of $C_a$ is linearity of the constraints. $\square$

Upper hemicontinuity is one-sided: a sequence of beliefs converging to a tie can have the action oscillate, and no selection is continuous at a tie unless a tie-breaking rule is imposed. Any claim of the form "the optimal strategy is continuous in the belief" is false without such a rule; what is true is that the *value* is continuous (indeed Lipschitz) and the correspondence is upper hemicontinuous.

## 4. Monotone beliefs do not give monotone actions

A frequent and false inference is: if the belief moves in a direction that makes every increasing payoff more valuable — first-order stochastic dominance — then the optimal action moves monotonically.

**Theorem 5 (no monotone comparative statics without single crossing).** There are actions and an FOSD-increasing path $\mu(t)$ along which the optimal action is $a$, then $b$, then $a$ again.

*Witness.* $\Omega=\{1,2,3\}$, $\mu(t)=\bigl((1-t)^2,\,2t(1-t),\,t^2\bigr)$ for $t\in[0,1]$, which is FOSD-increasing because $\mathbb P(\omega\ge2)=2t-t^2$ and $\mathbb P(\omega\ge3)=t^2$ both increase. Let
$$
u_a=(2,2,1),\qquad u_b=(1,4,0),\qquad u_c=(1,0,1).
$$
At $t=\tfrac14$, $\mu=(\tfrac{9}{16},\tfrac38,\tfrac1{16})$: $\langle u_a,\mu\rangle=\tfrac{31}{16}$, $\langle u_b,\mu\rangle=\tfrac{21}{16}$, $\langle u_c,\mu\rangle=\tfrac{10}{16}$, so $a$ is strictly optimal. At $t=\tfrac12$, $\mu=(\tfrac14,\tfrac12,\tfrac14)$: values $\tfrac74,\tfrac94,\tfrac12$, so $b$ is strictly optimal. At $t=\tfrac{9}{10}$, $\mu=(\tfrac1{100},\tfrac{18}{100},\tfrac{81}{100})$: values $\tfrac{119}{100},\tfrac{73}{100},\tfrac{82}{100}$, so $a$ is strictly optimal again.

*Why the standard argument fails.* Monotone comparative statics needs a single-crossing condition between the parameter and the payoff differences, not monotonicity of the belief. Here no parameter enters the payoffs, and the belief path is not a straight line: along a *straight* line, by contrast, recurrence is impossible, because $t\mapsto W(\mu_0+td)$ is convex, so $\{t:a\in A(\mu_0+td)\}$ is an interval for every $a$.

The Figgie reading: a belief can become monotonically more favourable to a suit and yet make the trader switch from bidding to passing and back, because the switch depends on the *shape* of the posterior over all four holdings, not on a one-dimensional summary. Comparative statics of strategies require single crossing in the payoff differences (Topkis, Milgrom–Shannon), and a Figgie payoff array must be checked against that hypothesis, not assumed to satisfy it.

## 5. Sensitivity to the model, not the belief

Write $\mu$ for the belief fed to the decision and $\hat\mu$ for the true one. Then
$$
|W(\mu)-W(\hat\mu)|\le\max_a\lVert u_a\rVert_\infty\,\lVert\mu-\hat\mu\rVert_1
$$
by Hölder, and the bound is attained when the difference is concentrated on the coordinate where the optimal payoff vectors differ most. This is the exact linear rate; the exponential rate of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Corollary 8 applies only when the error is measured in the Hilbert metric. Under payoff perturbations $u_a\mapsto u_a+\epsilon\xi_a$,
$$
|W_{\epsilon}(\mu)-W(\mu)|\le\epsilon\max_a\lvert\langle\xi_a,\mu\rangle\rvert,
$$
and the derivative in $\epsilon$ at $\epsilon=0$ is $\langle\xi_{a^\ast},\mu\rangle$ for any $a^\ast\in A(\mu)$ — the same envelope argument as Theorem 3, applied to the payoff parameter instead of the belief.

## 6. Fixed opponent versus equilibrium

Everything above is a statement about one player facing a *fixed* payoff array. In a strategic setting the payoff array depends on the opponents' strategies $\sigma_{-i}$, so the object is a correspondence
$$
\Theta\ni\theta\ \longmapsto\ \mathrm{Eq}(\theta)\subseteq\prod_i\Delta(A_i),
$$
and the sensitivity question is whether $\mathrm{Eq}$ is upper hemicontinuous and how far it can move. Berge's theorem gives upper hemicontinuity of each best-response correspondence when payoffs are continuous and action sets compact, and Kakutani gives nonemptiness of the fixed-point set; the quantitative version — a Hausdorff bound in terms of the payoff perturbation — is [the perturbation theory](PerturbationTheory.md). The distinction matters for every comparative-statics claim in this monograph: a statement proved with $u_a$ fixed says nothing about what happens when a rival changes its quote in response, and the two can have opposite signs.

[Danskin, The theory of max-min](https://doi.org/10.1007/BFb0065791) · [Berge, Topological Spaces](https://doi.org/10.1016/C2013-0-03075-3) · [Milgrom and Shannon, Monotone comparative statics](https://doi.org/10.2307/2951675) · [Topkis, Supermodularity and Complementarity](https://doi.org/10.1515/9781400822539).
