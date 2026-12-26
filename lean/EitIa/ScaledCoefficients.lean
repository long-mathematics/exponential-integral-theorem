import Mathlib

noncomputable section
namespace EitIa

/-- Scaling coefficients by `a*b` is compatible with polynomial
multiplication: each antidiagonal summand is the product of the two scaled
coefficients, hence remains integral. -/
theorem integral_scaled_coeff_mul
    (p q : Polynomial ℂ) (a b : ℕ)
    (hp : ∀ n, IsIntegral ℤ ((a : ℂ) * p.coeff n))
    (hq : ∀ n, IsIntegral ℤ ((b : ℂ) * q.coeff n)) :
    ∀ n, IsIntegral ℤ (((a * b : ℕ) : ℂ) * (p * q).coeff n) := by
  intro n
  rw [Polynomial.coeff_mul]
  have hEq :
      ((a * b : ℕ) : ℂ) *
          (∑ ij ∈ Finset.HasAntidiagonal.antidiagonal n,
            p.coeff ij.1 * q.coeff ij.2) =
        ∑ ij ∈ Finset.HasAntidiagonal.antidiagonal n,
          ((a : ℂ) * p.coeff ij.1) * ((b : ℂ) * q.coeff ij.2) := by
    rw [Nat.cast_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro ij hij
    ring
  rw [hEq]
  apply IsIntegral.sum
  intro ij hij
  exact (hp ij.1).mul (hq ij.2)

/-- If `d` clears every coefficient of `q`, then `d^m` clears every
coefficient of `q^m`. -/
theorem integral_scaled_coeff_pow
    (q : Polynomial ℂ) (d : ℕ)
    (hq : ∀ n, IsIntegral ℤ ((d : ℂ) * q.coeff n)) :
    ∀ (m n : ℕ), IsIntegral ℤ (((d ^ m : ℕ) : ℂ) * (q ^ m).coeff n) := by
  intro m
  induction m with
  | zero =>
      intro n
      by_cases hn : n = 0
      · subst n
        simpa using (isIntegral_one : IsIntegral ℤ (1 : ℂ))
      · simpa [Polynomial.coeff_one, hn] using
          (isIntegral_zero : IsIntegral ℤ (0 : ℂ))
  | succ m ih =>
      intro n
      have hmul := integral_scaled_coeff_mul (q ^ m) q (d ^ m) d
        (ih) hq n
      simpa only [pow_succ, Nat.cast_mul] using hmul

/-- If `d` clears the coefficients of `s` and `q`, then `d^(m+1)` clears
the coefficients of `s * q^m`. -/
theorem integral_scaled_coeff_mul_pow
    (s q : Polynomial ℂ) (d : ℕ)
    (hs : ∀ n, IsIntegral ℤ ((d : ℂ) * s.coeff n))
    (hq : ∀ n, IsIntegral ℤ ((d : ℂ) * q.coeff n)) :
    ∀ (m n : ℕ),
      IsIntegral ℤ (((d ^ (m + 1) : ℕ) : ℂ) * (s * q ^ m).coeff n) := by
  intro m n
  have hqpow := integral_scaled_coeff_pow q d hq m
  have hmul := integral_scaled_coeff_mul (q ^ m) s (d ^ m) d hqpow hs n
  simpa only [pow_succ, Nat.cast_mul, Nat.mul_comm, mul_comm] using hmul

#print axioms integral_scaled_coeff_mul_pow

end EitIa
