# Research provenance

The early chronology is investigator-reported. During final editorial review, the investigator confirmed the initial control-theory proposal, the subsequent research direction and the following allocation of contributions.

Huilong Bian selected the classical square-packing problem for this project, proposed control theory, including PID control, as an interdisciplinary starting point, and asked the AI research agent to pursue sustained interdisciplinary research. Using instructions developed with AI assistance, the investigator directed further exploration of the unrestricted waste exponent, independent adversarial auditing, complete Lean formalization and publication preparation.

AI systems generated the mathematical discoveries and written proofs, the computational implementations, the Lean formalization, and the drafting and editing of the manuscript. The initial motivation led to a proof using local geometry, Fourier analysis and the selection of whole rows. Separate AI sessions reconstructed the mathematical argument and audited the formalization. Lean’s kernel checked the resulting proof terms.

## Evidence by stage

| Stage | Record available in this release |
| --- | --- |
| Research argument and earlier independent mathematical reconstruction | [Corrected manuscript](manuscript.pdf) · [Principal-theorem extract from the mathematical audit](../audit/phase-ii/referee-report.md) |
| Formalization of the unrestricted statement and its two consequences | [Main theorem and minimum-waste formulation](../formalization/PhaseIII/Main.lean) · [Half-integer statement](../formalization/PhaseIII/HalfIntegers.lean) · [Proof map](PROOF-MAP.md) |
| Independent semantic, axiom and dependency checks | [Formal audit](../audit/phase-iii-independent/referee-report.md) · [Auditor’s environment and results](../audit/phase-iii-independent/logs/environment.md) · [Empty-kernel log](../audit/phase-iii-independent/logs/empty-kernel.log) |
| Publication preparation and editorial verification | [Publication audit](../audit/publication/referee-report.md) · [Final editorial verdict](../audit/publication/final-editorial-verification.md) |
| Standalone review packaging | [Exact source revisions and changes](../PACKAGING.md) · [Reproduction procedure](../VERIFY.md) |

The preparer of the earlier publication candidate reported a further Lean build and kernel replay. The publication auditor independently rebuilt the PDF and checked the identity of the logical inputs. The subsequent editorial check verified the corrected paper against its LaTeX and checked the logical inputs by Git identity. These AI-based reviews are distinct from conventional academic peer review.

The investigator authorized the public expert-review release. Hexagon v1 lists Bian as contributor and records no human author claim. Palomar lists Bian as project author and responsible maintainer of the Lean 4.35 port. [Published disclosure](AI-DISCLOSURE.md) · [Hexagon](https://hexagonmath.org/2611.01326v1) · [Palomar](https://palomar-registry.org/entry?id=PALOMAR-2026-11-29-000043&version=1)
