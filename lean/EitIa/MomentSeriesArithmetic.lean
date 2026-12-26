import EitIa.MomentPowerSeries
import EitIa.MomentFieldDenominators

noncomputable section
namespace EitIa

/-- The finite family of moment power series has both arithmetic clauses
needed for an E-function coefficient interface: one natural exponential base
bounds every factorial-scaled coefficient under every ring embedding, and
positive denominators of exponential size clear all scaled coefficients up
to each cutoff. This theorem makes no convergence or holonomicity claim. -/
theorem exists_arithmetic_bounds_for_finite_family_moment_series
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ d C : ℕ, 0 < d ∧ 1 < C ∧
      (∀ (σ : K →+* ℂ) (i : ι) (n : ℕ),
        ‖σ (factorialScaledCoeff
          (polynomialSegmentMomentPowerSeries K q s A B i) n)‖ ≤
            (C : ℝ) ^ (n + 1)) ∧
      ∀ N, ∃ D : ℕ,
        D = finiteFamilyPolynomialSegmentMomentCommonDenominator
          (fun i => (s i).map K.val.toRingHom)
          (fun i => (q i).map K.val.toRingHom) d N ∧
        0 < D ∧
        (D : ℝ) ≤ (C : ℝ) ^ (N + 1) ∧
        ∀ i n, n ≤ N →
          IsIntegral ℤ
            ((D : K) *
              factorialScaledCoeff
                (polynomialSegmentMomentPowerSeries K q s A B i) n) := by
  obtain ⟨Cg, hCg, hGrowth⟩ :=
    exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries_ringHom
      K q s A B
  obtain ⟨d, Cd, hd, hCd, hDenominators⟩ :=
    exists_common_denominator_for_finite_dimensional_field_family_moments
      K s q A B
  let C : ℕ := max Cg Cd
  have hC : 1 < C := by
    dsimp [C]
    omega
  refine ⟨d, C, hd, hC, ?_, ?_⟩
  · intro σ i n
    calc
      ‖σ (factorialScaledCoeff
          (polynomialSegmentMomentPowerSeries K q s A B i) n)‖ ≤
          (Cg : ℝ) ^ (n + 1) := hGrowth σ i n
      _ ≤ (C : ℝ) ^ (n + 1) := by
        gcongr
        exact_mod_cast (le_max_left Cg Cd)
  · intro N
    obtain ⟨D, hD, hDpos, hDbound, hDclear⟩ := hDenominators N
    refine ⟨D, hD, hDpos, ?_, ?_⟩
    · calc
        (D : ℝ) ≤ (Cd : ℝ) ^ (N + 1) := hDbound
        _ ≤ (C : ℝ) ^ (N + 1) := by
          gcongr
          exact_mod_cast (le_max_right Cg Cd)
    · intro i n hn
      rw [factorialScaledCoeff_polynomialSegmentMomentPowerSeries]
      exact hDclear i n hn

#print axioms exists_arithmetic_bounds_for_finite_family_moment_series

end EitIa
