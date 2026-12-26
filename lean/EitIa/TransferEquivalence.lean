import EitIa.Family

open scoped BigOperators

noncomputable section
namespace EitIa

/-- The converse implication in the finite-segment transfer statement is
unconditional: an identically vanishing period and zero coefficients make
the numerical relation vanish at every parameter. -/
theorem segment_transfer_converse
    (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (hF : ∀ z, segmentPeriod d z = 0)
    (hb : ∀ β ∈ E, b β = 0) :
    segmentPeriod d ξ + exponentialPolynomial E b ξ = 0 := by
  rw [hF ξ, zero_add]
  unfold exponentialPolynomial
  apply Finset.sum_eq_zero
  intro β hβ
  rw [hb β hβ]
  simp

/-- Assuming the finite-segment transfer target, its forward implication and
the unconditional converse together yield the stated equivalence. This does
not prove the transfer target. -/
theorem finite_segment_transfer_equivalence_of_target
    (htransfer : FiniteSegmentTransferStatement)
    (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (hadm : d.Admissible) (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hb : ∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) :
    segmentPeriod d ξ + exponentialPolynomial E b ξ = 0 ↔
      (∀ z, segmentPeriod d z = 0) ∧ (∀ β ∈ E, b β = 0) := by
  constructor
  · exact htransfer d E b ξ hadm hξ hξ0 hb
  · rintro ⟨hF, hcoeff⟩
    exact segment_transfer_converse d E b ξ hF hcoeff

#print axioms segment_transfer_converse
#print axioms finite_segment_transfer_equivalence_of_target
end EitIa
