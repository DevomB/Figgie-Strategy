# Danskin's theorem and the sensitivity of optimal policies

[Canonical parameters, admissibility and settlement](../../Figgie.md).

A trader's problem at a belief $\mu$ is $\max_{a\in A}\langle u_a,\mu\rangle$ with $A$ finite. The value $W(\mu)=\max_a\langle u_a,\mu\rangle$ is a maximum of finitely many affine functions, hence convex and piecewise linear, and the optimal action is unique off a set of ties of empty interior. The natural objects are therefore the subdifferential of $W$ and the set-valued argmax — not a derivative of the policy, which need not exist. This chapter states exactly what can and cannot be concluded about the action as the belief moves, and separates sensitivity of a fixed-opponent optimum from sensitivity of an equilibrium.

## 1. Danskin's theorem, finite case

Let $A(\mu)=\arg\max_{a\in A}\langle u_a,\mu\rangle$.

**Theorem 1 (one-sided directional derivatives).** For every $d$,
$$
D_+W(\mu;d):=\lim_{\epsilon\downarrow0}\frac{W(\mu+\epsilon d)-W(\mu)}{\epsilon}=\max_{a\in A(\mu)}\langle u_a,d\rangle,
\qquad
D_-W(\mu;d):=\lim_{\epsilon\downarrow0}\frac{W(\mu)-W(\mu-\epsilon d)}{\epsilon}=\min_{a\in A(\mu)}\langle u_a,d\rangle=-D_+W(\mu;-d) .
$$
Both limits exist, and $W$ is directionally differentiable everywhere with these one-sided derivatives. The two-sided derivative exists iff the max and the min agree. The definition of $D_-$ is the *left* derivative in the standard sense, $\lim_{h\uparrow0}\bigl(W(\mu+hd)-W(\mu)\bigr)/h$: the numerator is $W(\mu)-W(\mu-\epsilon d)$ with $\epsilon>0$, not $W(\mu-\epsilon d)-W(\mu)$, which is its negative.

*Proof.* For $\epsilon>0$,
$$
\frac{W(\mu+\epsilon d)-W(\mu)}{\epsilon}=\max_a\Bigl[\langle u_a,d\rangle+\frac{\langle u_a,\mu\rangle-W(\mu)}{\epsilon}\Bigr].
$$
The bracket is $\le0$ for every $a$, and for $a\in A(\mu)$ it equals $\langle u_a,d\rangle$. For $a\notin A(\mu)$ the second term tends to $-\infty$, so the maximum is eventually attained on $A(\mu)$ and converges to $\max_{A(\mu)}\langle u_a,d\rangle$. For the left derivative, $\epsilon>0$ and
$$
W(\mu)-W(\mu-\epsilon d)=\max_a\Bigl[\epsilon\langle u_a,d\rangle+\bigl(\langle u_a,\mu\rangle-W(\mu)\bigr)\Bigr],
$$
so the maximum is again eventually attained on $A(\mu)$, where it equals $\epsilon\langle u_a,d\rangle$; dividing by $\epsilon$ and noting that $\max_{a\in A(\mu)}(-\langle u_a,d\rangle)=-\min_{a\in A(\mu)}\langle u_a,d\rangle$ gives the stated value. Equivalently $D_-W(\mu;d)=-D_+W(\mu;-d)$, the standard relation between the one-sided derivatives. $\square$

**Theorem 2 (differentiability: payoff vectors, not labels).** $W$ is differentiable at $\mu$ **iff** all optimal actions share one payoff vector, i.e.\ $\operatorname{conv}\{u_a:a\in A(\mu)\}$ is a single point. Then $\nabla W(\mu)$ is that vector. In particular $W$ may be differentiable at a point where several distinct *actions* are optimal — precisely when they are payoff-identical — and it is never differentiable at a point where two optimal actions have different payoff vectors.

*Proof.* By Theorem 1 the two-sided derivative exists for every $d$ iff $\langle u_a,d\rangle$ is independent of $a\in A(\mu)$ for every $d$, i.e.\ iff $u_a-u_b\perp d$ for all $a,b\in A(\mu)$ and all $d$, i.e.\ iff $u_a=u_b$ on $A(\mu)$. The value of $\nabla W$ then follows from Theorem 1 with $d=e_\omega$. $\square$

The distinction matters for tie-breaking: a protocol that names one of two payoff-identical actions is naming the same decision twice, and no sensitivity statement about "the policy" can distinguish them. It is the reason the robustness radius of [DecisionRobustness](DecisionRobustness.md) Proposition 8 separates $R_{\text{lab}}$ from $R_{\text{val}}$.

**Corollary 3 (subdifferential and support function).**
$$
\partial W(\mu)=\operatorname{conv}\{u_a:a\in A(\mu)\}
$$
in the sense of convex analysis on $\mathbb R^\Omega$; $W$ is the support function of $P=\operatorname{conv}\{u_a:a\in A\}$; the chamber $C_a$ is the normal cone $N_P(u_a)$ intersected with $\Delta$; and if $\lvert A(\mu)\rvert=k$ then $\mu$ is normal to the face $F(\mu)=\operatorname{conv}\{u_a:a\in A(\mu)\}$ of $P$, which is *exposed* by $\mu$, and
$$
\dim F(\mu)=\operatorname{rk}_{\mathrm{aff}}\{u_a:a\in A(\mu)\}-1\le k-1,
$$
with equality iff the optimal payoff vectors are affinely independent.

*Proof.* $W(\mu)=\max_{u\in P}\langle u,\mu\rangle$ is a support function, so $\partial W(\mu)=\{u\in P:\langle u,\mu\rangle=W(\mu)\}=F(\mu)$, and $F(\mu)$ is exposed by $\mu$; the normal cone of $P$ at a point being the set of directions exposing it gives the chamber description. The dimension statement is the definition of affine rank; the inequality is the general bound for $k$ points. $\square$

Two consequences replace the earlier dimension claim: a tie between $k$ actions gives a face of dimension $k-1$ **only** in general position, and a tie between actions with identical payoff vectors gives a face of dimension $0$ whatever $k$ is. The number of chambers is the number of vertices of $P$ exposed by some direction in $\Delta$ — not the number of actions, since an action whose payoff vector is a convex combination of others is never uniquely optimal.

**Proposition 4 (relative and ambient subdifferentials).** Write $\mathbf 1=(1,\dots,1)$ and $T=\{\delta:\sum_\omega\delta_\omega=0\}$ for the tangent space of the simplex. Then

1. the *ambient* subdifferential is $\partial W(\mu)=\operatorname{conv}\{u_a:a\in A(\mu)\}\subseteq\mathbb R^\Omega$;
2. the *relative* subdifferential on $\Delta$ is its image under the orthogonal projection onto $T$,
$$
\partial_\Delta W(\mu)=\bigl\{\pi(u_a):a\in A(\mu)\bigr\},\qquad \pi(u)=u-\tfrac1N\langle u,\mathbf 1\rangle\mathbf 1,
$$
and for every $d\in T$ the two support functions agree: $\max_{s\in\partial W(\mu)}\langle s,d\rangle=\max_{s\in\partial_\Delta W(\mu)}\langle s,d\rangle=D_+W(\mu;d)$.

*Proof.* The projection is self-adjoint and fixes $T$ pointwise, so $\langle\pi(u),d\rangle=\langle u,d\rangle$ for $d\in T$. $\square$

The distinction is not pedantry: a stationarity condition written $\mathbf 0\in\partial W(\mu)$ is never satisfied at an interior belief of a nondegenerate Figgie problem (the payoffs are positive), whereas the correct first-order condition on the simplex is $\mathbf 0\in\partial_\Delta W(\mu)$, i.e.\ the projected payoff vectors straddle the origin. Every "gradient equals zero" statement in this repository is to be read through $\pi$.

## 2. Parameter paths: one-sided derivatives, and when the envelope theorem holds

**Theorem 5 (the value along a differentiable path).** Let $\theta\mapsto\mu(\theta)$ be differentiable at $\theta_0$ with value in $\Delta$, and put $A^\ast=A(\mu(\theta_0))$. Then
$$
D_+W\bigl(\mu(\theta_0)\bigr)=\max_{a\in A^\ast}\bigl\langle u_a,\mu'(\theta_0)\bigr\rangle,
\qquad
D_-W\bigl(\mu(\theta_0)\bigr)=\min_{a\in A^\ast}\bigl\langle u_a,\mu'(\theta_0)\bigr\rangle .
$$

*Proof.* Apply Theorem 1 with $d=\mu'(\theta_0)$: the increments $\mu(\theta_0+h)-\mu(\theta_0)=h\mu'(\theta_0)+o(h)$ give the same limits as $\epsilon\downarrow0$. $\square$

**Corollary 6 (differentiability along the path).** $W\circ\mu$ is differentiable at $\theta_0$ **iff** $\langle u_a,\mu'(\theta_0)\rangle$ is the same for all $a\in A^\ast$ — in particular whenever the path is tangent to the tie face, i.e.\ $\langle u_a-u_b,\mu'(\theta_0)\rangle=0$ for all $a,b\in A^\ast$ — and then the derivative is $\langle u_a,\mu'(\theta_0)\rangle$ for any $a\in A^\ast$.

**Counterexample 7 (a differentiable path with a non-differentiable value).** The previous version of this chapter asserted that $W\circ\mu$ is differentiable at every differentiable path, "independently of which optimal action is chosen". That is false. Take $\Omega=\{1,2\}$, $u_a=(1,0)$, $u_b=(0,1)$, $\mu(\theta)=\bigl(\tfrac12+\theta,\tfrac12-\theta\bigr)$, $\theta_0=0$. Then $A^\ast=\{a,b\}$, $\mu'(0)=(1,-1)$, and
$$
W\bigl(\mu(\theta)\bigr)=\tfrac12+\lvert\theta\rvert ,
$$
whose right derivative at $0$ is $+1=\langle u_a,\mu'\rangle$ and left derivative $-1=\langle u_b,\mu'\rangle$. Choosing $a$ gives the right derivative and choosing $b$ gives the left one; neither is *the* derivative. The failure is generic in the sense that a path crossing a tie transversally has unequal one-sided derivatives on the two sides, and the tie set has codimension one in $\Delta$.

**Theorem 8 (the envelope theorem, correctly stated).** If $\theta\mapsto\mu(\theta)$ is differentiable at $\theta_0$ and $\mu(\theta_0)\in\operatorname{ri}C_a$ with $a$ the unique maximiser of $\langle\cdot,\mu(\theta_0)\rangle$ over $A$ up to payoff-identical actions, then
$$
\frac{d}{d\theta}W\bigl(\mu(\theta)\bigr)\Big|_{\theta=\theta_0}=\bigl\langle u_a,\mu'(\theta_0)\bigr\rangle .
$$

*Proof.* By hypothesis $\langle u_a-u_b,\mu(\theta_0)\rangle>0$ for every $b$ with $u_b\ne u_a$, so by continuity $a$ remains optimal on a neighbourhood of $\theta_0$, where $W(\mu(\theta))=\langle u_a,\mu(\theta)\rangle$. $\square$

This is Danskin's envelope theorem in its valid form, and it is what licenses "the value's derivative is the payoff vector of the optimal action" — *on the relative interior of a chamber*, not at a tie. It is never a statement about the derivative of the action: the action is locally constant on a chamber, jumps across a tie, and has no derivative at the jump.

## 3. The argmax correspondence

**Theorem 9 (upper hemicontinuity).** $A:\Delta\rightrightarrows A$ is upper hemicontinuous with compact, nonempty values and closed graph; each $C_a=A^{-1}(a)$ is closed and convex. If $A(\mu)$ is a singleton on a neighbourhood of $\mu$, the selection is locally constant.

*Proof.* Berge's maximum theorem applies to the continuous map $(a,\mu)\mapsto\langle u_a,\mu\rangle$ on the compact finite set $A$; the graph is closed because the defining inequalities are closed; convexity of $C_a$ is linearity of the constraints. $\square$

**Corollary 10 (no continuous selection at a tie).** If $\mu_0$ is a tie between $a$ and $b$ with $u_a\ne u_b$, then no selection $\mu\mapsto a(\mu)\in A(\mu)$ defined on a neighbourhood of $\mu_0$ is continuous at $\mu_0$.

*Proof.* Take $\mu_k^\pm=\mu_0\pm\epsilon_k(u_a-u_b)$ normalised into $\Delta$: at $\mu_k^+$ action $a$ is strictly better and at $\mu_k^-$ action $b$ is, and both converge to $\mu_0$. $\square$

Upper hemicontinuity is one-sided: the action can oscillate as beliefs converge to a tie, so no tie-breaking rule — first index, lexicographic, randomised — produces a continuous policy. What is true is that the *value* is continuous (indeed Lipschitz, §5) and the correspondence is upper hemicontinuous. A statement of the form "the optimal strategy is continuous in the belief" is false without further structure, and randomisation does not repair it: a randomised policy $\sigma(\mu)\in\Delta(A)$ optimal at $\mu$ can be chosen continuously only by choosing a fixed optimal mixture on the tie set, which is a different object from a continuous selection of actions.

## 4. Monotone beliefs do not give monotone actions

A frequent and false inference is: if the belief moves in a direction that makes every increasing payoff more valuable — first-order stochastic dominance — then the optimal action moves monotonically.

**Theorem 11 (no monotone comparative statics without single crossing).** There are an action menu and an FOSD-increasing path $\mu(t)$ along which the optimal action is $a$, then $b$, then $a$ again.

*Witness.* $\Omega=\{1,2,3\}$, $\mu(t)=\bigl((1-t)^2,\,2t(1-t),\,t^2\bigr)$ for $t\in[0,1]$, which is FOSD-increasing because $\mathbb P(\omega\ge2)=2t-t^2$ and $\mathbb P(\omega\ge3)=t^2$ both increase in $t$. Let
$$
u_a=(2,2,1),\qquad u_b=(1,4,0),\qquad u_c=(1,0,1).
$$
At $t=\tfrac1{10}$, $\mu=\bigl(\tfrac{81}{100},\tfrac{18}{100},\tfrac1{100}\bigr)$: $\langle u_a,\mu\rangle=\tfrac{199}{100}$, $\langle u_b,\mu\rangle=\tfrac{153}{100}$, $\langle u_c,\mu\rangle=\tfrac{82}{100}$, so $a$ is strictly optimal. At $t=\tfrac12$, $\mu=\bigl(\tfrac14,\tfrac12,\tfrac14\bigr)$: values $\tfrac74,\tfrac94,\tfrac12$, so $b$ is strictly optimal. At $t=\tfrac9{10}$, $\mu=\bigl(\tfrac1{100},\tfrac{18}{100},\tfrac{81}{100}\bigr)$: values $\tfrac{119}{100},\tfrac{73}{100},\tfrac{82}{100}$, so $a$ is strictly optimal again. Hence the optimal action is $a,b,a$ along an FOSD-increasing path.

*Why the standard argument fails.* Monotone comparative statics needs a single-crossing condition between the decision parameter and the payoff differences, not monotonicity of the belief. Here no parameter enters the payoffs and the belief path is not a line in the payoff-difference coordinates: the difference $\langle u_b-u_a,\mu(t)\rangle=-1+6t-6t^2$ is a concave quadratic with zeros at $t=\tfrac12\pm\tfrac1{2\sqrt3}$, positive exactly between them, so the crossing pattern is forced by the shape of the path and not by the ordering. Along a *straight* line, by contrast, recurrence is impossible: $t\mapsto W(\mu_0+td)$ is convex, so $\{t:W(\mu_0+td)=\langle u_a,\mu_0+td\rangle\}$ is a convex subset of $\mathbb R$, an interval, for every $a$.

The Figgie reading: a belief can become monotonically more favourable to a suit and yet make the trader switch from bidding to passing and back, because the switch depends on the shape of the posterior over all holdings, not on a one-dimensional summary. Comparative statics of strategies require single crossing in the payoff differences (Topkis, Milgrom–Shannon, in the form stated by those authors for a parameter in the payoff and a lattice in the action; action sets here are finite and unordered, so the hypothesis must be checked, not assumed). A Figgie payoff array must be checked against that hypothesis; it does not satisfy it automatically.

## 5. Sensitivity to the model, not the belief

Write $\mu$ for the belief fed to the decision and $\hat\mu$ for the true one. Then
$$
\bigl\lvert W(\mu)-W(\hat\mu)\bigr\rvert\le\Bigl(\max_a\lVert u_a\rVert_\infty\Bigr)\lVert\mu-\hat\mu\rVert_1,
$$
by Hölder applied to the maximising action at each of the two beliefs, and the constant is sharp: choose $\mu,\hat\mu$ differing in a single coordinate $\omega^\ast$ on which $\lVert u_{a^\ast}\rVert_\infty$ is attained, with $a^\ast$ optimal at both. This is the exact linear rate in total variation; the exponential rate of [DecisionBoundaryGeometry](DecisionBoundaryGeometry.md) Theorem 9 applies only when the error is measured in the Hilbert metric, and no rate at all holds for an unrestricted Hilbert-measured error near the boundary of the simplex.

Under payoff perturbations $u_a\mapsto u_a+\epsilon\xi_a$,
$$
\bigl\lvert W_\epsilon(\mu)-W(\mu)\bigr\rvert\le\epsilon\max_a\bigl\lvert\langle\xi_a,\mu\rangle\bigr\rvert,
$$
with equality iff some optimal $a^\ast$ attains the maximum, and the derivative in $\epsilon$ at $\epsilon=0$ is $\langle\xi_{a^\ast},\mu\rangle$ for every $a^\ast\in A(\mu)$ — the same envelope argument as Theorem 8, with the payoff as the parameter, valid because $\epsilon\mapsto W_\epsilon(\mu)$ is convex in $\epsilon$ and its derivative is the max over the optimal set.

Note the asymmetry between the two perturbations: a belief perturbation enters every payoff linearly and gives a Lipschitz bound with constant $\max_a\lVert u_a\rVert_\infty$, whereas a payoff perturbation enters through the *contrast* between actions and has the derivative $\langle\xi_{a^\ast},\mu\rangle$ for any optimal $a^\ast$ — constant across the optimal set by Theorem 2's criterion, since the difference $\langle\xi_a-\xi_b,\mu\rangle$ is only constrained by optimality in the limit. Sensitivity of the optimised value and sensitivity of the action payoffs are different objects, and the quantitative link between them is [PerturbationTheory](PerturbationTheory.md) Theorem 3.

## 6. Fixed opponent versus equilibrium

Everything above is a statement about one player facing a *fixed* payoff array. In a strategic setting the payoff array depends on the opponents' strategies $\sigma_{-i}$, so the object is a correspondence
$$
\Theta\ni\theta\ \longmapsto\ \mathrm{Eq}(\theta)\subseteq\prod_i\Delta(A_i).
$$
Berge's theorem gives upper hemicontinuity of each best-response correspondence when payoffs are continuous and action sets compact, and Kakutani gives nonemptiness of the fixed-point set when the game is finite; the quantitative version — a Hausdorff bound in terms of the payoff perturbation — is [the perturbation theory](PerturbationTheory.md). The distinction matters for every comparative-statics claim in this monograph: a statement proved with $u_a$ fixed says nothing about what happens when a rival changes its quote in response, and the two can have opposite signs. Nothing in §1–§5 survives as an equilibrium statement without a separate fixed-point argument, and §3's failure of continuous selection is exactly what makes the fixed-point argument necessary rather than routine.

[Danskin, The theory of max-min](https://doi.org/10.1007/BFb0065791) · [Berge, Topological Spaces](https://doi.org/10.1016/C2013-0-03075-3) · [Milgrom and Shannon, Monotone comparative statics](https://doi.org/10.2307/2951675) · [Topkis, Supermodularity and Complementarity](https://doi.org/10.1515/9781400822539).
