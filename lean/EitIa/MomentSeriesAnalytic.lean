import EitIa.EFunction
import EitIa.MomentSeriesConvergence
import Mathlib.Analysis.Analytic.ChangeOrigin

noncomputable section
namespace EitIa

/-- The coefficientwise complex realization of the moment power series is
analytic everywhere. The global summability theorem supplies convergence at
every radius, so Mathlib's formal-series radius is infinite. -/
theorem analyticAt_eFunctionValue_polynomialSegmentMomentPowerSeries
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K)
    (σ : K →+* ℂ) (i : ι) (z : ℂ) :
    AnalyticAt ℂ
      (eFunctionValue (polynomialSegmentMomentPowerSeries K q s A B i) σ) z := by
  let f := polynomialSegmentMomentPowerSeries K q s A B i
  let c : ℕ → ℂ := fun n => σ (PowerSeries.coeff n f)
  let p : FormalMultilinearSeries ℂ ℂ ℂ := FormalMultilinearSeries.ofScalars ℂ c
  have hweighted (r : NNReal) :
      Summable (fun n => ‖p n‖ * (r : ℝ) ^ n) := by
    have hs := (summable_polynomialSegmentMomentPowerSeries K q s A B σ i
      ((r : ℝ) : ℂ)).norm
    convert hs using 1
    ext n
    simp [p, c, f, FormalMultilinearSeries.ofScalars_norm,
      Real.norm_of_nonneg r.coe_nonneg, norm_mul, norm_pow]
  have hradius : p.radius = ⊤ := p.radius_eq_top_of_summable_norm hweighted
  have hseries : HasFPowerSeriesOnBall p.sum p 0 ⊤ := by
    rw [← hradius]
    exact p.hasFPowerSeriesOnBall (by simp [hradius])
  have hrealization :
      eFunctionValue f σ = FormalMultilinearSeries.ofScalarsSum c := by
    funext w
    rw [eFunctionValue, FormalMultilinearSeries.ofScalars_sum_eq]
    simp [c, f, smul_eq_mul]
  rw [hrealization]
  simpa [FormalMultilinearSeries.ofScalarsSum, p] using
    (hseries.changeOrigin (y := z) (by simp)).analyticAt

#print axioms analyticAt_eFunctionValue_polynomialSegmentMomentPowerSeries

end EitIa
