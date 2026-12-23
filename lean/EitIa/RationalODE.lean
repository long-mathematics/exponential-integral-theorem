import Mathlib

open scoped Polynomial

noncomputable section
namespace EitIa

/-- A polynomial Wronskian has strictly smaller degree than a nonzero
constant multiple of the product. This is the rational-function form of the
fact that a logarithmic derivative cannot be a nonzero constant. -/
theorem wronskian_ne_constant_mul {K : Type*} [Field K]
    (p q : K[X]) (ξ : K) (hp : p ≠ 0) (hq : q ≠ 0) (hξ : ξ ≠ 0) :
    Polynomial.wronskian p q ≠ Polynomial.C ξ * (p * q) := by
  intro heq
  have hlt : (Polynomial.wronskian p q).degree < (p * q).degree := by
    simpa only [Polynomial.degree_mul] using Polynomial.degree_wronskian_lt_add hp hq
  rw [heq, Polynomial.degree_C_mul hξ] at hlt
  exact (lt_irrefl _ hlt)

/-- After clearing the denominator in `h' + ξ h = 0`, with `h = p / q`,
the numerator must vanish when `q` and `ξ` are nonzero. -/
theorem rational_homogeneous_numerator_eq_zero {K : Type*} [Field K]
    (p q : K[X]) (ξ : K) (hq : q ≠ 0) (hξ : ξ ≠ 0)
    (hode : p.derivative * q - p * q.derivative + Polynomial.C ξ * (p * q) = 0) :
    p = 0 := by
  by_contra hp
  apply wronskian_ne_constant_mul p q ξ hp hq hξ
  unfold Polynomial.wronskian
  linear_combination -hode

#print axioms rational_homogeneous_numerator_eq_zero
end EitIa
