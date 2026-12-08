# Hexagon source audit, December 8, 2026

[Paper V v3](https://hexagonmath.org/2612.00057v3) is public. The version history dates the 39-page revision to December 3. It includes the two-polygon theorem and the several-column lemma. The [December 3 register](hexagon-publications-2026-12-03.md) records the earlier submission and compilation checks.

## Comparison with the repository

For each unversioned work page, the audit followed its current versioned source link and compared the uncompressed files in the public ZIP with tracked files at [4506a3d](https://github.com/long-mathematics/exponential-integral-theorem/tree/4506a3d624e04e12b2f06d1f7108eef201830ce9). Each of the six main TeX files and all 15 accompanying files matched byte for byte. The checks used file contents, since ZIP metadata can change between packages.

| Paper | Public record | Source download | Files matched |
| --- | --- | --- | ---: |
| I | [2611.00736v1](https://hexagonmath.org/2611.00736v1) | [ZIP](https://hexagonmath.org/src/2611.00736v1) | 1 |
| II | [2611.00737v1](https://hexagonmath.org/2611.00737v1) | [ZIP](https://hexagonmath.org/src/2611.00737v1) | 1 |
| III | [2611.00738v1](https://hexagonmath.org/2611.00738v1) | [ZIP](https://hexagonmath.org/src/2611.00738v1) | 1 |
| IV | [2612.00056v1](https://hexagonmath.org/2612.00056v1) | [ZIP](https://hexagonmath.org/src/2612.00056v1) | 1 |
| V | [2612.00057v3](https://hexagonmath.org/2612.00057v3) | [ZIP](https://hexagonmath.org/src/2612.00057v3) | 12 |
| VI | [2612.00058v3](https://hexagonmath.org/2612.00058v3) | [ZIP](https://hexagonmath.org/src/2612.00058v3) | 5 |

The SHA-256 digest of the main Paper V source is `4534491418ffc9c0400772c9d6fbbf6f512da53b0dfab346f00bdd96128bf187`. The two-chain candidate remains a separate research note.

## Verification scope

The pre-update suite passed all 35 tests with SymPy 1.14. The [standalone elliptic audit](../../scripts/elliptic_measures/audit.py) also reproduced the rank of 152 modulo 1009, all eight boundary reductions, the residue and leading spectra, and the finite threshold checks. The [two-chain tests](../../tests/test_two_chain.py) regenerated the 407-check certificate and ran the 41 parameter-family checks. These computations support particular steps of the arguments. They do not establish the geometric, differential Galois or transcendence theorems.

The host TeX build gave a PDF text difference on Paper I. Rebuilding under Ubuntu 24.04, the environment used by the [workflow](../../.github/workflows/latex.yml), passed `make check` for all 13 managed documents, including source and snapshot hashes, extracted text and README links. The deposited manuscripts and PDF snapshots are unchanged.
