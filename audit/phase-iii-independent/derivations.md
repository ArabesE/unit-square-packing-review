# Critical estimates reconstructed independently

All constants below are independent of the packing, tile count and side length. Smoothing constants can depend on the one fixed profile. Write $S=\sqrt L$, $w=1+W/S$, $a_i=|d_i^4-1|/4$, and distinguish the original waste $W$ from the edited waste $W'$.

## Why a local void can pay an angle

A direct application of the 1978 lemma to pairs of **centers** at distance three would require a stronger hypothesis than the cited lemma supplies. Use the strip argument with the constants appropriate to this problem. In the frame of the center segment the two end caps have width one by the inscribed disks. Each longitudinal fiber joining the caps stays in the convex container. Every tile relevant to this rectangle meets the radius-four disk. All such unit tiles lie in a square of side twelve, so their number is at most 144. Project at most $4m$ vertices onto the transverse coordinate. Some middle half of the $4m+1$ equal bins contains no projected vertex of a relevant tile. This leaves a strip of width $h=1/(2(4m+1))$ with fixed affine upper and lower faces for every active section.

On this strip the order of the positive-width tile sections cannot reverse by continuity and disjoint interiors. If adjacent facing slopes differ by $d$, their nonnegative affine gap has integral at least $h^2 |d|/2$. The Cayley transform $P(s)=((1+is)/(1-is))^2$ has Lipschitz constant four on the entire real axis. This remains uniform for very steep faces. Faces perpendicular to the transverse axis occur at a vertex projection and cannot serve as graphs in the open strip. The gaps in the chain between the designated sections are actual void. Telescoping their fourth harmonics gives the local estimate, even allowing a factor $m$ when bounding each gap by the same void budget. Rotation of the frame multiplies every harmonic by the same unit scalar.

For a wall, append an aligned unit tile with center half a unit outward on the normal. A tile near a corner cannot produce a spurious charge beyond the second wall. Its entire starting cap is contained in the original box and the transverse coordinate stays fixed on each longitudinal fiber. Beyond the chosen wall the auxiliary tile covers the whole part being measured. This justifies charging the original void. Equal centers are either the same index or inconsistent with disjoint interiors. The formal local statements make no global low-waste hypothesis.

### An alternating-angle physical packing

The local estimate has to survive a family in which almost every gap is thin and neighboring angles have opposite signs. Choose a half-angle parameter $t>0$ tending to zero, set $c=(1-t^2)/(1+t^2)$, $s=2t/(1+t^2)$, and divide a square of side $12(c+s)$ into a $12$ by $12$ grid of cells of side $b=c+s$. In each cell put one centered unit square with direction $c+is$ or $c-is$, alternating like a checkerboard. Each rotated square fits in its own cell, so all contacts are admissible. Each cell has void $b^2-1=2cs$. A local box of side eight intersects at most 100 cells since $b\ge1$ for small positive $t$. Hence its void is at most $200cs$, even when the measurement box is clipped at a corner.

Adjacent fourth harmonics differ by $8cs|c^2-s^2|$. At the corner the fourth harmonic differs from the wall phase by $4cs$. Both discrepancies are of first order in the tilt. In particular, a uniform replacement of the local linear void charge by a power strictly greater than one fails along this family. Rational half-angle values yield wholly rational vertices. I clipped every square against the actual measurement boxes and computed both voids by exact polygon areas at three scales. The manuscript's two linear estimates survive. Along half-integer sides the same construction can be scaled in cell count: with $m$ cells in each direction choose $c+s=1+1/(2m)$. Its waste is $m+1/4$. Cancellation of signed tilts by itself gives no efficient half-integer counterexample. [Exact polygon test](checks/rotated-interface.py) · [measured ratios](logs/rotated-interface.log)

## A single cutoff controls edit cost and coefficient variation

Use normalized cell values $a=\sqrt L\,a_C$. For a cutoff $t$ write $H_t(a)=1_{a\ge t}$. There is an exact decomposition for $a\ge0$,
$$
 b_t(a)=a^2 1_{a<t}=\min(a,t)^2-t^2H_t(a).
$$
The continuous term is $2t$-Lipschitz. For neighboring cell values with nonnegative edge weights $c_e$, let $V=\sum c_e|a_e-b_e|$ and $P_t=\sum c_e|H_t(a_e)-H_t(b_e)|$. Integration over $D<t\le2D$ gives $\int P_t\,dt\le V$, including ties. At one and the same $t$, $P_t\le V/D$ and
$$
 \operatorname{Var}(b_t)\le2tV+t^2P_t\le8DV .
$$
This calculation applies to any finite graph and nonnegative lengths, including edges to exterior vertices of value zero. It was checked against Mathlib independently of the project's mesh modules in [Cutoff.lean](lean/Cutoff.lean).

For the geometric input take physical cell size in $[1/5,1/4]$. Representatives are maxima over closed-tile contacts, so a grazing high-inclination tile cannot disappear from the bound by having zero area in one cell. Neighbor and within-cell angle differences charge nearby original waste by the local estimates. Empty cells pay at least $s^2$; occupied cells have uniformly bounded multiplicity by disjoint unit areas. Radius-eight cell boxes have bounded overlap because $s\ge1/5$. Summing produces $O(W)$ unscaled jump. Scaling inclinations by $S$ and edge lengths by $s/L$ gives $V=O(w)$. Summing horizontal jumps from exterior zero controls each row maximum, and vertical jumps control column maxima. A tile center in cell $(j,k)$ has $a_i^2\le r_j t_k$ for the unscaled row and column maxima. Each center cell has bounded occupancy. Consequently $\sum_i a_i^2=O(W^2)$, without a transported path assumption.

Delete every original square meeting the one-mask and insert every integer unit square whose closure lies in that mask. A newly lost old point is within one tile diameter of an opposite color, using either its former tile or a candidate grid tile. An axis-parallel path of two segments encounters a boundary face, including an exterior face. The point lies in a side-eight box about such a face. Summing box areas costs at most $64$ per face even if the boundary repeatedly doubles back. Physical perimeter is $O(Lw/D)$; as $D\le S$, the old waste is absorbed in the same bound. Surviving tilts decrease in maximum, and refill adds zero energy. Off the mask the tile-to-cell squared-tilt error in physical units is at most $L|\alpha_i-\alpha_C|(\alpha_i+\alpha_C)$; the small-cell area is at most one and the tilts sum to at most one. Dividing by $L^2$ and summing gives $O(W/L)=O(w/S)$. On refill the two values vanish. The original row cap continues to hold, since the retained coefficient only decreases. This distinction saves the two powers of $w$ used in the final optimization.

## The signed balances and global errors

For a symmetric reference square and frequency $p$, the unshifted symbol is the product of the two sinc functions of the projected frequency. An independent way to recover the first moment is to differentiate the physical frequency integral under the finite-domain integral. At alignment one factor vanishes in an axial measurement and both vanish in the diagonal measurement. At the first zero its derivative gives the axial first moment $1/(i\,2\pi)$ after the half-cell shift. Along an oriented canonical edge $c+is$, $c\ge|s|$, $c^2+s^2=1$ and $\alpha=c|s|$. The axial mass is $-\alpha^2/2+O(\alpha^4)$. In the diagonal mass the two linear displacements give $(c-1+s)(c-1-s)=-\alpha^2+O(\alpha^4)$ and the product's Taylor error is $O(\alpha^3)$. Both signs of tilt give the same leading coefficient. The first moments vary by $O(\alpha)$ by bounded differentiation on the fixed square. A center shift contributes exactly its character. The diagonal center character is the product of the axial characters.

One can see the smoothing error without evaluating any test on an exceptional row. Regard every center point mass as coupled to uniform area on its own rescaled square, at displacement at most $1/L$. Translating a test kernel in $L^1$ costs at most displacement times $\|\nabla K_\eta\|_1$; the gradient version uses the Hessian. The integral Taylor formula counts the second moment of this same displacement. Normalizing the full physical balance by $1/L$ gives the following costs in the observation variable, on the entire plane.

| Operation | Bound before using the cutoff scales | Contribution |
|---|---|---|
| Omit the true void | $W'\|K_\eta\|_1/L$ | $w/D$ |
| Approximate tile mass | $L^{-1}\sum\alpha_i^3$ | $Dw^2/S$ |
| Approximate the first moment | $L^{-2}\|\nabla K_\eta\|_1\sum\alpha_i$ | $w/(S\eta)$ |
| Spread the leading mass over each tile | $L^{-2}\|\nabla K_\eta\|_1\sum\alpha_i^2$ | $w^2/(L\eta)$ |
| Second Taylor remainder and spreading a gradient | $O(N/L^3)\|\nabla^2 K_\eta\|_1$ | $1/(L\eta^2)$ |
| Replace tile energy by the retained cell coefficient | Macroscopic integrated density discrepancy | $w/S$ |
| Move the coefficient past the kernel | First spatial moment times total variation | $\eta Dw$ |

Here $N\le L^2$, $\sum\alpha_i^2=O(Lw^2)$ and $\sum\alpha_i\le\sqrt{N\sum\alpha_i^2}$. The derivative sign in testing $K_\eta(Z-X)$ in $X$ is the opposite of its derivative in $Z$.

A separate check of boundary forcing uses $I[g]=\int_0^1 e^{\lambda s}g(x-s)\,ds$, $B[g]=e^\lambda g(x-1)-g(x)$, and $\lambda=i2\pi L$. Two integrations by parts give $\lambda I[k]-B[k]=(B[k']+I[k''])/\lambda$. The axial container integral has a second nonoscillatory window of $L^1$ norm one. The diagonal factors have $L^1$ norm at most $(2\|k\|_1+\|k'\|_1)/|\lambda|$ apiece before the factor $L$. This pays $O(1/(L\eta^2))$ in both cases. Completing the axial signal with the exterior phases produces derivative $+B[k]$ times the transverse window. It cancels the boundary term and leaves the residual with sign $+\ i\pi\beta u_j$.

An alternative check completes the signal **before** moving $\beta$ through the kernel. The complete signal $f$ has norm at most one everywhere because the exterior and interior domains are disjoint. Since $\beta$ vanishes off the box, $\beta f=\beta m_j$. Thus the cost of both the ordinary commutator and the exterior term together is at most $\int |K(h)|\,\|\beta(\cdot-h)-\beta\|_1\,dh$. This depends only on the original mesh variation after the cutoff estimate. Arbitrary bounded measurable exterior phases, including infinite strips, are allowed. The independent Lean client proves the estimate using the project's mesh translation consequence. Specializing the exterior data to the paper's two constant half-strips identifies its convolution with the displayed primitive by Fubini. That last identification in this alternative proof is a mathematical derivation. The submitted proof separately formalizes the primitive, derivative, endpoints and wall product. [Exterior.lean](lean/Exterior.lean)

## Selection without matching rows to columns

Let $r_j$ denote the line integral of the appropriate residual modulus on an axial slice. Propagation gives $1-|u_j(X)|\le C r_j$ throughout the interior along that slice. This follows by differentiating $|u|^2$, where the real part of the imaginary potential vanishes, including at $u=0$. There is no derivative of $\beta$. Each physical slice integral used for propagation exists because the smooth field and derivative are bounded on the finite window and the coefficient is bounded and measurable.

There is also a covariance proof of the common-weight step. At an interior observation point put both phase variables equal to zero on missing mass and use the same normalized kernel law on all points. Then $\mathbb E[ZV]$ is exactly the mixed moment. Cauchy–Schwarz gives
$$
 |\mathbb E[ZV]|\ge |a||b|-
 \sqrt{(1-|a|^2)(1-|b|^2)},\qquad a=\mathbb E Z,\quad b=\mathbb E V .
$$
The inequality $2\sqrt{xy}\le x+y$ and $1-|a|^2\le2(1-|a|)$ imply the factor-two deficit bound in the paper. Restricting to ordinates in $G$ after smoothing does not alter this probability law. Choosing marginal laws separately would destroy the inequality, as the exact two-tile probe illustrates.

Write $B=Cw^2$ for the original good-row cap on $\beta$. Integrating the endpoint difference on $G$ gives $|G|\,|e^{2\pi i L}-1|\lesssim\|R_1\|_1+\int_G\int\beta$. The end strips cost at most $2\eta B |G|$. On the remaining slab integrate $\beta |u_{12}|$ using its global residual, and bound $\beta(1-|u_{12}|)$ by $CB(r_1(y)+r_2(x))$. The vertical cost integrates to at most $|G|\int r_2(x)\,dx$, including columns with large residual. No column selection or intersection of two separately large sets is required. With $|G|\ge1/4$ the result is $ |e^{2\pi i L}-1|\lesssim w^2(\mathcal E+\eta)$.

## Dependence on the fractional part and exponent

For $\delta\le\{L\}\le1-\delta$, the endpoint difference is at least $2\sin(\pi\delta)>0$, also for $\delta=1/2$. For $D=Kw^3$, $\eta=\varepsilon/(Kw^6)$, the exact normalized right-hand side without its absolute constant is
$$
 1/K+\varepsilon+\varepsilon/(Kw^4)+
 (Kw^7+w^3+Kw^9/\varepsilon)/S+
 \bigl((K/\varepsilon)w^{10}+(K/\varepsilon)^2w^{14}\bigr)/L .
$$
Choose $K,\varepsilon$ in terms of the wall lower bound. With $x=L^{1/18}$, $S=x^9$, $L=x^{18}$, the rest is small already for $1\le w\le t_\delta x$ with $t_\delta$ sufficiently small. In the formal proof the same strict budget enforces $D/S\le1/64$, before the cutoff is used. For $x\ge2/t_\delta$, a waste below $(t_\delta/2)L^{5/9}$ would put $w$ in this forbidden range. This establishes a uniform lower constant at fixed separation; the proof permits it to degenerate as $\delta\downarrow0$.
