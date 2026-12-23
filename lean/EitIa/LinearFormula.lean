import EitIa.Integral

open scoped Interval

noncomputable section
namespace EitIa

/-- For an affine phase, the segment integral is the endpoint exponential
difference divided by the phase slope in the integration variable, `ξ * a`. -/
theorem expInterval_affine_formula
    (q : Polynomial ℂ) (a b A B ξ : ℂ)
    (hq : q = Polynomial.C a * Polynomial.X + Polynomial.C b)
    (ha : a ≠ 0) (hAB : A ≠ B) (hξ : ξ ≠ 0) :
    (ξ * a) * expInterval q A B ξ =
      Complex.exp (ξ * (a * B + b)) - Complex.exp (ξ * (a * A + b)) := by
  subst q
  let c : ℂ := ξ * a * (B - A)
  have hc : c ≠ 0 := by
    dsimp [c]
    exact mul_ne_zero (mul_ne_zero hξ ha) (sub_ne_zero.mpr hAB.symm)
  have hexp : ∀ t : ℝ,
      (B - A) * Complex.exp
          (ξ * ((Polynomial.C a * Polynomial.X + Polynomial.C b).eval
            (A + (t : ℂ) * (B - A)))) =
        ((B - A) * Complex.exp (ξ * (a * A + b))) * Complex.exp (c * (t : ℂ)) := by
    intro t
    rw [Polynomial.eval_add, Polynomial.eval_C_mul, Polynomial.eval_X,
      Polynomial.eval_C]
    have hexp_arg :
        ξ * (a * (A + (t : ℂ) * (B - A)) + b) =
          ξ * (a * A + b) + c * (t : ℂ) := by
      dsimp [c]
      ring
    rw [hexp_arg, Complex.exp_add]
    ring
  calc
    (ξ * a) * expInterval (Polynomial.C a * Polynomial.X + Polynomial.C b) A B ξ =
        (ξ * a) * ((B - A) * Complex.exp (ξ * (a * A + b))) *
          ∫ t : ℝ in (0 : ℝ)..1, Complex.exp (c * (t : ℂ)) := by
            unfold expInterval
            simp_rw [hexp]
            rw [intervalIntegral.integral_const_mul]
            ring
    _ = Complex.exp (ξ * (a * B + b)) - Complex.exp (ξ * (a * A + b)) := by
      rw [integral_exp_mul_complex hc]
      have harg : ξ * (a * B + b) = ξ * (a * A + b) + c := by
        dsimp [c]
        ring
      rw [harg, Complex.exp_add]
      dsimp [c] at hc ⊢
      simp only [mul_one, mul_zero, Complex.exp_zero]
      field_simp [hc]

end EitIa
