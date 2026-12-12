# Repository history and status

This page is the single entry point for the repository's revision history, mathematical audit records, repair notes, and current review boundaries. The root [README](../README.md) describes the papers as they stand now; this page explains how that state was reached.

## Hexagon publications

All six numbered manuscripts are public. The [December 8 source audit](provenance/hexagon-source-audit-2026-12-08.md) confirms that Paper V v3 is public and compares all six current deposits with the repository. The [December 3 register](provenance/hexagon-publications-2026-12-03.md) records the earlier versions and publication decision.

## December 12 candidate extensions of Papers V and VI

The [two drafts and review guide](candidates/2026-12-12-two-level-relations/README.md) record a proposed all-exponent proof for the elliptic remainders, a fixed-degree construction in every dimension at least three, and a relative presentation of polynomial-chain relations over the Laurent ring of endpoint exponentials. The [exact checks](candidates/2026-12-12-two-level-relations/verify.py) test finite instances. Author approval and independent mathematical review are pending. The six numbered manuscripts and their historical audits are unchanged.

## December 8 exponential twists

The [research note](candidates/2026-12-08-exponential-twists/README.md) uses phase shifts in Papers I–II and the full translation group in Paper V. It records a logarithm criterion, an enlarged field of coefficients for the two-polygon theorem, and the first relation after adjoining the five nonconstant vertex coordinates. The polynomial estimates use rational scales. [Exact degree check](../scripts/check_exponential_twists.py) · [Independent elimination](../tests/test_exponential_twists.py)

## December 3 two-chain research candidate

The [dated preparation record](provenance/two-chain-presentations-2026-12-03.md)
and [candidate package](candidates/2026-12-03-two-chain-presentations/README.md)
record an actual rank-two, two-chain comparison, its endpoint character
presentation, a weighted local calculation, and conditional general
multichain consequences. The fixed example has four independent interior
coordinates over the specified union boundary field, including numerical
specialization at every nonzero algebraic scale. The rank-two calculation remains an unnumbered research note. Paper V now
uses the joint-column argument for the [rank-six triangle and rectangle](provenance/paper-v-two-polygons-2026-12-03.md).
For general families, the notes identify the remaining chain-detection,
boundary-group, and arithmetic descent questions.

## November 30 submission revision

The [dated audit](provenance/papers-iv-vi-submission-audit-2026-11-30.md) reviews IV–VI and current arXiv/Hexagon overlap. IV adds a finite presentation for arbitrary Gamma subpackets; V adds an attributed quantitative E-function corollary; VI adds a first radial correction, positive integer Gamma weights, and eventual nonvanishing for its complex-parameter families. The latter strengthens the October infinite-nonvanishing conclusion.

## Current snapshot

| Area | Current status |
| --- | --- |
| Paper I | Current theorem and proof retained. September proof audit/clarifications are integrated; October 5 prior-art and citation revisions are integrated. |
| Paper II | Current linear Kontsevich–Zagier theorem retained. September audit/repair is integrated; October 5 prior-art framing and references are integrated. |
| Paper III | Current polynomial Kontsevich–Zagier theorem and supplement retained. September audit/repair is integrated; October 5 prior-art framing and the normalized quadratic comparison are integrated. |
| Paper IV | The canonical manuscript uses the arithmetic mixed-sheaf realization replacement, including its enhancement, tensor and absolute-comparison proofs. The separate October 5 lissity and geometric-origin repairs remain integrated; the realization-to-arithmetic-to-PV chain has the scoped follow-up audit linked below. |
| Paper V | Two-level comparison: (W),(M) and actual detection give linear comparison and scalar transcendence without (Q)/(R) or (F). Full independence uses finite root separation (R) and intrinsic boundary disjointness, with spectral/rank certificates. The full weighted (M),(R) locus is nonempty Zariski open. Positive extrema, including critical value zero, and a directly proved noncoprime rank-three application are included; elliptic and rank-six examples are retained. Version 2 adds an explicit all-height measure for the single-triangle elliptic pair at scale one. The December 3 revision proves joint independence for the twelve moments on two rank-six polygons. |
| Paper VI | New radial and block-radial factorial-moment theorems and controlled simplex families in every dimension. Odd-degree all-algebraic-scale family; fixed quartic characteristic-five family; finite exception-free range through dimension 103; eventual nonvanishing at complex scales outside the stated algebraic exceptions, without claiming nonzero limiting periods there. Version 2 adds coupled cube and simplex results. Version 3 determines uniqueness, simplicity, and the asymptotic location of the odd-order real zero for the two specified families. |
| Candidate drafts | Unnumbered simplex and multicolumn drafts preserve proved reductions and explicit missing hypotheses. The December 3 note realizes the elliptic two-chain case. The December 12 drafts address all-exponent remainders and quadratic boundary relations. Unrestricted simplex nonvanishing and general multichain completeness remain open. |
| Build | `make test`, `make pdf`, and `make check` are the repository validation entry points. The committed PDF manifest records current source/PDF hashes and page counts. |

The current manuscripts are working research drafts. Successful compilation, finite computational checks, and scoped AI-assisted audits are not independent peer review or formal verification.

## Current review boundaries and follow-up

### Closed in the recorded scoped reviews

- Papers I–III: the September proof-audit revisions recorded below are integrated.
- Papers I–III: the October 5 prior-art/citation pass is integrated, including the Fresán–Jossen/Jossen overlap and the corrected quadratic normalization.
- Paper IV interface 3(a): finite-graph/nonzero-scale lissity, fixed-scale restriction, and the regular-singular nearby-cycle bridge.
- Paper IV interface 3(b): generic smooth-projective realization of the relevant simple constituents and the ensuing rank-one torsion step.
- Paper IV realization follow-up: arithmetic mixed-sheaf transfer, perverse-concentrated tensor comparison, actual absolute normalization, and the downstream arithmetic/Tannakian/PV chain in the dated scoped AI-assisted audit.
- Paper V: the October 6 source-checked class-(W) theorem extends the fixed-triangle actual comparison under explicit hypotheses; it does not reinstate the withdrawn endpoint-complete claim.
- Paper V: direct formal diagonalization, the diagonal local Picard–Vessiot/Kummer argument, stable-lattice face disjointness, and local/global transport are integrated. The October 6 follow-up also defines chain multiplicity and phase density explicitly, including non-injective parametrizations, and closes the associated expository gap. The October 5 geometric/formal/multicolumn discussions remain in the unchanged archived manuscript, not in the present main proof.

- Papers V–VI: the October 10 integration audit records the linear-versus-field distinction, extremum detector, separated-root and noncoprime arguments, and the radial/characteristic-five applications. Its finite algebra checks and source-interface review are scoped AI-assisted work, not independent specialist refereeing.

### Not claimed by those closures

- No record here is an independent specialist referee report.
- The interface-3 repairs alone did not audit the realization chain. The later realization follow-up replaces the augmentation proof; its new transfer argument and scoped audit are not independent specialist certification.
- The Papers I–III prior-art pass does not establish absolute priority against unpublished work.
- Paper V does not prove unrestricted two-variable or general multiblock formal completeness. Paper VI does not prove unrestricted FC(n) or arbitrary polynomial-phase simplex nonvanishing.

### Scholarly follow-up

- A concise note to Javier Fresán and Peter Jossen about the general polynomial marked-point theorems would be useful for checking possible unpublished overlap after the February 2025 talk. The current manuscripts already use bounded priority language, so this is a scholarly priority check rather than a logical dependency of the proofs.
- Independent specialist review remains especially valuable for the full Paper IV realization-to-arithmetic-to-Picard–Vessiot chain.

## Timeline

The table gives the high-level flow. Detailed records are linked in the next section.

| Date | Change | Result |
| --- | --- | --- |
| 2026-09-17 | Repository setup and import | Five main manuscripts, supplements, structural companion, build scripts, committed PDFs, and provenance records organized under stable paths. |
| 2026-09-28 | Papers I–III audits | Focused proof audits and clarification passes produced the current repaired versions of Papers I–III. |
| 2026-09-29 | Paper IV integration | The relative algebraic realization, fixed-part, rank-one lifting, Galois exactness, and functional-period repairs were integrated into canonical Paper IV. |
| 2026-09-29 | Paper V rewrite and repair closeout | The unsupported general endpoint-complete claim was removed; actual polynomial boundary systems and the explicit elliptic comparison became the canonical result. Cross-document dependencies were rechecked. |
| 2026-10-01 | Editorial compression | Redundant bookkeeping in Papers I–II was removed without changing mathematical statements. |
| 2026-10-05 | Paper IV lissity repair | A direct algebraic characteristic-variety argument replaced the earlier mismatched finite-graph citation route; interface 3(a) was closed in the scoped review. |
| 2026-10-05 | Paper IV geometric-origin repair | The smooth-projective bridge and rank-one torsion hypothesis were made explicit; interface 3(b) was closed in the scoped review. |
| 2026-10-05 | Papers I–III prior-art revision | Fresán–Jossen/Jossen prior art was incorporated and the quadratic normalization/count was checked and recorded. |
| 2026-10-05 | Paper IV arithmetic realization replacement | Replace the augmentation-based interface; repair the tensor step, retain actual absolute comparison, and recheck the arithmetic/Tannakian/PV dependency chain. |
| 2026-10-05 | README cleanup | The root README was converted to a current-results guide; historical repair narrative was moved out of the front page and remains here and in provenance records. |
| 2026-10-05 | Paper V audit follow-up | Clarify the actual relative-monodromy hypothesis and localized formal comparison; expand the affine-orbit proof and correct version-specific references without weakening the elliptic independence statements. |

| 2026-10-06 | Paper V single-chain integration | Freeze the candidate; audit the corrected successor; integrate the weighted-plane comparison and stable-lattice proof, retain both examples, archive the previous manuscript, and add exact regression certificates. |
| 2026-10-06 | Paper V density and front-matter closeout | Define polynomial-chain multiplicity and phase densities, clarify scalar-field transcendence bookkeeping, rename the current paper from polynomial flags to polynomial chains, and recheck the Sabbah and Milne pinpoints. |

| 2026-10-10 (UTC) | V/VI integration | Add two-level V comparison, finite root separation and rank-three example; add VI, two explicitly unnumbered candidate drafts, exact scripts, compiled PDFs, and the pre-revision V archive. |
| 2026-11-20 | First three Hexagon records | Papers I–III appeared as v1. |
| 2026-12-01 | Remaining numbered manuscripts | Papers IV–VI appeared as v1. |
| 2026-12-02 | Hexagon revisions | Paper V v2 and Paper VI v2 and v3 appeared under their original identifiers. |
| 2026-12-03 | Research and publication reconciliation | Merged the deposited V and VI sources and the two-chain research candidate. Submitted the rank-six two-polygon revision of V. See the [version register and publication decision](provenance/hexagon-publications-2026-12-03.md). |
| 2026-12-12 | Candidate extensions of V and VI | Added two unnumbered research drafts, a review guide and exact regression tests. |

## Detailed records by paper

### Papers I–III

| Record | Purpose |
| --- | --- |
| [Paper I audit](provenance/paper-i-audit.md) | Original focused proof audit of Paper I. |
| [Paper I audit clarifications](provenance/paper-i-audit-clarifications-2026-09-28.md) | Clarifications and incorporated repairs following that audit. |
| [Paper II audit](provenance/paper-ii-audit.md) | Focused audit of the linear Kontsevich–Zagier manuscript. |
| [Paper II audit clarifications](provenance/paper-ii-audit-clarifications-2026-09-28.md) | Corrections and clarifications integrated into Paper II. |
| [Paper III audit](provenance/paper-iii-audit.md) | Focused audit of the polynomial Kontsevich–Zagier manuscript. |
| [Paper III audit clarifications](provenance/paper-iii-audit-clarifications-2026-09-28.md) | Corrections and clarifications integrated into Paper III and its supplement. |
| [Papers I–III prior-art and citation revision](provenance/papers-i-iii-prior-art-2026-10-05.md) | Source-to-claim comparison with Fresán–Jossen, Jossen, Delaygue, and related E-function literature; includes the quadratic normalization consistency check. |

### Paper IV

Read the Paper IV records chronologically. Later dated records supersede earlier open/closed status statements without rewriting the historical files.

| Record | Purpose / present interpretation |
| --- | --- |
| [Standalone repair ledger](repairs/paper-iv-repair-ledger.md) | Dependency-ordered record of the original repair program. Early entries are historical and are superseded where later records say so. |
| [Interface-construction note](repairs/paper-iv-interface-construction-2026-09-29.md) | Construction of the algebraic realization/comparison interface used in the repaired proof. |
| [Second-pass audit](repairs/paper-iv-second-pass-audit-2026-09-29.md) | Audit of the standalone repaired proof before canonical integration. |
| [Assembled and integration audit](provenance/paper-iv-assembled-integration-audit-2026-09-29.md) | Canonical integration audit for the September Paper IV repair. |
| [Lissity repair and source check](provenance/paper-iv-lissity-repair-2026-10-05.md) | Replaces the earlier finite-graph microlocalization application with the algebraic characteristic-variety proof; closes interface 3(a) in the scoped review. |
| [Geometric-origin repair and source check](provenance/paper-iv-geometric-origin-repair-2026-10-05.md) | Supplies the generic smooth-projective constituent bridge and rank-one torsion input; supersedes the open interface 3(b) status in the lissity record. |
| [Arithmetic realization repair and audit](provenance/paper-iv-arithmetic-realization-repair-2026-10-05.md) | Replaces the earlier realization construction and supersedes its blanket clearance; records the tensor correction and the scoped whole-chain follow-up. |
| [Arithmetic realization build verification](provenance/paper-iv-arithmetic-realization-build-2026-10-05.json) | Official build and preservation hashes for this replacement. |
| [Absolute comparison and rational-fiber citation follow-up](provenance/paper-iv-comparison-citation-audit-2026-10-05.md) | Source-checked general-pair integration normalization, direct rational fiber references, and version-specific pinpoints; theorem statements and downstream proofs unchanged. |
| [Comparison-citation build verification](provenance/paper-iv-comparison-citation-build-2026-10-05.json) | Official snapshot and preservation checks for the focused follow-up. |
| [Geometric-origin build verification](provenance/paper-iv-geometric-origin-build-verification-2026-10-05.json) | Machine-readable build and preservation record for the final October 5 repair. |

The retained [Paper IV repair companion](../papers/04-relative-exponential-nori-ayoub/repairs/paper-iv-repair-note.tex) is historical proof-development material. Canonical claims should be read from the main Paper IV source, not inferred from superseded wording in the companion.

### Papers V–VI and the candidate programs

The October 10 records supersede the former blanket statement that genericity of any critical-value condition is unproved: the new finite condition (R) has a nonempty open locus in the full weighted coefficient family. No claim of Zariski-openness is made for rational independence (Q), real-chain detection, or every sparse subfamily.

| Record | Purpose |
| --- | --- |
| [V/VI audit and integration](provenance/papers-v-vi-audit-2026-10-10.md) | New mathematical interfaces, scope, candidate separation, and validation plan/results. |
| [Pre-two-level V archive](archives/2026-10-10-paper-v-before-two-level/README.md) | Exact preceding source and PDF, preserved without version renaming of the canonical file. |
| [Simplex candidate](candidates/2026-10-10-simplex-program/README.md) | Reductions and open nonvanishing/visibility targets, not a completed general theorem. |
| [Multicolumn candidate](candidates/2026-10-10-multicolumn-program/README.md) | October orbit and contraction statements, followed by the December rank-two and rank-six two-chain realizations. |
| [Density/front-matter closeout](provenance/paper-v-density-closeout-2026-10-06.md) | Defines the phase-density and multiplicity conventions, records scalar-field bookkeeping, metadata cleanup, and independent Sabbah/Milne pinpoint checks. |
| [Single-chain integration audit](provenance/paper-v-single-chain-integration-2026-10-06.md) | Successor and integrated proof audit, explicit scope, preservation, and validation record. |
| [Frozen candidate and source audit](candidates/2026-10-06-single-chain/README.md) | Immutable source snapshot, geometric pinpoints, exact certificate, and separate proof supplement. |
| [Pre-integration manuscript](archives/2026-10-06-paper-v-before-single-chain/polynomial-flag-exponential-periods.tex) | Verbatim archive of the previous canonical Paper V and its additional material. |
| [Strengthening audit](provenance/paper-v-strengthening-audit.md) | Historical record of the earlier strengthening program. |
| [Focused audit and revision record](provenance/paper-v-focused-audit-2026-09-29.md) | Records the replacement of the unsupported endpoint-complete theorem by actual boundary systems and the explicit elliptic theorem. |
| [Repair-session closeout](provenance/repair-session-closeout-2026-09-29.md) | Cross-document dependency review and final scope of the September repair session. |
| [October 5 audit follow-up](provenance/paper-v-audit-followup-2026-10-05.md) | Additional audit of the proposed clarifications, source-to-claim checks, and precise actual versus specialized formal scope. |
| [Follow-up build verification](provenance/paper-v-audit-followup-build-2026-10-05.json) | Official build, snapshot preservation, and reproducible rendering fingerprints. |

## Repository and import history

| Record | Purpose |
| --- | --- |
| [Draft import map](provenance/draft-import.md) | Maps recovered/original filenames to the stable repository paths. |
| [Import validation](provenance/import-validation.md) | Records validation of the initial imported sources and snapshots. |
| [Contribution and PDF-update workflow](../CONTRIBUTING.md) | Current maintenance procedure for source and PDF changes. |
| [PDF manifest](../output/pdf/manifest.json) | Current source/PDF hashes and page counts. |

## How to interpret historical status statements

The provenance directory is intentionally append-only in spirit: older reports are preserved as records of what was believed or checked at that time. Therefore:

1. Prefer **Current snapshot** and **Current review boundaries and follow-up** above for present status.
2. For a specific issue, follow the dated records in chronological order.
3. A later repair may supersede an earlier statement that an interface was open, without altering the earlier file.
4. Build success and source hashes establish reproducibility and preservation, not mathematical correctness.
5. Git history remains the authoritative record of exact line-by-line changes and pull-request merges.

## Build and validation model

- make test runs the repository's finite regression tests.
- make pdf builds the manuscript suite and refreshes generated snapshots and the manifest.
- make check rebuilds and checks committed PDF text, hashes, manifest consistency, and README links.
- The read-only GitHub Actions workflow runs these checks on pull requests and pushes to main.
- Historical machine-readable verification files remain in notes/provenance/ and notes/repairs/.

Hexagon deposit details are recorded in the [publication register](provenance/hexagon-publications-2026-12-03.md).
