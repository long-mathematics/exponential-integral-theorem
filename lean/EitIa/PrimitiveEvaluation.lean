import EitIa.AlgebraicMoments
import EitIa.PrimitiveDenominator

open Polynomial
open scoped Interval

noncomputable section
namespace EitIa

/-- The lcm of the integers through `d + 1` clears the denominators of the
primitive of a polynomial of degree at most `d`, when its coefficients and
the evaluation point are algebraic integers. -/
theorem integral_lcm_mul_polynomialPrimitive_eval
    (p : Polynomial ℂ) (x : ℂ) (d : ℕ)
    (hdeg : p.natDegree ≤ d)
    (hp : ∀ n, IsIntegral ℤ (p.coeff n))
    (hx : IsIntegral ℤ x) :
    IsIntegral ℤ
      ((Nat.lcmUpto (d + 1) : ℂ) * (EitIa.polynomialPrimitive p).eval x) := by
  classical
  let L : ℂ := (Nat.lcmUpto (d + 1) : ℂ)
  have hterm : ∀ n ∈ p.support,
      IsIntegral ℤ (L * ((p.coeff n / (n + 1 : ℂ)) * x ^ (n + 1))) := by
    intro n hn
    have hdegree : n ≤ p.natDegree := by
      have hle : (n : WithBot ℕ) ≤ p.degree :=
        Polynomial.le_degree_of_ne_zero (Polynomial.mem_support_iff.mp hn)
      have hle' : (n : WithBot ℕ) ≤ (p.natDegree : WithBot ℕ) :=
        hle.trans p.degree_le_natDegree
      exact WithBot.coe_le_coe.mp hle'
    have hden : 1 ≤ n + 1 := by omega
    have hden_bound : n + 1 ≤ d + 1 := by omega
    have h := integral_lcm_mul_division
      (p.coeff n) (x ^ (n + 1)) (n + 1) (d + 1)
      hden hden_bound (hp n) (hx.pow (n + 1))
    simpa [L, mul_assoc] using h
  have hEval : (EitIa.polynomialPrimitive p).eval x =
      ∑ n ∈ p.support, p.coeff n / (n + 1 : ℂ) * x ^ (n + 1) := by
    unfold EitIa.polynomialPrimitive
    rw [Polynomial.eval_sum, Polynomial.sum_def]
    simp only [Polynomial.eval_monomial]
  rw [hEval, Finset.mul_sum]
  exact IsIntegral.sum (s := p.support)
    (f := fun n => L * ((p.coeff n / (n + 1 : ℂ)) * x ^ (n + 1))) hterm

/-- The same lcm clears the integral of a polynomial along a segment when
its coefficients and endpoints are algebraic integers. -/
theorem integral_lcm_mul_polynomial_segment_integral
    (p : Polynomial ℂ) (A B : ℂ) (d : ℕ)
    (hdeg : p.natDegree ≤ d)
    (hp : ∀ n, IsIntegral ℤ (p.coeff n))
    (hA : IsIntegral ℤ A) (hB : IsIntegral ℤ B) :
    IsIntegral ℤ ((Nat.lcmUpto (d + 1) : ℂ) *
      (∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * p.eval (A + (t : ℂ) * (B - A)))) := by
  rw [polynomial_segment_integral_eq_primitive, mul_sub]
  exact (integral_lcm_mul_polynomialPrimitive_eval p B d hdeg hp hB).sub
    (integral_lcm_mul_polynomialPrimitive_eval p A d hdeg hp hA)

end EitIa

#print axioms EitIa.integral_lcm_mul_polynomialPrimitive_eval
#print axioms EitIa.integral_lcm_mul_polynomial_segment_integral
