# EIT Ia: conditional Lean formalization

This project pins Lean 4.36.0 and Mathlib `v4.36.0`; `lake-manifest.json` records the resolved dependency commits. It formalizes the straight-segment exponential integral and, **assuming a stated specialization of Paper Ia's transfer theorem and a stated Lindemann–Weierstrass consequence**, proves the transcendence conclusion for every nonconstant polynomial phase at every nonzero algebraic parameter. It also checks two abstract operator identities from the proof. This does not formalize the transfer theorem itself or establish the full result unconditionally. See [AUDIT.md](AUDIT.md) for the precise trust boundary and remaining work.

From this directory, with Elan installed and on `PATH`, fetch Mathlib's precompiled cache and build:

```bash
lake exe cache get
lake build
lake env lean Audit.lean
```

`Audit.lean` prints the logical axioms used by the checked declarations. Both mathematical hypotheses are explicit arguments to the conditional theorem, so they are not shown as global axioms. Verify declaration signatures and the audit alongside this output.

Ongoing work on the transfer theorem and its remaining proof obligations is documented in [TRANSFER-AUDIT.md](TRANSFER-AUDIT.md). The scoped search for reusable Lean inputs is recorded in [EXTERNAL-INPUTS.md](EXTERNAL-INPUTS.md). The transfer theorem is not yet proved.
