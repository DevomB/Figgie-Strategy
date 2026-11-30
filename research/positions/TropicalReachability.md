# Tropical geometry of the Figgie lead race

[Canonical parameters, admissibility and settlement](../../Figgie.md).

The [exact acquisition theorem](../../Reachability.md#the-entire-reachable-interval) says that with unrestricted sellers, $k^*=\lceil T(z)\rceil$, where $z_j=y_j-x+\eta$ is rival $j$'s deficit relative to the chosen lead target and
$$
T(z)=\max\left\{0,\ \max_{\varnothing\ne S\subseteq[r]} \frac{\sum_{j\in S}z_j}{|S|+1}\right\}.
$$
Use $\eta=1$ for the sole lead and $\eta=0$ for tie-or-better. The real-valued extension $T$ tracks how close the integer threshold is to moving by another purchase.

## The tropical polynomial and its chambers

Take $D=\operatorname{lcm}(2,3,\ldots,r+1)$. In the max-plus convention for tropical arithmetic, addition is maximum and multiplication is ordinary addition. Consequently $DT$ is a genuine tropical polynomial. Each rival set $S$ contributes a monomial with exponent vector $a_S=(D/(|S|+1))\mathbf1_S$. Include a constant monomial with exponent vector zero. The value is $\max_S a_S\cdot z$. [Maclagan and Sturmfels, Introduction to Tropical Geometry](https://doi.org/10.1090/gsm/161).

The polynomial is the support function of the convex hull of these exponent vectors. Maximizing a linear form over that hull gives the same answer as maximizing over the finite set. A region where one rival group is the binding constraint consists of the half-spaces $(a_S-a_R)\cdot z\ge0$ for all rival groups $R$. Where two maximizing monomials tie, a small perturbation can switch certificates. Inside a chamber with a unique winner $S$, increasing a rival's holding changes the continuous threshold at slope $1/(|S|+1)$ if that rival is in $S$, and slope zero otherwise. This is a sensitivity statement about the acquisition requirement. The boundaries at which an actual extra purchase becomes necessary come from rounding $T$ upward.

## Stability under concealed card movements

Fix the focal count and total goal inventory, and let $d=\tfrac12\lVert y-y'\rVert_1$ be the minimal number of cards reassigned between rivals. Moving one card from one rival to another changes the sum over any $S$ by at most one, so over $d$ moves it changes that sum by at most $d$. Every nonconstant affine form in $T$ has denominator at least two. Taking maxima preserves the resulting uniform bound:
$$
|T(y)-T(y')|\le d/2,\qquad
|k^*(y)-k^*(y')|\le\lceil d/2\rceil.
$$
The second inequality follows from $\lceil a+b\rceil\le\lceil a\rceil+\lceil b\rceil$. At two focal goal cards and an eight-card goal, the rival holdings $(4,1,1)$ and $(3,2,1)$ have thresholds $3/2$ and $1$. One hidden card movement attains both bounds. Zero-holding spectators leave the binding group unchanged in this witness. Under a common price per card this gives a corresponding bound on the change in minimum acquisition cost. Named-seller access constraints or discontinuous bonus dollars can produce different sensitivities. [Named-seller payout cliff](../../OptimalTransport.md#sharp-sensitivity-at-the-nominal-posterior).
