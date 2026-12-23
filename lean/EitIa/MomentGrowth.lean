import Mathlib

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- Along any fixed complex segment, the polynomial phase and amplitude are
bounded on the compact parameter interval. Their bounds give an exponential
majorant for all polynomial segment moments. -/
theorem exists_exponential_bound_polynomial_segment_moment
    (q s : Polynomial ℂ) (A B : ℂ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ m : ℕ,
      ‖∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
          q.eval (A + (t : ℂ) * (B - A)) ^ m‖ ≤ C ^ (m + 1) := by
  let path : ℝ → ℂ := fun t => A + (t : ℂ) * (B - A)
  let qPath : ℝ → ℂ := fun t => q.eval (path t)
  let sPath : ℝ → ℂ := fun t => s.eval (path t)
  have hpath : Continuous path := by
    dsimp [path]
    fun_prop
  have hqcont : Continuous qPath := by
    dsimp [qPath]
    exact q.continuous.comp hpath
  have hscont : Continuous sPath := by
    dsimp [sPath]
    exact s.continuous.comp hpath
  obtain ⟨qBound₀, hqBound₀⟩ :=
    isCompact_Icc.exists_bound_of_continuousOn hqcont.continuousOn
  obtain ⟨sBound₀, hsBound₀⟩ :=
    isCompact_Icc.exists_bound_of_continuousOn hscont.continuousOn
  let qBound : ℝ := max qBound₀ 0
  let sBound : ℝ := max sBound₀ 0
  let ampBound : ℝ := ‖B - A‖ * sBound
  let C : ℝ := 1 + ampBound + qBound
  have hqNonneg : 0 ≤ qBound := le_max_right _ _
  have hsNonneg : 0 ≤ sBound := le_max_right _ _
  have hampNonneg : 0 ≤ ampBound := mul_nonneg (norm_nonneg _) hsNonneg
  have hqC : qBound ≤ C := by
    dsimp [C]
    linarith [hampNonneg, hqNonneg]
  have hampC : ampBound ≤ C := by
    dsimp [C]
    linarith [hampNonneg, hqNonneg]
  have hC : 1 ≤ C := by
    dsimp [C]
    linarith [hampNonneg, hqNonneg]
  refine ⟨C, hC, ?_⟩
  intro m
  let f : ℝ → ℂ := fun t => (B - A) * sPath t * qPath t ^ m
  have hqBound (t : ℝ) (ht : t ∈ Set.Icc 0 1) : ‖qPath t‖ ≤ qBound := by
    exact (hqBound₀ t ht).trans (le_max_left _ _)
  have hsBound (t : ℝ) (ht : t ∈ Set.Icc 0 1) : ‖sPath t‖ ≤ sBound := by
    exact (hsBound₀ t ht).trans (le_max_left _ _)
  have hnorm : ∀ t ∈ Ι (0 : ℝ) 1, ‖f t‖ ≤ ampBound * qBound ^ m := by
    intro t ht
    have htIcc : t ∈ Set.Icc (0 : ℝ) 1 := by
      rw [Set.uIoc_of_le zero_le_one] at ht
      exact Set.Ioc_subset_Icc_self ht
    dsimp [f, ampBound]
    calc
      ‖(B - A) * sPath t * qPath t ^ m‖ ≤
          ‖(B - A) * sPath t‖ * ‖qPath t ^ m‖ := norm_mul_le _ _
      _ ≤ (‖B - A‖ * ‖sPath t‖) * ‖qPath t ^ m‖ := by
        exact mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _)
      _ ≤ (‖B - A‖ * sBound) * qBound ^ m := by
        apply mul_le_mul
        · exact mul_le_mul_of_nonneg_left (hsBound t htIcc) (norm_nonneg _)
        · calc
            ‖qPath t ^ m‖ ≤ ‖qPath t‖ ^ m := norm_pow_le _ _
            _ ≤ qBound ^ m := pow_le_pow_left₀ (norm_nonneg _) (hqBound t htIcc) _
        · exact norm_nonneg _
        · exact mul_nonneg (norm_nonneg _) hsNonneg
  have hIntegral :
      ‖∫ t : ℝ in (0 : ℝ)..1, f t‖ ≤ ampBound * qBound ^ m := by
    have h := intervalIntegral.norm_integral_le_of_norm_le_const hnorm
    simpa using h
  have hpow : qBound ^ m ≤ C ^ m := pow_le_pow_left₀ hqNonneg hqC m
  have hprod : ampBound * qBound ^ m ≤ C ^ (m + 1) := by
    calc
      ampBound * qBound ^ m ≤ C * C ^ m :=
        mul_le_mul hampC hpow (pow_nonneg hqNonneg _) (by linarith [hC])
      _ = C ^ (m + 1) := by rw [pow_succ]; ring
  calc
    ‖∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (path t) * q.eval (path t) ^ m‖ =
        ‖∫ t : ℝ in (0 : ℝ)..1, f t‖ := by rfl
    _ ≤ ampBound * qBound ^ m := hIntegral
    _ ≤ C ^ (m + 1) := hprod

#print axioms exists_exponential_bound_polynomial_segment_moment
end EitIa
