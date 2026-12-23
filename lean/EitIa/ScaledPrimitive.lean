import EitIa.PrimitiveEvaluation
import EitIa.ScaledCoefficients

open Polynomial

noncomputable section
namespace EitIa

/-- If the coefficients of a polynomial become algebraic integers after
multiplication by `d^a`, and the endpoint becomes an algebraic integer after
multiplication by `d`, then `d^(a+r+1) * lcmUpto (r+1)` clears the primitive
value at that endpoint, for a polynomial of degree at most `r`. -/
theorem integral_scaled_lcm_mul_polynomialPrimitive_eval
    (p : Polynomial ℂ) (x : ℂ) (d a r : ℕ)
    (hdeg : p.natDegree ≤ r)
    (hp : ∀ n, IsIntegral ℤ ((d : ℂ) ^ a * p.coeff n))
    (hx : IsIntegral ℤ ((d : ℂ) * x)) :
    IsIntegral ℤ
      ((d : ℂ) ^ (a + r + 1) * (Nat.lcmUpto (r + 1) : ℂ) *
        (polynomialPrimitive p).eval x) := by
  classical
  let D : ℂ := d
  have hterm : ∀ n ∈ p.support,
      IsIntegral ℤ
        (D ^ (a + r + 1) * (Nat.lcmUpto (r + 1) : ℂ) *
          ((p.coeff n / (n + 1 : ℂ)) * x ^ (n + 1))) := by
    intro n hn
    have hdegree : n ≤ p.natDegree := by
      have hle : (n : WithBot ℕ) ≤ p.degree :=
        Polynomial.le_degree_of_ne_zero (Polynomial.mem_support_iff.mp hn)
      have hle' : (n : WithBot ℕ) ≤ (p.natDegree : WithBot ℕ) :=
        hle.trans p.degree_le_natDegree
      exact WithBot.coe_le_coe.mp hle'
    have hnr : n ≤ r := hdegree.trans hdeg
    have hden : 1 ≤ n + 1 := by omega
    have hden_bound : n + 1 ≤ r + 1 := by omega
    have hcoeff : IsIntegral ℤ (D ^ a * p.coeff n) := by
      simpa [D] using hp n
    have hxpow : IsIntegral ℤ ((D * x) ^ (n + 1)) := by
      simpa [D] using hx.pow (n + 1)
    have hDpow : IsIntegral ℤ (D ^ (r - n)) := by
      simpa [D] using (isIntegral_natCast d).pow (r - n)
    have hscaled :
        IsIntegral ℤ
          ((D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n)) :=
      hcoeff.mul hxpow |>.mul hDpow
    have hpow₁ : D ^ a * D ^ (n + 1) = D ^ (a + (n + 1)) := by
      rw [← pow_add]
    have hpow₂ : D ^ (a + (n + 1)) * D ^ (r - n) =
        D ^ ((a + (n + 1)) + (r - n)) := by
      rw [← pow_add]
    have hexp : (a + (n + 1)) + (r - n) = a + r + 1 := by omega
    have hscale :
        (D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n) =
          D ^ (a + r + 1) * p.coeff n * x ^ (n + 1) := by
      calc
        (D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n) =
            D ^ a * D ^ (n + 1) * D ^ (r - n) * p.coeff n * x ^ (n + 1) := by
              rw [mul_pow]
              ring
        _ = D ^ (a + (n + 1)) * D ^ (r - n) * p.coeff n * x ^ (n + 1) := by
              rw [hpow₁]
        _ = D ^ ((a + (n + 1)) + (r - n)) * p.coeff n * x ^ (n + 1) := by
              rw [hpow₂]
        _ = D ^ (a + r + 1) * p.coeff n * x ^ (n + 1) := by
              rw [hexp]
    have hclear := integral_lcm_mul_division
      ((D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n)) 1
      (n + 1) (r + 1) hden hden_bound hscaled isIntegral_one
    have hden_ne : (n + 1 : ℂ) ≠ 0 := by
      exact_mod_cast (Nat.ne_of_gt (by omega : 0 < n + 1))
    have hterm_eq :
        (Nat.lcmUpto (r + 1) : ℂ) *
          (((D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n)) /
            (n + 1 : ℂ)) * 1 =
          D ^ (a + r + 1) * (Nat.lcmUpto (r + 1) : ℂ) *
            ((p.coeff n / (n + 1 : ℂ)) * x ^ (n + 1)) := by
      rw [hscale]
      field_simp [hden_ne]
    have hclear' : IsIntegral ℤ
        ((Nat.lcmUpto (r + 1) : ℂ) *
          (((D ^ a * p.coeff n) * (D * x) ^ (n + 1) * D ^ (r - n)) /
            (n + 1 : ℂ)) * 1) := by
      simpa only [Nat.cast_add, Nat.cast_one] using hclear
    rw [hterm_eq] at hclear'
    exact hclear'
  have hEval : (polynomialPrimitive p).eval x =
      ∑ n ∈ p.support, p.coeff n / (n + 1 : ℂ) * x ^ (n + 1) := by
    unfold polynomialPrimitive
    rw [Polynomial.eval_sum, Polynomial.sum_def]
    simp only [Polynomial.eval_monomial]
  rw [hEval, Finset.mul_sum]
  exact IsIntegral.sum (s := p.support)
    (f := fun n => D ^ (a + r + 1) * (Nat.lcmUpto (r + 1) : ℂ) *
      ((p.coeff n / (n + 1 : ℂ)) * x ^ (n + 1))) hterm

/-- The endpoint primitive bound also applies to the straight segment
integral, since the latter is the difference of the primitive values at its
endpoints. -/
theorem integral_scaled_lcm_mul_polynomial_segment_integral
    (p : Polynomial ℂ) (A B : ℂ) (d a r : ℕ)
    (hdeg : p.natDegree ≤ r)
    (hp : ∀ n, IsIntegral ℤ ((d : ℂ) ^ a * p.coeff n))
    (hA : IsIntegral ℤ ((d : ℂ) * A))
    (hB : IsIntegral ℤ ((d : ℂ) * B)) :
    IsIntegral ℤ
      ((d : ℂ) ^ (a + r + 1) * (Nat.lcmUpto (r + 1) : ℂ) *
        (∫ t : ℝ in (0 : ℝ)..1,
          (B - A) * p.eval (A + (t : ℂ) * (B - A)))) := by
  rw [polynomial_segment_integral_eq_primitive, mul_sub]
  exact (integral_scaled_lcm_mul_polynomialPrimitive_eval p B d a r hdeg hp hB).sub
    (integral_scaled_lcm_mul_polynomialPrimitive_eval p A d a r hdeg hp hA)

/-- If one integer clears all coefficients of `s` and `q`, then the same
integer raised to `m+1` clears the coefficients of `s*q^m`. Combining this
with the scaled primitive estimate gives an explicit denominator bound for
the corresponding polynomial segment moment. -/
theorem integral_scaled_lcm_mul_polynomial_segment_moment
    (s q : Polynomial ℂ) (A B : ℂ) (d m : ℕ)
    (hs : ∀ n, IsIntegral ℤ ((d : ℂ) * s.coeff n))
    (hq : ∀ n, IsIntegral ℤ ((d : ℂ) * q.coeff n))
    (hA : IsIntegral ℤ ((d : ℂ) * A))
    (hB : IsIntegral ℤ ((d : ℂ) * B)) :
    IsIntegral ℤ
      ((d : ℂ) ^ ((m + 1) + (s.natDegree + m * q.natDegree) + 1) *
        (Nat.lcmUpto (s.natDegree + m * q.natDegree + 1) : ℂ) *
        (∫ t : ℝ in (0 : ℝ)..1,
          (B - A) * (s * q ^ m).eval (A + (t : ℂ) * (B - A)))) := by
  let r := s.natDegree + m * q.natDegree
  have hdegree : (s * q ^ m).natDegree ≤ r := by
    dsimp [r]
    exact (Polynomial.natDegree_mul_le.trans
      (Nat.add_le_add_left Polynomial.natDegree_pow_le _))
  have hcoeffNat := integral_scaled_coeff_mul_pow s q d hs hq m
  have hcoeff : ∀ n, IsIntegral ℤ ((d : ℂ) ^ (m + 1) * (s * q ^ m).coeff n) := by
    intro n
    simpa only [Nat.cast_pow] using hcoeffNat n
  simpa [r] using
    (integral_scaled_lcm_mul_polynomial_segment_integral
      (s * q ^ m) A B d (m + 1) r hdegree hcoeff hA hB)

#print axioms integral_scaled_lcm_mul_polynomialPrimitive_eval
#print axioms integral_scaled_lcm_mul_polynomial_segment_integral
#print axioms integral_scaled_lcm_mul_polynomial_segment_moment

end EitIa
