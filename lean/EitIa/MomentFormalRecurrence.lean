import EitIa.MomentFormalSystem
import EitIa.MomentRecurrence

open scoped Polynomial Interval

noncomputable section
namespace EitIa

/-- The termwise field primitive differentiates to its input in
characteristic zero. -/
theorem derivative_polynomialPrimitiveOverField
    {K : Type*} [Field K] [CharZero K] (p : Polynomial K) :
    (polynomialPrimitiveOverField p).derivative = p := by
  classical
  unfold polynomialPrimitiveOverField
  rw [Polynomial.sum_def, Polynomial.derivative_sum]
  simp_rw [Polynomial.derivative_monomial_succ]
  have hcoef (n : ℕ) : p.coeff n / (n + 1 : K) * (n + 1 : K) = p.coeff n := by
    exact div_mul_cancel₀ _ (by exact_mod_cast Nat.succ_ne_zero n)
  simp_rw [hcoef]
  exact p.as_sum_support.symm

/-- The chosen field primitive has zero constant coefficient. -/
theorem polynomialPrimitiveOverField_coeff_zero
    {K : Type*} [Field K] (p : Polynomial K) :
    (polynomialPrimitiveOverField p).coeff 0 = 0 := by
  classical
  unfold polynomialPrimitiveOverField
  rw [Polynomial.coeff_sum, Polynomial.sum_def]
  simp

/-- The explicit primitive is additive. -/
theorem polynomialPrimitiveOverField_add
    {K : Type*} [Field K] [CharZero K]
    (p r : Polynomial K) :
    polynomialPrimitiveOverField (p + r) =
      polynomialPrimitiveOverField p + polynomialPrimitiveOverField r := by
  let d := polynomialPrimitiveOverField (p + r) -
    polynomialPrimitiveOverField p - polynomialPrimitiveOverField r
  have hd : d.derivative = 0 := by
    dsimp [d]
    rw [Polynomial.derivative_sub, Polynomial.derivative_sub,
      derivative_polynomialPrimitiveOverField,
      derivative_polynomialPrimitiveOverField,
      derivative_polynomialPrimitiveOverField]
    simp [Polynomial.derivative_add]
  have h0 : d.coeff 0 = 0 := by
    dsimp [d]
    simp [polynomialPrimitiveOverField_coeff_zero]
  have heq := Polynomial.eq_C_of_derivative_eq_zero hd
  rw [h0] at heq
  have hd0 : d = 0 := by simpa using heq
  dsimp [d] at hd0
  linear_combination hd0

/-- The explicit primitive commutes with multiplication by a scalar. -/
theorem polynomialPrimitiveOverField_C_mul
    {K : Type*} [Field K] [CharZero K]
    (c : K) (p : Polynomial K) :
    polynomialPrimitiveOverField (Polynomial.C c * p) =
      Polynomial.C c * polynomialPrimitiveOverField p := by
  let d := polynomialPrimitiveOverField (Polynomial.C c * p) -
    Polynomial.C c * polynomialPrimitiveOverField p
  have hd : d.derivative = 0 := by
    dsimp [d]
    rw [Polynomial.derivative_sub, derivative_polynomialPrimitiveOverField,
      Polynomial.derivative_C_mul, derivative_polynomialPrimitiveOverField]
    simp
  have h0 : d.coeff 0 = 0 := by
    dsimp [d]
    simp [polynomialPrimitiveOverField_coeff_zero]
  have heq := Polynomial.eq_C_of_derivative_eq_zero hd
  rw [h0] at heq
  have hd0 : d = 0 := by simpa using heq
  dsimp [d] at hd0
  linear_combination hd0

/-- Integrating the derivative of a polynomial by the explicit primitive
preserves the endpoint difference. -/
theorem polynomialPrimitiveOverField_derivative_eval_sub
    {K : Type*} [Field K] [CharZero K]
    (p : Polynomial K) (A B : K) :
    (polynomialPrimitiveOverField p.derivative).eval B -
        (polynomialPrimitiveOverField p.derivative).eval A =
      p.eval B - p.eval A := by
  let d := polynomialPrimitiveOverField p.derivative - p
  have hd : d.derivative = 0 := by
    dsimp [d]
    simp [Polynomial.derivative_sub, derivative_polynomialPrimitiveOverField]
  have heq := Polynomial.eq_C_of_derivative_eq_zero hd
  have hB := congrArg (fun f : Polynomial K => f.eval B) heq
  have hA := congrArg (fun f : Polynomial K => f.eval A) heq
  simp only [d, Polynomial.eval_sub, Polynomial.eval_C] at hB hA
  linear_combination hB - hA

#print axioms derivative_polynomialPrimitiveOverField
#print axioms polynomialPrimitiveOverField_add
#print axioms polynomialPrimitiveOverField_C_mul
#print axioms polynomialPrimitiveOverField_derivative_eval_sub

end EitIa
