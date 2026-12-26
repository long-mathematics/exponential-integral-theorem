import Mathlib

open scoped Polynomial

noncomputable section
namespace EitIa

/-- Euclidean division step in the moment differential system. The quotient
has degree at most `k+1`; the remainder has degree less than `deg(q)-1`.
The field has characteristic zero so differentiation drops degree by one. -/
theorem moment_polynomial_division {K : Type*} [Field K] [CharZero K]
    (q : K[X]) (k : ℕ) (hq : 2 ≤ q.natDegree) :
    ∃ g r : K[X], q * Polynomial.X ^ k = q.derivative * g + r ∧
      g.natDegree ≤ k + 1 ∧ g.derivative.natDegree ≤ k ∧
      r.degree < (q.natDegree - 1 : ℕ) := by
  have hq0 : q ≠ 0 := by
    intro h
    simp [h] at hq
  have hd0 : q.derivative ≠ 0 := by
    apply Polynomial.derivative_ne_zero.mpr
    omega
  have hf0 : q * Polynomial.X ^ k ≠ 0 := mul_ne_zero hq0 (pow_ne_zero _ Polynomial.X_ne_zero)
  have hd : q.derivative.degree = (q.natDegree - 1 : ℕ) :=
    Polynomial.degree_derivative (by omega)
  have hf : (q * Polynomial.X ^ k).degree = ((q.natDegree + k : ℕ) : WithBot ℕ) := by
    rw [Polynomial.degree_eq_natDegree hf0, Polynomial.natDegree_mul_X_pow _ hq0]
  have hle : q.derivative.degree ≤ (q * Polynomial.X ^ k).degree := by
    rw [hd, hf]
    exact_mod_cast (show q.natDegree - 1 ≤ q.natDegree + k by omega)
  have hg0 : (q * Polynomial.X ^ k) / q.derivative ≠ 0 := by
    intro hz
    have hlt := (Polynomial.div_eq_zero_iff hd0).mp hz
    exact (not_lt_of_ge hle) hlt
  have hsum := Polynomial.degree_add_div hd0 hle
  rw [hd, Polynomial.degree_eq_natDegree hg0, hf] at hsum
  have hsumNat : (q.natDegree - 1) + ((q * Polynomial.X ^ k) / q.derivative).natDegree =
      q.natDegree + k := by exact_mod_cast hsum
  refine ⟨(q * Polynomial.X ^ k) / q.derivative, (q * Polynomial.X ^ k) % q.derivative, ?_, ?_, ?_, ?_⟩
  · exact (EuclideanDomain.div_add_mod (q * Polynomial.X ^ k) q.derivative).symm
  · omega
  · have hb := Polynomial.natDegree_derivative_le ((q * Polynomial.X ^ k) / q.derivative)
    omega
  · simpa only [hd] using Polynomial.degree_mod_lt (q * Polynomial.X ^ k) hd0

#print axioms moment_polynomial_division
end EitIa
