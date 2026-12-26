import EitIa.MomentSeriesAnalytic
import EitIa.MomentTaylor
import Mathlib.Analysis.Analytic.Uniqueness

noncomputable section
namespace EitIa

open Filter
open scoped Topology

/-- The entire coefficientwise realization of the moment series agrees with
the weighted exponential segment formed from the embedded data. The Taylor
coefficients agree by the explicit primitive formula for polynomial moments;
the analytic identity principle then gives global equality. -/
theorem eFunctionValue_polynomialSegmentMomentPowerSeries_eq_weightedExpSegment
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K)
    (σ : K →+* ℂ) (i : ι) :
    eFunctionValue (polynomialSegmentMomentPowerSeries K q s A B i) σ =
      fun z => weightedExpSegment ((q i).map σ) ((s i).map σ)
        (σ (A i)) (σ (B i)) z := by
  let f := polynomialSegmentMomentPowerSeries K q s A B i
  let T : IntermediateField ℚ ℂ := ⊤
  let qσ : Polynomial ℂ := (q i).map σ
  let sσ : Polynomial ℂ := (s i).map σ
  let aσ : ℂ := σ (A i)
  let bσ : ℂ := σ (B i)
  let qT : Polynomial T := polynomialLiftToIntermediateField T qσ (fun _ => Set.mem_univ _)
  let sT : Polynomial T := polynomialLiftToIntermediateField T sσ (fun _ => Set.mem_univ _)
  let aT : T := ⟨aσ, Set.mem_univ _⟩
  let bT : T := ⟨bσ, Set.mem_univ _⟩
  let c : ℕ → ℂ := fun n => σ (PowerSeries.coeff n f)
  let p : FormalMultilinearSeries ℂ ℂ ℂ := FormalMultilinearSeries.ofScalars ℂ c
  have hqT : qT.map T.val.toRingHom = qσ := by
    exact polynomial_map_liftToIntermediateField T qσ (fun _ => Set.mem_univ _)
  have hsT : sT.map T.val.toRingHom = sσ := by
    exact polynomial_map_liftToIntermediateField T sσ (fun _ => Set.mem_univ _)
  have hmoment (n : ℕ) :
      T.val (polynomialSegmentMomentOverField qT sT aT bT n) =
        polynomialSegmentMomentOverField qσ sσ aσ bσ n := by
    have htop := polynomialSegmentMomentOverField_map_eq_integral
      T.val.toRingHom qT sT aT bT n
    rw [hqT, hsT] at htop
    have hcomplex := polynomialSegmentMomentOverField_map_eq_integral
      (RingHom.id ℂ) qσ sσ aσ bσ n
    calc
      T.val (polynomialSegmentMomentOverField qT sT aT bT n) = _ := by
        simpa [aT, bT] using htop
      _ = polynomialSegmentMomentOverField qσ sσ aσ bσ n := by
        symm
        simpa using hcomplex
  have hmomentσ (n : ℕ) :
      σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n) =
        polynomialSegmentMomentOverField qσ sσ aσ bσ n := by
    have hmap := polynomialSegmentMomentOverField_map_eq_integral
      σ (q i) (s i) (A i) (B i) n
    have hcomplex := polynomialSegmentMomentOverField_map_eq_integral
      (RingHom.id ℂ) qσ sσ aσ bσ n
    calc
      σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n) = _ := hmap
      _ = polynomialSegmentMomentOverField qσ sσ aσ bσ n := by
        symm
        simpa using hcomplex
  have hcoeff (n : ℕ) :
      σ (PowerSeries.coeff n f) =
        T.val (polynomialSegmentMomentOverField qT sT aT bT n) /
          (Nat.factorial n : ℂ) := by
    change σ (PowerSeries.coeff n
      (polynomialSegmentMomentPowerSeries K q s A B i)) = _
    rw [coeff_polynomialSegmentMomentPowerSeries, map_div₀, map_natCast]
    rw [hmomentσ n, ← hmoment n]
  have hseriesW := weightedExpSegment_hasFPowerSeriesAt_fieldMoments
    T qσ sσ aσ bσ (fun _ => Set.mem_univ _) (fun _ => Set.mem_univ _)
    (Set.mem_univ _) (Set.mem_univ _)
  have hcoefFun : c = fun n =>
      T.val (polynomialSegmentMomentOverField qT sT aT bT n) /
        (Nat.factorial n : ℂ) := by
    funext n
    exact hcoeff n
  have hseriesEq :
      FormalMultilinearSeries.ofScalars ℂ
          (fun n => T.val (polynomialSegmentMomentOverField qT sT aT bT n) /
            (Nat.factorial n : ℂ)) = p := by
    simpa [p] using congrArg (FormalMultilinearSeries.ofScalars ℂ) hcoefFun.symm
  have hW : HasFPowerSeriesAt
      (fun z => weightedExpSegment qσ sσ aσ bσ z) p 0 := by
    rw [← hseriesEq]
    exact hseriesW
  have hweighted (r : NNReal) :
      Summable (fun n => ‖p n‖ * (r : ℝ) ^ n) := by
    have hs := (summable_polynomialSegmentMomentPowerSeries K q s A B σ i
      ((r : ℝ) : ℂ)).norm
    convert hs using 1
    ext n
    simp [p, c, f, Real.norm_of_nonneg r.coe_nonneg, norm_pow]
  have hradius : p.radius = ⊤ := p.radius_eq_top_of_summable_norm hweighted
  have hball : HasFPowerSeriesOnBall p.sum p 0 ⊤ := by
    rw [← hradius]
    exact p.hasFPowerSeriesOnBall (by simp [hradius])
  have hrealization : eFunctionValue f σ = FormalMultilinearSeries.ofScalarsSum c := by
    funext z
    simp [eFunctionValue, FormalMultilinearSeries.ofScalars_sum_eq, c, f,
      smul_eq_mul]
  have hE : HasFPowerSeriesAt (eFunctionValue f σ) p 0 := by
    rw [hrealization]
    simpa [FormalMultilinearSeries.ofScalarsSum, p] using hball.hasFPowerSeriesAt
  have hnear : (eFunctionValue f σ) =ᶠ[𝓝 0]
      (fun z => weightedExpSegment qσ sσ aσ bσ z) := by
    filter_upwards [hE.eventually_hasSum_sub, hW.eventually_hasSum_sub]
      with z hEz hWz
    exact hEz.unique hWz
  have hEanalytic : AnalyticOnNhd ℂ (eFunctionValue f σ) Set.univ := by
    intro z hz
    exact analyticAt_eFunctionValue_polynomialSegmentMomentPowerSeries K q s A B σ i z
  have hWanalytic : AnalyticOnNhd ℂ
      (fun z => weightedExpSegment qσ sσ aσ bσ z) Set.univ := by
    intro z hz
    exact analyticAt_weightedExpSegment qσ sσ aσ bσ z
  exact AnalyticOnNhd.eq_of_eventuallyEq hEanalytic hWanalytic hnear

#print axioms eFunctionValue_polynomialSegmentMomentPowerSeries_eq_weightedExpSegment

end EitIa
