import EitIa.FamilyToSegment

open scoped BigOperators

noncomputable section
namespace EitIa

set_option maxHeartbeats 2000000 in
/-- The linear independence consequence of finite-segment transfer,
obtained with an empty segment family. -/
theorem lw_of_transfer (ht : FiniteSegmentTransferStatement) :
    LindemannWeierstrassExpDifference := by
  classical
  intro α β hα hβ hne
  change ¬ IsAlgebraic ℚ (Complex.exp β - Complex.exp α)
  intro hx
  let d : SegmentFamily := {
    indices := ∅
    phase := fun _ => 0
    amplitude := fun _ => 0
    outerWeight := fun _ => 0
    segments := fun _ => ∅
    start := fun _ _ => 0
    finish := fun _ _ => 0
    segmentWeight := fun _ _ => 0
  }
  let E : Finset ℂ := {α, β, 0}
  let b : ℂ → ℂ := fun γ =>
    (if γ = β then 1 else 0) - (if γ = α then 1 else 0) -
      (if γ = 0 then Complex.exp β - Complex.exp α else 0)
  have hd : d.Admissible := by simp [SegmentFamily.Admissible, d]
  have hb : ∀ γ ∈ E, IsAlgebraic ℚ γ ∧ IsAlgebraic ℚ (b γ) := by
    intro γ hγ
    have hγ' : γ = α ∨ γ = β ∨ γ = 0 := by simpa [E] using hγ
    constructor
    · rcases hγ' with rfl | rfl | rfl
      · exact hα
      · exact hβ
      · exact isAlgebraic_zero
    · have h₁ (p : Prop) [Decidable p] :
          IsAlgebraic ℚ (if p then (1 : ℂ) else 0) := by
        split_ifs <;> first | exact isAlgebraic_one | exact isAlgebraic_zero
      have h₂ (p : Prop) [Decidable p] :
          IsAlgebraic ℚ (if p then Complex.exp β - Complex.exp α else 0) := by
        split_ifs <;> first | exact hx | exact isAlgebraic_zero
      exact ((h₁ _).sub (h₁ _)).sub (h₂ _)
  have hp : exponentialPolynomial E b 1 = 0 := by
    simp [exponentialPolynomial, b, sub_mul, ite_mul, Finset.sum_sub_distrib, E]
  have hs : segmentPeriod d 1 + exponentialPolynomial E b 1 = 0 := by
    rw [hp]
    simp [segmentPeriod, d]
  obtain ⟨_, hcoeff⟩ := ht d E b 1 hd isAlgebraic_one one_ne_zero hb hs
  by_cases hβ0 : β = 0
  · have hα0 : α ≠ 0 := fun h => hne (h.trans hβ0.symm)
    have hαβ : α ≠ β := hne
    have hz := hcoeff α (by simp [E])
    simp [b, hαβ, hα0] at hz
  · have hz := hcoeff β (by simp [E])
    simp [b, Ne.symm hne, hβ0] at hz

theorem expInterval_transcendental_of_transfer
    (ht : FiniteSegmentTransferStatement)
    (q : Polynomial ℂ) (A B ξ : ℂ)
    (hq : 0 < q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0) (hAB : A ≠ B) :
    Transcendental ℚ (expInterval q A B ξ) :=
  expInterval_transcendental_of_paperIa_and_lindemannWeierstrass
    (finite_segment_transfer_implies_single ht) (lw_of_transfer ht)
    q A B ξ hq hq_alg hA hB hξ hξ0 hAB

#print axioms lw_of_transfer
#print axioms expInterval_transcendental_of_transfer
end EitIa
