import EitIa.Family

open scoped Interval BigOperators Topology
open Set Filter

noncomputable section
namespace EitIa

/-- Differentiating a polynomial-amplitude exponential integral with respect
 to its complex parameter inserts the phase polynomial into the amplitude. -/
theorem hasDerivAt_weightedExpSegment (q s : Polynomial ℂ) (A B z : ℂ) :
    HasDerivAt (fun w => weightedExpSegment q s A B w)
      (weightedExpSegment q (s * q) A B z) z := by
  let x : ℝ → ℂ := fun t => A + (t : ℂ) * (B - A)
  let f : ℂ → ℝ → ℂ := fun w t =>
    (B - A) * s.eval (x t) * Complex.exp (w * q.eval (x t))
  let d : ℂ → ℝ → ℂ := fun w t =>
    (B - A) * s.eval (x t) * q.eval (x t) * Complex.exp (w * q.eval (x t))
  let u : Set ℂ := Set.univ
  have hu : u ∈ 𝓝 z := by simp [u]
  have hF₁ : ContinuousOn f.uncurry (u ×ˢ Set.uIcc (0 : ℝ) 1) := by
    unfold f x u
    fun_prop
  have hF₂ : ∀ t ∈ Set.uIcc (0 : ℝ) 1,
      DifferentiableOn ℂ (fun w => f w t) u := by
    intro t ht w hw
    unfold f
    fun_prop
  have hD w t : HasDerivAt (fun v => f v t) (d w t) w := by
    unfold f d
    simpa [mul_assoc, mul_left_comm, mul_comm] using
      (((Complex.hasDerivAt_exp (w * q.eval (x t))).comp w
        ((hasDerivAt_id w).mul_const (q.eval (x t)))).const_mul
        ((B - A) * s.eval (x t)))
  have hF₃ : ContinuousOn
      (fun p : ℂ × ℝ => fderiv ℂ (fun y => f y p.2) p.1)
      (u ×ˢ Set.uIcc (0 : ℝ) 1) := by
    have hc : ContinuousOn (fun p : ℂ × ℝ =>
        d p.1 p.2 • ContinuousLinearMap.id ℂ ℂ)
        (u ×ˢ Set.uIcc (0 : ℝ) 1) := by
      unfold d x
      fun_prop
    apply hc.congr
    intro p hp
    calc
      fderiv ℂ (fun y => f y p.2) p.1 =
          ContinuousLinearMap.toSpanSingleton ℂ (d p.1 p.2) :=
        (hD p.1 p.2).hasFDerivAt.fderiv
      _ = d p.1 p.2 • ContinuousLinearMap.id ℂ ℂ := by
        ext
        simp [ContinuousLinearMap.toSpanSingleton_apply]
  have hparam := intervalIntegral.hasFDerivAt_integral_of_continuousOn_fderiv
    (μ := MeasureTheory.volume) (u := u) hu hF₁ hF₂ hF₃
  have hderiv := hparam.hasDerivAt
  have hfd (t : ℝ) :
      fderiv ℂ (fun w => f w t) z = d z t • ContinuousLinearMap.id ℂ ℂ := by
    calc
      fderiv ℂ (fun w => f w t) z =
          ContinuousLinearMap.toSpanSingleton ℂ (d z t) :=
        (hD z t).hasFDerivAt.fderiv
      _ = d z t • ContinuousLinearMap.id ℂ ℂ := by
        ext
        simp [ContinuousLinearMap.toSpanSingleton_apply]
  have hfdInt : IntervalIntegrable
      (fun t : ℝ => fderiv ℂ (fun w => f w t) z) MeasureTheory.volume 0 1 := by
    have hcont : Continuous (fun t : ℝ => d z t • ContinuousLinearMap.id ℂ ℂ) := by
      unfold d x
      fun_prop
    simpa only [← hfd] using hcont.intervalIntegrable 0 1
  have hcoeff :
      (∫ t : ℝ in (0 : ℝ)..1, fderiv ℂ (fun w => f w t) z) 1 =
        ∫ t : ℝ in (0 : ℝ)..1, d z t := by
    rw [ContinuousLinearMap.intervalIntegral_apply hfdInt]
    simp_rw [hfd]
    simp
  have hderiv' : HasDerivAt
      (fun w => ∫ t : ℝ in (0 : ℝ)..1, f w t)
      (∫ t : ℝ in (0 : ℝ)..1, d z t) z := by
    convert hderiv using 1
    change (∫ t : ℝ in (0 : ℝ)..1, d z t) =
      (∫ t : ℝ in (0 : ℝ)..1, fderiv ℂ (fun w => f w t) z) 1
    exact hcoeff.symm
  have hint : (∫ t : ℝ in (0 : ℝ)..1, d z t) =
      weightedExpSegment q (s * q) A B z := by
    rw [weightedExpSegment]
    apply intervalIntegral.integral_congr
    intro t ht
    simp only [d, x, Polynomial.eval_mul]
    ring
  have hderiv'' := hderiv'.congr_deriv hint
  simpa [f, x, weightedExpSegment] using hderiv''

#print axioms hasDerivAt_weightedExpSegment
end EitIa
