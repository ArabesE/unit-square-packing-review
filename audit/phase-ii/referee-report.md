# Independent mathematical referee report

> Principal-theorem extract from the Phase II AI audit, 28 November 2026. The following excerpts preserve their historical verdict and notation. The [subsequent formal audit](../phase-iii-independent/referee-report.md) records the completed Lean proof. Sections devoted to separate results and experiments are outside this extract.

## Decision

**I classify the unrestricted $5/9$ lower bound as independently verified by rigorous mathematical reasoning.** The argument below gives the deductions from the published Roth–Vaughan local lemma to the uniform lower bound. The step that makes the exponent possible is the use of a coefficient controlled on a positive measure of entire rows, followed by integration of a nonnegative coherence defect. No uniform small-error estimate on the individual chosen rows is required. In particular the deduction excludes a uniform $O(\sqrt L)$ upper bound, already for half-integer sides.

**The complete packing theorem has no Lean certificate in this audit.** The included project defines the unrestricted extremal problem and checks several of the delicate implications, including the exact integral over the rotated planar tile, the common-measure inequality, the two axial boundary signs, the transport estimate on a partitioned row, the selected-set integral inequality and the algebra of the full error budget. The unformalized chain includes the geometric surgery and its analytic coupling to the residual equations.

I found one incorrect citation locator and several places where the written justification benefits from explicit details. I found no mathematical counterexample to a stated main theorem. The positive verdict rests on the derivations, including estimates against arbitrary translated test kernels. The computational audit serves a different purpose. The literature assessment supports apparent novelty of the principal conclusion within the searched record. Absolute priority remains undetermined.

### Verdicts by claim

| Claim | Correctness classification | Originality assessment |
|---|---|---|
| Unrestricted (1), fixed separation $0<\delta\le 1/2$, including half-integers | Independently verified by rigorous mathematical reasoning | Improves the verified published lower exponent in this regime. No equivalent result located. |
| Main §§1–2, modified packing and three global smoothed estimates | Independently verified by rigorous mathematical reasoning | Path charging is prior work. The particular cutoff, coefficient and three equations appear distinctive. |
| Exact tile symbol in orthonormal edge coordinates and common-positive-measure coherence inequality | Fully formally verified in the formulations specified below | Fourier transform of a rectangle and the moment inequality are elementary. Their conjunction in this problem is consequential. |
| Main §3, restriction to selected original rows, and §4, quantitative conclusion | Independently verified by rigorous mathematical reasoning | The selection and the quantitative balance are the relevant contribution. |

## Geometric input and the cutoff

For each packing of $N$ squares let $W=L^2-N$. Arbitrary unit complex directions cover all rotations. A reflected square is also represented by a rotation as a set. Contacts have zero area. Area bounds $N\le\lfloor L^2\rfloor$, so even if one allows arbitrary families they are finite. The possible counts form a nonempty finite set. Minimization of waste is therefore attained. Uniformity means that for each fixed $\delta$ the same two constants work for every eligible real side and every packing.

**Citation correction.** The path bound is Proposition **19** in the linked CCCG proceedings PDF. The grid cover is Proposition 17, the local disk lemma is Lemma 18 and Proposition 20 uses the wall. In the arXiv v1 PDF the corresponding numbers are 21, 19, 20 and 22 respectively. In the v1 HTML the path bound is Proposition 2 and surgery is Proposition 3. The main manuscript §1 and references.md label the conference path citation “Proposition 21.” The underlying result applies. Roth and Vaughan, pp. 172–173, allow either a packed tile or $S_0$, the container boundary, as the second object, at distance at most one. Their definitions use precisely disjoint interiors and absolute inclination modulo quarter-turns. Their local argument does not use separation of the fractional part. [CCCG proceedings](https://cccg-wads-2025.eecs.yorku.ca/cccg-papers/7B3.pdf) · [Bui v1 HTML](https://arxiv.org/html/2504.09489v1) · [Roth and Vaughan](https://api.crossref.org/works/10.1016/0097-3165%2878%2990005-5)

One can check uniformity of the path input directly. Unless a radius-$1/4$ disk along the path already contains the required waste, each such disk meets a tile or the exterior of the container. From a sample point take the *last* later path point within distance $1/2$, stopping at the endpoint. The nonterminal sample points are $1/2$-separated and consecutive points are at distance at most $1/2$. Assign the prescribed endpoint objects and nearby objects to the intermediate samples. Consecutive distinct objects are at distance at most one. For distinct interiors, the closest approach of the filled objects can be realized on their boundaries. The local disk lemma pays a fixed multiple of each angle change inside a fixed enlargement of the corresponding sample. The same conclusion holds when one object is the exterior. Separation gives bounded overlap of the enlarged disks in the plane, independently of path length or self-approaches. The triangle inequality for orientation modulo $\pi/2$ bounds the endpoint difference. Segments initiated at a tile center may be trimmed to its boundary. This also explains why the row-to-wall charge has a constant independent of $L$.

Put $s=L/\lceil L\rceil\in(1/2,1]$ and use a mesh of physical side $s$. A tile meeting a mesh cell has its center in a fixed enlargement of the cell. Disjoint radius-$1/2$ incircles bound the number of such tiles by an absolute constant. Joining representatives of adjacent nonempty cells costs their angle difference in a fixed enlargement. Comparing every tile in a cell to its representative costs the same way. Multiple comparisons per cell are bounded. A vacant cell pays for its incident jumps from its area $s^2$, and an exterior edge uses a short path to the wall. Summing proves both the edge variation estimate and main (2). This argument works even for tiny positive overlaps. Charging proportional to the area of such a sliver would have been insufficient.

Let $r_j$ and $t_l$ be row and column maxima over tile centers. Horizontal tubes to the wall have bounded multiplicity across rows regardless of the chosen abscissae. Vertical tubes have the corresponding property across columns. Thus $\sum_j r_j,\sum_l t_l\le CW$. Each center contributes $\alpha_i^2\le r_jt_l$ and there are boundedly many per cell. Hence $\sum\alpha_i^2\le CW^2$. For representative row maxima the centers may be displaced by at most a tile diameter from their assigned rows. Enlarging the tubes by this fixed distance gives the same sum bound. Multiplying it by $\sqrt L\,s/L$ bounds the integral of the scaled row maximum by $Cw$ for $w=1+W/\sqrt L$. Markov's inequality on the middle half of the square leaves a union of row segments of ordinate measure at least $1/4$ below $C_1 w$. Grid edges may be omitted from this set $G$.

For $a_0=\sqrt L\,\alpha_C$ on cells, zero outside, its variation is at most $(s/L)\sqrt L\,CW\le Cw$. Summing jump lengths first over thresholds gives a threshold in $[D,2D]$ with perimeter at most $Cw/D$. Outside its superlevel set, every additional cell meeting a tile of angle $>3D/\sqrt L$ uses at least $D/\sqrt L$ of (2). Adding these cells increases perimeter by at most $(4s/L)CW\sqrt L/D$. Thus the final union $U$ has physical perimeter $O(Lw/D)$. All constants are independent of $D$ in the stated range.

Remove tiles with positive overlap with the interior of $U$. Integer refill squares contained in $U$ have disjoint interiors from survivors. Inside $U$ a point farther than $\sqrt2$ from the boundary has its grid cell contained in $U$. Outside $U$ a point newly lost must have belonged to a removed tile reaching the boundary. Even a very fragmented union causes only $O(P)$ additional waste, since physical boundary edges have length at least $1/2$ and each edge needs a bounded-area cover. Hence $W'/L\le W/L+Cw/D\le C'w/D$. Refill has zero tilt, so the original quadratic energy bound persists.

Off $U$ put $\beta=\min(a_0,3D)^2$, zero on $U$. Composition has Lipschitz cost $6D$, and masking costs at most $9D^2$ times the macroscopic perimeter. This proves $|D\beta|\le CDw$ including the outer boundary. The field can only decrease, which preserves the bound on $G$. For a surviving tile write $q_C=\min(\alpha_C,3D/\sqrt L)$. Then $|\alpha_i^2-q_C^2|\le(\pi/2)|\alpha_i-\alpha_C|$. After multiplying by $L$, converting physical areas by $L^{-2}$ and summing pieces of area at most one, the discrepancy is $O(W/L)\le O(w/\sqrt L)$. Refilled pieces have discrepancy zero. This proves (3) for the modified packing without replacing the original waste in either the variation or the good-row estimate.

## The three global estimates

Fix a single smooth nonnegative unit-mass compactly supported kernel. Constants below may depend on that choice, which is independent of $L,D,\eta$. In signed tilt $\theta$ let $u=(\cos\theta,\sin\theta)$ and $v=(-\sin\theta,\cos\theta)$. With $h(t)=\sin(\pi t)/(\pi t)$ extended by continuity, the centered integral at real frequency vector $p$ is $h(p\cdot u)h(p\cdot v)$. This follows by the area-preserving change to unit edge coordinates and separation of two one-dimensional integrals. Translation gives the center character. Using $c_i+(1/2,1/2)$ for the phase multiplies the centered symbol by $(-1)^{p_1+p_2}$ at integral frequencies.

Since $h(0)=1$, $h(1)=0$, $h'(1)=-1$, the recentered axial symbol is $-\theta^2/2+O(|\theta|^3)$. For the sum mode the projections start at $1+\theta+O(\theta^2)$ and $1-\theta+O(\theta^2)$, giving $-\theta^2+O(|\theta|^3)$. Reflection exchanges the signs of the two linear perturbations. At alignment integration of $t e^{2\pi i t}$ over the centered unit interval gives $-1/(2\pi i)$, hence the shifted first axial moment is $+e_j/(2\pi i)$. Both first mixed moments vanish because an undifferentiated zero factor remains. Differentiation in the rotation parameter is bounded on the compact interval of signed tilts in fixed tile coordinates. All first-moment perturbations are $O(|\theta|)$, with a common constant for the three modes. Smooth Taylor remainders near zero extend to the entire allowed interval by increasing that constant.

**Testing as an $L^1$-valued calculation.** Let $Z$ vary over the whole plane and write $F(X)(Z)=K_\eta(Z-X)$. Translation is an isometry in $L^1_Z$. Consequently
$$
\|F(X+t)-F(X)\|_1\le C|t|/\eta,\qquad
\|F(X+t)-F(X)-t\cdot\nabla_X F(X)\|_1\le C|t|^2/\eta^2 .
$$
Integrate the derivative along the segment for the first bound, and the Hessian with weight $1-s$ for the second. These inequalities cost no factor for the number of test centers. Bounding pointwise by the peak of the kernel instead would lose two powers of resolution.

In $L^{-1}\int_{[0,L]^2} e^{2\pi i p\cdot x} F(x/L)\,dx$ each tile contributes its phase times $L^{-1}T_p F(X_i)+L^{-2}B_p\cdot\nabla_X F(X_i)$ with remainder $C/(L^3\eta^2)$. The bounds below are for the sum, in $L^1_Z$, before any choice of row.

| Replacement | Bound | Reason |
|---|---:|---|
| Omit the void | $W'/L$ | Each source point has integrated kernel mass one. |
| Taylor expand all tiles | $C/(L\eta^2)$ | There are at most $L^2$ unit tiles and $|t|\le 1/L$. |
| Replace symbols by quadratic parts | $CDw^2/\sqrt L$ | $L^{-1}\sum|\theta|^3\le(3D/\sqrt L)L^{-1}\sum\theta^2$. |
| Replace first moments by alignment values | $Cw/(\sqrt L\,\eta)$ | $L^{-2}\sum|\theta|\le L^{-1}(\sum\theta^2)^{1/2}$. |
| Spread the quadratic evaluation over its tile | $Cw^2/(L\eta)$ | The normalized quadratic weights sum to $O(w^2)$, and the displacement is $O(1/L)$. |
| Spread the leading gradient evaluation | $C/(L\eta^2)$ | The normalized gradient weights sum to at most one. |
| Replace spread $L\theta_i^2$ by $\beta$ on occupied points | $Cw/\sqrt L$ | Use (3) and kernel mass one. |

Spreading uses the tile's own phase throughout. In particular a quadratic term $L^{-1}\theta_i^2 F(X_i)$ becomes a macroscopic integral of density $L\theta_i^2$, since each rescaled tile has area $L^{-2}$. In weak notation the axial terms remaining are $-\int\beta m_j F/2+\int m_j\partial_jF/(i\omega)$, $\omega=2\pi$. The mixed term is $-\int\beta m_{12}F$.

For the full container in direction 1 write $c=i\omega L$ and $[g]=g(1)-g(0)$. Twice integrating a single coordinate gives exactly
$$
 c^2\int_0^1e^{cx}f(x)\,dx
 =c[e^{cx}f]-[e^{cx}f']+\int_0^1e^{cx}f''(x)\,dx .
$$
The physical prefactor after rescaling is $L$. The leading edge measure after multiplying by $i\omega$ is $e^{i\omega L}\delta_1-\delta_0$ times transverse Lebesgue measure on $[0,1]$. The two errors have $L^1_Z$ norm $O((\eta^{-1}+\eta^{-2})/L)$. For the diagonal integrate once along each coordinate. The tensor product of the two boundary-minus-derivative operators gives four corner evaluations, four first-derivative edge integrals and an interior mixed derivative, with prefactor $L/c^2$. Their total norm is $O(1/(L\eta^2))$. These estimates remain global when the kernel crosses a corner.

The derivative of the **exterior** constant strips in the axial direction contributes exactly the signed edge measure above. The derivative of the interior term has weak sign $-\int m_j\partial_j F$. Moving the edge measure across the tile identity gives the residual $\partial_j u_j+i\pi K_\eta*(\beta m_j)$, with a plus sign. There is no derivative of the transverse strip endpoints in this operation. The exterior field extending to infinity need only be locally integrable. Its axial derivative after convolution has bounded support.

Finally the discrepancy between smoothing the product and multiplying the smoothed field has norm at most
$$
 \int K_\eta(t)\int|\beta(Z-t)-\beta(Z)|\,dZ\,dt\le C\eta|D\beta|.
$$
For this mesh field, traverse first the horizontal then the vertical displacement. Each jump edge contributes at most the corresponding displacement times its length times its jump size to the integrated difference. This proves the translation inequality directly and covers jumps to zero outside. The estimate uses $|m|\le1$, valid also on the exterior strips. The preceding table, the boundary estimate and this commutator prove (4) with precisely the costs in (5). In particular $W'/L$, which need not be comparable to $W/L$, survives in the $w/D$ term.

## Selected rows, phase compatibility and exponent

On a fixed interior row, $u_1$ starts at one on the left and ends at $e^{2\pi iL}$ on the right. For $R_1=\partial_1u_1+i\pi\beta u_1$ multiply by $\exp(i\pi\int^x\beta)$ and integrate from a point to the left of the support of the derivative. The factor has modulus one even across coefficient jumps. Thus $1-|u_1(x,y)|\le\int_{\mathbb R}|R_1(s,y)|\,ds$. Direct integration gives $|e^{2\pi iL}-1|\le\pi\int_0^1\beta(x,y)\,dx+\int|R_1|$. Interchanging axes gives the column estimate. Integrating the row and column modulus estimates over the interior square bounds the sum of the two deficits by $C\mathcal E$. Positivity and total mass one of the kernel give $|u_j|\le1$ everywhere.

At an interior point $Z$ the exact weights are
$$
 q_i(Z)=\int_{Q'_i/L} K_\eta(Z-X)\,dX .
$$
They are nonnegative with sum $s\le1$, the same for all three characters. With $z_i,v_i$ denoting the two unit complex characters, the three moments are $\sum q_i z_i,\sum q_i v_i,\sum q_i z_iv_i$. Rotate each coordinate so its marginal sum is nonnegative real, choosing an arbitrary rotation if a sum is zero. For the rotated values $z=x+iy,v=u+it$ the slack in the pointwise inequality is exactly
$$
 2(1-x)+2(1-u)-(1-\Re(zv))=
 \tfrac12(2-x-u)^2+\tfrac12(y-t)^2 .
$$
Sum with the common weights. Replacing $s$ by one in the resulting deficit inequality adds $3(1-s)$ to its slack. Replacing the real part of the rotated mixed moment by its modulus can only help. This proves the manuscript's factor two, including incomplete occupancy. The argument requires neither independence of phases nor good alignment of individual tiles.

Write $S=[0,1]\times G$ and $I=S\cap[\eta,1-\eta]^2$. Put $B=C_1^2w^2$. Then
$$
 \int_S\beta\le 2\eta B|G|+\int_I\beta|u_{12}|
    +2B\int_I(1-|u_1|+1-|u_2|).
$$
The first term is where the exterior phases, which may belong to different populations, are discarded. The second is bounded by the **global** mixed residual. The third is bounded by the **global** integrated marginal deficits. No division by the measure of an intersection of good rows with good columns occurs. Large column residuals can concentrate on a small set, but the integrand is nonnegative and the coefficient on the chosen rows is bounded. Integrating the endpoint inequality over $G$ gives a left side at least $2\sin(\pi\delta)/4$. Combining these bounds proves (6). Bounding the product on all rows by a global tilt cap instead would not justify this exponent.

With $D=Kw^3$, $\eta=\epsilon/(Kw^6)$ and $S_0=\sqrt L$, the **exact** expression for $w^2(\mathcal E+\eta)$ is
$$
 K^{-1}+\epsilon+\epsilon/(Kw^4)
 +\frac{Kw^7+w^3+(K/\epsilon)w^9}{S_0}
 +\frac{(K/\epsilon)w^{10}+(K/\epsilon)^2w^{14}}{S_0^2}.
$$
Failure of a uniform positive lower constant at fixed $\delta$ gives $L_j\ge j$ and packings with $W_j/L_j^{5/9}\to0$. Thus $w_j=o(L_j^{1/18})$. Choose $K$ large relative to the constant in (6) and its positive left side, then choose $\epsilon$ small, independently of the sequence. Eventually $3D/\sqrt L<\pi/4$, and $\eta<1/16$ for every $w\ge1$. All terms involving $S_0$ vanish, including the critical $w^9/S_0$. For instance with $x=L^{1/18}$ each such power is $w^j/x^k$ with $1\le j\le k$ and eventually $1\le w\le x$; it is at most $w/x$. The three constant terms cannot reach the left side of (6). This proves the uniform claim, including $\delta=1/2$. The constraints $d\ge3\gamma$, $e\ge d+3\gamma$, $e\le1/2-3\gamma$ indeed give the manuscript's $1/18$ ceiling for this particular tracking of costs.
