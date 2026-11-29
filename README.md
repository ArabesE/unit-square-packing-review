# A five-ninths lower bound for waste in packing a square with unit squares

[Hexagon preprint v1](https://hexagonmath.org/2611.01326v1) · [Palomar registration v1](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000043&version=1) · [Lean 4.35 port](https://github.com/ArabesE/unit-square-packing-palomar)

This repository preserves the original Lean 4.24.0 proof. The PDF and TeX on the default branch reproduce the published Hexagon paper. The expert-review tag preserves the manuscript and verification materials as originally reviewed. [PDF](publication/manuscript.pdf) · [TeX](publication/manuscript.tex) · [Paper BibTeX](publication/hexagon.bib) · [Lean theorem](formalization/PhaseIII/Main.lean#L12) · [Reproduction](VERIFY.md) · [Review release](https://github.com/ArabesE/unit-square-packing-review/tree/v1.0-review)

[Mathematical referee report](audit/phase-ii/referee-report.md) · [Independent formal audit](audit/phase-iii-independent/referee-report.md) · [Manuscript-to-Lean correspondence](publication/PROOF-MAP.md) · [Research provenance](publication/PROVENANCE.md) · [AI-use disclosure](publication/AI-DISCLOSURE.md)

## Principal result

Pack closed unit squares into $[0,L]^2$, allowing each its own translation and rotation and requiring pairwise disjoint interiors. If there are $N$ tiles, their uncovered area is $W=L^2-N$. For every fixed $0<\delta\le 1/2$ there exist $c_\delta,L_\delta>0$ such that every such packing at every $L\ge L_\delta$ with $\delta\le\{L\}\le1-\delta$ satisfies

$$
W\ \ge\ c_\delta L^{5/9}.
$$

Here $\{L\}=L-\lfloor L\rfloor$. The same inequality holds for the minimum waste $W(L)$. On half-integers, $W(L)/\sqrt L\ge c_{1/2}L^{1/18}\to\infty$, ruling out a uniform $O(\sqrt L)$ upper bound. Integer sides admit perfect tilings. [Paper, Theorem 1.1 and Corollary 1.2](publication/manuscript.pdf) · [Half-integer theorem](formalization/PhaseIII/HalfIntegers.lean#L9)

## Mathematical context

Erdős and Graham constructed packings with waste $O(L^{7/11})$ and suggested the square-root scale. Roth and Vaughan proved $W(L)\gg\sqrt{L\,\mathrm{dist}(L,\mathbb Z)}$ when $L\{L\}>1/6$. Recent constructions by Bui and McClenagan give $W(L)=O(L^{3/5})$. Taken together, these results narrow the identified exponent interval on half-integers from $[1/2,3/5]$ to $[5/9,3/5]$. The optimal exponent remains open. [Erdős–Graham (1975)](https://api.crossref.org/works/10.1016/0097-3165%2875%2990099-0) · [Roth–Vaughan (1978)](https://api.crossref.org/works/10.1016/0097-3165%2878%2990005-5) · [Bui](https://arxiv.org/abs/2508.04603v2) · [McClenagan](https://arxiv.org/abs/2602.01484v1)

In Challenge 3, Chung and Graham offered a prize for proving or disproving $W(n+1/2)\gg n^{1/2+c}$ for some fixed $c>0$. The half-integer corollary gives that lower bound with $c=1/18$. The mathematical question is distinct from judging priority or a prize claim. Arslanov and Bui documented an error in the earlier Chung–Graham **upper** construction. [Chung–Graham, Challenge 3 (authors’ copy)](https://mathweb.ucsd.edu/~ronspubs/pre_square_packing.pdf) · [Journal article](https://doi.org/10.1007/s00454-019-00088-9) · [Correction](https://doi.org/10.1007/s00454-025-00767-w)

The proof measures three Fourier characters of the same tile centers. The two axial averages propagate with nearly constant modulus, yet their boundary phases differ at nonintegral side lengths. Accounting for that difference requires squared inclination. Where both axial averages have nearly full modulus, their product character must also be coherent, but the diagonal Fourier estimate bounds its inclination-weighted integral from above. A geometric cutoff controls the error on a positive measure of entire rows. Balancing these estimates yields the exponent. [Proof, §§2–5](publication/manuscript.pdf) · [Independent derivations](audit/phase-iii-independent/derivations.md)

## Verification status

Lean 4.24.0 checks the unrestricted per-packing bound, its minimum-waste formulation and the half-integer corollary. An independent semantic check expresses waste as Lebesgue area outside the union of closed squares with topologically disjoint interiors. An independent kernel replay, starting with zero loaded modules, rechecks the union of 45,452 reachable declarations. All three targets use only `propext`, `Classical.choice` and `Quot.sound` as named axioms. [Geometry and semantics](audit/phase-iii-independent/lean/Semantics.lean) · [Kernel replay program](audit/phase-iii-independent/lean/Chain.lean) · [Replay output](audit/phase-iii-independent/logs/empty-kernel.log) · [Axiom report](formalization/dependencies.txt)

Hexagon lists Huilong Bian as the contributor who initiated and directed the project. Its authorship declaration claims no human author for the paper. AI systems generated the mathematical work, code, formalization and manuscript. Separately tasked AI sessions conducted the mathematical and formal audits. Conventional academic peer review and definitive priority confirmation remain outstanding. The principal theorem uses the single smoothing kernel specified in the paper. The broader fixed-profile observation has a written analytic justification. This release concerns the principal theorem and its stated consequences. [Final editorial verification](audit/publication/final-editorial-verification.md) · [Historical assessment](audit/phase-iii-independent/literature.md)

[LaTeX](publication/manuscript.tex) · [Bibliography](publication/references.bib) · [Source revisions, packaging and license notices](PACKAGING.md) · [Integrity manifest](SHA256SUMS)
