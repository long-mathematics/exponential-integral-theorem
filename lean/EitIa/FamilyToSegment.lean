import EitIa.Family
import EitIa.Conditional

open scoped Interval BigOperators

noncomputable section
namespace EitIa

/-- The finite-family segment target implies the earlier unit-amplitude
single-segment input. This is a reduction, not a proof of the target. -/
theorem finite_segment_transfer_implies_single
    (h : FiniteSegmentTransferStatement) : PaperIaSegmentLinearTransfer := by
  intro q A B ξ E b hq hq_alg hA hB hξ hξ0 hb hrelation
  let d : SegmentFamily := {
    indices := {0}
    phase := fun _ => q
    amplitude := fun _ => 1
    outerWeight := fun _ => 1
    segments := fun _ => {0}
    start := fun _ _ => A
    finish := fun _ _ => B
    segmentWeight := fun _ _ => 1
  }
  have hadm : d.Admissible := by
    intro j hj
    refine ⟨hq, ?_, hq_alg, ?_, isAlgebraic_one, ?_⟩
    · dsimp [d]
      simp
    · intro n
      dsimp [d]
      by_cases hn : n = 0
      · subst n
        simpa using (isAlgebraic_one : IsAlgebraic ℚ (1 : ℂ))
      · simpa [Polynomial.coeff_one, hn] using (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))
    · intro e he
      exact ⟨hA, hB, isAlgebraic_one⟩
  have hf (z : ℂ) : segmentPeriod d z = expInterval q A B z := by
    simp [segmentPeriod, d, weightedExpSegment_one]
  have hp : exponentialPolynomial E b ξ =
      ∑ β ∈ E, b β * Complex.exp (ξ * β) := by
    simp [exponentialPolynomial, mul_comm]
  have hrel : segmentPeriod d ξ + exponentialPolynomial E b ξ = 0 := by
    rw [hf, hp]
    exact hrelation
  obtain ⟨hzero, hcoeff⟩ := h d E b ξ hadm hξ hξ0 hb hrel
  exact ⟨fun z => (hf z).symm.trans (hzero z), hcoeff⟩

#print axioms finite_segment_transfer_implies_single
end EitIa
