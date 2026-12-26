import Mathlib

open scoped Polynomial BigOperators

noncomputable section
namespace EitIa

/-- Algebraic inverse-branch differentiation. If `q(x)=t` and `D(t)=1`,
then `q'(x) D(x)=1`; in particular, the denominator is nonzero. -/
theorem inverse_branch_derivative {F K : Type*} [Field F] [Field K] [Algebra F K]
    (D : Derivation F K K) (q : F[X]) (x t : K)
    (hqt : Polynomial.aeval x q = t) (ht : D t = 1) :
    Polynomial.aeval x q.derivative * D x = 1 ∧
      Polynomial.aeval x q.derivative ≠ 0 := by
  have h : D (Polynomial.aeval x q) = 1 := by rw [hqt, ht]
  have hp : Polynomial.aeval x q.derivative * D x = 1 := by
    simpa only [Derivation.map_aeval, smul_eq_mul] using h
  exact ⟨hp, left_ne_zero_of_mul (by rw [hp]; exact one_ne_zero)⟩

/-- Differentiating a polynomial primitive along an inverse branch produces
the corresponding density factor. -/
theorem derivative_of_branch_primitive {F K : Type*}
    [Field F] [Field K] [Algebra F K]
    (D : Derivation F K K) (S s : F[X]) (x : K)
    (hS : S.derivative = s) :
    D (Polynomial.aeval x S) = Polynomial.aeval x s * D x := by
  simp only [Derivation.map_aeval, smul_eq_mul, hS]

/-- A finite sum of branch primitives differentiates to the corresponding
weighted sum of densities. Coefficients lie in the constant field `F`. -/
theorem derivative_of_branch_sum {F K ι : Type*}
    [Field F] [Field K] [Algebra F K]
    (D : Derivation F K K) (J : Finset ι)
    (S s : ι → F[X]) (x : ι → K) (c : ι → F)
    (hS : ∀ i ∈ J, (S i).derivative = s i) :
    D (∑ i ∈ J, algebraMap F K (c i) * Polynomial.aeval (x i) (S i)) =
      ∑ i ∈ J, algebraMap F K (c i) *
        (Polynomial.aeval (x i) (s i) * D (x i)) := by
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [Derivation.leibniz, Derivation.map_algebraMap, mul_zero, add_zero,
    Derivation.map_aeval, smul_eq_mul, hS i hi]

#print axioms derivative_of_branch_sum
#print axioms inverse_branch_derivative
#print axioms derivative_of_branch_primitive
end EitIa
