import EitIa.MomentSeriesArithmetic
import Mathlib.Analysis.Normed.Algebra.Exponential

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- The factorial-scaled exponential bound for the formal moment series implies
absolute summability at every complex point and every field embedding. The
comparison series is the exponential series at `(C : ℂ) * z`. -/
theorem summable_polynomialSegmentMomentPowerSeries
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∀ (σ : K →+* ℂ) (i : ι) (z : ℂ),
      Summable (fun n : ℕ =>
        σ (PowerSeries.coeff n (polynomialSegmentMomentPowerSeries K q s A B i)) * z ^ n) := by
  obtain ⟨d, C, hd, hC, hGrowth, hDen⟩ :=
    exists_arithmetic_bounds_for_finite_family_moment_series K q s A B
  intro σ i z
  let f := polynomialSegmentMomentPowerSeries K q s A B i
  let a : ℝ := C
  let majorant : ℕ → ℂ := fun n =>
    (C : ℂ) * (((C : ℂ) * z) ^ n / (Nat.factorial n : ℂ))
  have hExp : Summable majorant := by
    simpa [majorant] using
      (Summable.mul_left (C : ℂ)
        (NormedSpace.expSeries_div_summable ((C : ℂ) * z)))
  have hFactPos (n : ℕ) : 0 < (Nat.factorial n : ℝ) := by
    exact_mod_cast Nat.factorial_pos n
  have hCoeffBound (n : ℕ) :
      ‖σ (PowerSeries.coeff n f)‖ ≤ a ^ (n + 1) / (Nat.factorial n : ℝ) := by
    have hscaled := hGrowth σ i n
    rw [factorialScaledCoeff_polynomialSegmentMomentPowerSeries] at hscaled
    have hcoeff : PowerSeries.coeff n f =
        polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n /
          (Nat.factorial n : K) := by
      simp [f, polynomialSegmentMomentPowerSeries]
    have hcoeffMap : σ (PowerSeries.coeff n f) =
        σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n) /
          (Nat.factorial n : ℂ) := by
      rw [hcoeff, map_div₀, map_natCast]
    rw [hcoeffMap, norm_div, Complex.norm_natCast]
    have hscaled' :
        ‖σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n)‖ ≤
          a ^ (n + 1) := by simpa [a] using hscaled
    exact div_le_div_of_nonneg_right hscaled' (le_of_lt (hFactPos n))
  have htermBound (n : ℕ) :
      ‖σ (PowerSeries.coeff n f) * z ^ n‖ ≤ ‖majorant n‖ := by
    rw [norm_mul, norm_pow, norm_mul, norm_div, Complex.norm_natCast,
      Complex.norm_natCast, norm_pow]
    have hCpos : 0 < (C : ℝ) := by exact_mod_cast (show 0 < C by omega)
    have hnormCast : ‖(C : ℂ)‖ = (C : ℝ) := by simp
    have hnormScale : ‖(C : ℂ) * z‖ = (C : ℝ) * ‖z‖ := by
      rw [norm_mul, hnormCast]
    rw [hnormScale]
    calc
      ‖σ (PowerSeries.coeff n f)‖ * ‖z‖ ^ n ≤
          (a ^ (n + 1) / (Nat.factorial n : ℝ)) * ‖z‖ ^ n :=
        mul_le_mul_of_nonneg_right (hCoeffBound n) (by positivity)
      _ = (C : ℝ) * (((C : ℝ) * ‖z‖) ^ n / (Nat.factorial n : ℝ)) := by
        dsimp [a]
        have hfactne : (Nat.factorial n : ℝ) ≠ 0 := (hFactPos n).ne'
        field_simp [hfactne]
        rw [pow_succ, mul_pow]
        ring
  exact hExp.norm.of_norm_bounded htermBound

#print axioms summable_polynomialSegmentMomentPowerSeries

end EitIa
