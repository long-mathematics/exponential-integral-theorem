import EitIa.Transfer
import EitIa.AffineCriterion

noncomputable section
namespace EitIa

/-- Integrate the unit amplitude against a degree-zero boundary using
primitives based at zero. -/
def boundaryIntegral (q : Polynomial ℂ) (S : Finset ℂ) (w : ℂ → ℂ) (z : ℂ) : ℂ :=
  ∑ x ∈ S, w x * expInterval q 0 x z

set_option maxHeartbeats 600000 in
private theorem nonlinear_criterion (ht : FiniteSegmentTransferStatement)
    (q : Polynomial ℂ) (S : Finset ℂ) (w : ℂ → ℂ) (ξ : ℂ)
    (hq : 2 ≤ q.natDegree) (hqa : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hw : ∀ x ∈ S, IsAlgebraic ℚ x ∧ IsAlgebraic ℚ (w x))
    (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hv : IsAlgebraic ℚ (boundaryIntegral q S w ξ)) :
    ∀ z, boundaryIntegral q S w z = 0 := by
  let X : ℕ → ℂ := fun i => if h : i < S.card then (S.equivFin.symm ⟨i,h⟩).val else 0
  let d : SegmentFamily := {
    indices := {0}, phase := fun _ => q, amplitude := fun _ => 1
    outerWeight := fun _ => 1, segments := fun _ => Finset.range S.card
    start := fun _ _ => 0, finish := fun _ => X, segmentWeight := fun _ i => w (X i) }
  have ha : d.Admissible := by
    intro j _
    refine ⟨hq, by simp [d], hqa, ?_, isAlgebraic_one, ?_⟩
    · intro n
      simp only [d, Polynomial.coeff_one]
      split
      · exact isAlgebraic_one
      · exact isAlgebraic_zero
    · intro i hi
      have hi' := Finset.mem_range.mp hi
      have hx : X i ∈ S := by
        simp only [X, dite_eq_left hi']
        exact Subtype.property _
      exact ⟨isAlgebraic_zero, hw _ hx⟩
  have he (z : ℂ) : segmentPeriod d z = boundaryIntegral q S w z := by
    simp only [segmentPeriod, d, Finset.sum_singleton, one_mul, weightedExpSegment_one,
      boundaryIntegral, Finset.sum_range]
    rw [← Finset.sum_coe_sort S]
    apply Fintype.sum_equiv S.equivFin.symm
    intro i
    simp [X]
  let b : ℂ → ℂ := fun _ => -boundaryIntegral q S w ξ
  have hr : segmentPeriod d ξ + exponentialPolynomial {0} b ξ = 0 := by
    simp [he, exponentialPolynomial, b]
  have h := (ht d {0} b ξ ha hξ hξ0 (by
    intro β hβ
    obtain rfl := Finset.mem_singleton.mp hβ
    exact ⟨isAlgebraic_zero, hv.neg⟩) hr).1
  exact fun z => (he z).symm.trans (h z)

private theorem affine_boundary_formula (q : Polynomial ℂ) (S : Finset ℂ)
    (w : ℂ → ℂ) (ξ a b : ℂ) (ha : a ≠ 0) (hξ : ξ ≠ 0)
    (hs : ∑ x ∈ S, w x = 0) (hq : q = Polynomial.C a * Polynomial.X + Polynomial.C b) :
    (ξ*a) * boundaryIntegral q S w ξ =
      ∑ x ∈ S, w x * Complex.exp ((a*x+b)*ξ) := by
  have he (x : ℂ) : (ξ*a) * expInterval q 0 x ξ =
      Complex.exp ((a*x+b)*ξ) - Complex.exp (b*ξ) := by
    by_cases hx : 0 = x
    · subst x
      simp [expInterval]
    · simpa [mul_comm ξ] using expInterval_affine_formula q a b 0 x ξ hq ha hx hξ
  unfold boundaryIntegral
  rw [Finset.mul_sum]
  simp_rw [mul_left_comm (ξ*a) (w _), he, mul_sub]
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hs, zero_mul, sub_zero]

/-- The EIT I criterion as deduced at the end of Ia, for a degree-zero
algebraic boundary and any nonconstant algebraic polynomial. -/
theorem paperIa_boundary_criterion (inputs : IaInputs) (q : Polynomial ℂ)
    (S : Finset ℂ) (w : ℂ → ℂ) (ξ : ℂ)
    (hq : 0 < q.natDegree) (hqa : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hw : ∀ x ∈ S, IsAlgebraic ℚ x ∧ IsAlgebraic ℚ (w x))
    (hs : (∑ x ∈ S, w x) = 0) (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0) :
    IsAlgebraic ℚ (boundaryIntegral q S w ξ) ↔ ∀ z, boundaryIntegral q S w z = 0 := by
  constructor
  · intro hv
    by_cases hl : q.natDegree = 1
    · obtain ⟨a, ha0, b, he⟩ := Polynomial.natDegree_eq_one.mp hl
      have ha := hqa 1
      have hb := hqa 0
      rw [← he] at ha hb
      simp at ha hb
      have hval := (hξ.mul ha).mul hv
      rw [affine_boundary_formula q S w ξ a b ha0 hξ0 hs he.symm] at hval
      have hz := affine_boundary_zero (segment_transfer inputs) S w a b ξ
        ha hb ha0 hξ hξ0 hw hs hval
      intro z
      exact Finset.sum_eq_zero fun x hx => by rw [hz x hx, zero_mul]
    · exact nonlinear_criterion (segment_transfer inputs) q S w ξ (by omega) hqa hw hξ hξ0 hv
  · intro hz
    rw [hz ξ]
    exact isAlgebraic_zero

/-- The same criterion with the integral evaluated on parametrized pieces. -/
theorem paperIa_criterion (inputs : IaInputs) (q : Polynomial ℂ)
    (S : Finset ℂ) (w : ℂ → ℂ) (ξ : ℂ)
    (pieces : Finset ℕ) (p : ℕ → SmoothExpPiece) (c : ℕ → ℂ)
    (hq : 0 < q.natDegree) (hqa : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hw : ∀ x ∈ S, IsAlgebraic ℚ x ∧ IsAlgebraic ℚ (w x))
    (hs : (∑ x ∈ S, w x) = 0) (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hc : ∀ g : ℂ → ℂ, ∑ i ∈ pieces, c i * (g ((p i).path 1) - g ((p i).path 0)) =
      ∑ x ∈ S, w x * g x) :
    IsAlgebraic ℚ (∑ i ∈ pieces, c i * weightedExpPiece q 1 (p i) ξ) ↔
      ∀ z, ∑ i ∈ pieces, c i * weightedExpPiece q 1 (p i) z = 0 := by
  have he (z : ℂ) : (∑ i ∈ pieces, c i * weightedExpPiece q 1 (p i) z) =
      boundaryIntegral q S w z := by
    obtain ⟨g, hg⟩ := weightedExp_primitive q 1 z
    unfold boundaryIntegral
    simp_rw [weightedExpPiece_eq_primitive _ _ _ _ g hg, ← weightedExpSegment_one,
      weightedExpSegment_eq_primitive _ _ _ _ _ g hg]
    rw [hc g]
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hs, zero_mul, sub_zero]
  simp only [he]
  exact paperIa_boundary_criterion inputs q S w ξ hq hqa hw hs hξ hξ0

end EitIa
