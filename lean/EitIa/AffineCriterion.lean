import EitIa.AffineTransfer

open scoped BigOperators

noncomputable section
namespace EitIa

set_option maxHeartbeats 2000000 in
/-- An algebraic affine exponential sum with degree-zero coefficients
must have all its coefficients zero under finite-segment transfer. -/
theorem affine_boundary_zero
    (ht : FiniteSegmentTransferStatement)
    (S : Finset ℂ) (w : ℂ → ℂ) (a b ξ : ℂ)
    (ha : IsAlgebraic ℚ a) (hb : IsAlgebraic ℚ b)
    (ha0 : a ≠ 0) (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hw : ∀ x ∈ S, IsAlgebraic ℚ x ∧ IsAlgebraic ℚ (w x))
    (hs : (∑ x ∈ S, w x) = 0)
    (hv : IsAlgebraic ℚ (∑ x ∈ S, w x * Complex.exp ((a*x+b)*ξ))) :
    ∀ x ∈ S, w x = 0 := by
  classical
  let p : ℂ → ℂ := fun x => a*x+b
  let T : Finset ℂ := S.image p
  let E : Finset ℂ := insert 0 T
  let V : ℂ := ∑ x ∈ S, w x * Complex.exp (p x * ξ)
  let c : ℂ → ℂ := fun γ =>
    (if γ ∈ T then w ((γ-b)/a) else 0) - (if γ = 0 then V else 0)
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
  have hinj : Function.Injective p := by
    intro x y h
    dsimp only [p] at h
    exact mul_left_cancel₀ ha0 (add_right_cancel h)
  have hrev (x : ℂ) : (p x - b) / a = x := by
    dsimp [p]
    field_simp
    ring
  have hd : d.Admissible := by simp [SegmentFamily.Admissible, d]
  have hc : ∀ γ ∈ E, IsAlgebraic ℚ γ ∧ IsAlgebraic ℚ (c γ) := by
    intro γ hγ
    have hγ' : γ = 0 ∨ γ ∈ T := by simpa [E] using hγ
    have hγalg : IsAlgebraic ℚ γ := by
      rcases hγ' with h | h
      · simpa [h] using (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))
      · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp h
        exact (ha.mul (hw x hx).1).add hb
    refine ⟨hγalg, ?_⟩
    have hfirst : IsAlgebraic ℚ (if γ ∈ T then w ((γ-b)/a) else 0) := by
      split_ifs with h
      · obtain ⟨x, hx, he⟩ := Finset.mem_image.mp h
        rw [← he, hrev]
        exact (hw x hx).2
      · exact isAlgebraic_zero
    have hsecond : IsAlgebraic ℚ (if γ = 0 then V else 0) := by
      split_ifs
      · exact hv
      · exact isAlgebraic_zero
    exact hfirst.sub hsecond
  have hsum : (∑ γ ∈ E,
      (if γ ∈ T then w ((γ-b)/a) else 0) * Complex.exp (γ*ξ)) = V := by
    calc
      _ = ∑ γ ∈ T,
          (if γ ∈ T then w ((γ-b)/a) else 0) * Complex.exp (γ*ξ) := by
            symm
            apply Finset.sum_subset (Finset.subset_insert 0 T)
            intro γ hγ hγT
            simp [hγT]
      _ = ∑ x ∈ S, w x * Complex.exp (p x * ξ) := by
            rw [show T = S.image p from rfl, Finset.sum_image hinj.injOn]
            apply Finset.sum_congr rfl
            intro x hx
            simp [Finset.mem_image.mpr ⟨x, hx, rfl⟩, hrev]
      _ = V := rfl
  have hzero : (∑ γ ∈ E, (if γ = 0 then V else 0) * Complex.exp (γ*ξ)) = V := by
    simp [ite_mul, E]
  have hp : exponentialPolynomial E c ξ = 0 := by
    unfold exponentialPolynomial
    simp only [c, sub_mul, Finset.sum_sub_distrib]
    rw [hsum, hzero, sub_self]
  have hrel : segmentPeriod d ξ + exponentialPolynomial E c ξ = 0 := by
    rw [hp]
    simp [segmentPeriod, d]
  obtain ⟨_, hcoeff⟩ := ht d E c ξ hd hξ hξ0 hc hrel
  have hpoint (x : ℂ) (hx : x ∈ S) : w x = (if p x = 0 then V else 0) := by
    have hpx : p x ∈ T := Finset.mem_image.mpr ⟨x, hx, rfl⟩
    have h := hcoeff (p x) (Finset.mem_insert_of_mem hpx)
    simpa [c, hpx, hrev, sub_eq_zero] using h
  intro x hx
  by_cases hp0 : p x = 0
  · have hrest : ∀ y ∈ S, y ≠ x → w y = 0 := by
      intro y hy hyx
      have hpy : p y ≠ 0 := fun h => hyx (hinj (h.trans hp0.symm))
      simpa [hpy] using hpoint y hy
    have : (∑ y ∈ S, w y) = w x := by
      exact Finset.sum_eq_single x (fun y hy hyx => hrest y hy hyx)
        (fun h => False.elim (h hx))
    rw [this] at hs
    exact hs
  · simpa [hp0] using hpoint x hx

#print axioms affine_boundary_zero
end EitIa
