import Mathlib

open scoped Interval

noncomputable section
namespace EitIa

def expInterval (q : Polynomial ℂ) (A B z : ℂ) : ℂ :=
  ∫ t : ℝ in (0 : ℝ)..1, (B - A) * Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))

theorem expInterval_zero (q : Polynomial ℂ) (A B : ℂ) :
    expInterval q A B 0 = B - A := by
  simp [expInterval, intervalIntegral.integral_const]

#print axioms expInterval_zero
end EitIa
