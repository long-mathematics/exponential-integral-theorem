import EitIa.MomentFormalRecurrence

open scoped Polynomial

noncomputable section
namespace EitIa

private theorem polynomialPrimitiveOverField_sub_local
    {K : Type*} [Field K] [CharZero K]
    (p r : Polynomial K) :
    polynomialPrimitiveOverField (p - r) =
      polynomialPrimitiveOverField p - polynomialPrimitiveOverField r := by
  let d := polynomialPrimitiveOverField (p - r) -
    polynomialPrimitiveOverField p + polynomialPrimitiveOverField r
  have hd : d.derivative = 0 := by
    dsimp [d]
    simp [derivative_polynomialPrimitiveOverField]
  have h0 : d.coeff 0 = 0 := by
    dsimp [d]
    simp [polynomialPrimitiveOverField_coeff_zero]
  have heq := Polynomial.eq_C_of_derivative_eq_zero hd
  rw [h0] at heq
  have hd0 : d = 0 := by simpa using heq
  dsimp [d] at hd0
  linear_combination hd0

/-- The field moments satisfy the coefficient recurrence obtained by
integrating the polynomial identity `q * X^k = q' * G + R`. -/
theorem fieldMoment_recurrence_of_polynomial_division
    {K : Type*} [Field K] [CharZero K]
    (q G R : Polynomial K) (A B : K) (k : ℕ)
    (hdiv : q * Polynomial.X ^ k = q.derivative * G + R) :
    ∀ n : ℕ,
      (n : K) * polynomialSegmentMomentOverField q (Polynomial.X ^ k) A B n =
        (n : K) * polynomialSegmentMomentOverField q R A B (n - 1) +
          G.eval B * (q.eval B) ^ n - G.eval A * (q.eval A) ^ n -
            polynomialSegmentMomentOverField q G.derivative A B n := by
  intro n
  cases n with
  | zero =>
      simp only [Nat.cast_zero, zero_mul, pow_zero]
      simp only [polynomialSegmentMomentOverField, pow_zero, mul_one]
      rw [polynomialPrimitiveOverField_derivative_eval_sub]
      ring
  | succ n =>
      have hdiv' : q * Polynomial.X ^ k - R = q.derivative * G := by
        linear_combination hdiv
      have htrans :
          Polynomial.X ^ k * q ^ (n + 1) - R * q ^ n =
            G * q.derivative * q ^ n := by
        calc
          Polynomial.X ^ k * q ^ (n + 1) - R * q ^ n =
              (q * Polynomial.X ^ k) * q ^ n - R * q ^ n := by
            rw [pow_succ]
            ring
          _ = (q * Polynomial.X ^ k - R) * q ^ n := by ring
          _ = q.derivative * G * q ^ n := by rw [hdiv']
          _ = G * q.derivative * q ^ n := by ring
      have hderiv :
          (G * q ^ (n + 1)).derivative =
            G.derivative * q ^ (n + 1) +
              Polynomial.C (n + 1 : K) *
                (Polynomial.X ^ k * q ^ (n + 1) - R * q ^ n) := by
        calc
          (G * q ^ (n + 1)).derivative =
              G.derivative * q ^ (n + 1) + G * (q ^ (n + 1)).derivative :=
                Polynomial.derivative_mul
          _ = G.derivative * q ^ (n + 1) +
              Polynomial.C (n + 1 : K) * (G * q.derivative * q ^ n) := by
                rw [Polynomial.derivative_pow_succ]
                ring
          _ = G.derivative * q ^ (n + 1) +
              Polynomial.C (n + 1 : K) *
                (Polynomial.X ^ k * q ^ (n + 1) - R * q ^ n) := by
                rw [htrans]
      have hprim :
          polynomialPrimitiveOverField ((G * q ^ (n + 1)).derivative) =
            polynomialPrimitiveOverField (G.derivative * q ^ (n + 1)) +
              Polynomial.C (n + 1 : K) *
                (polynomialPrimitiveOverField (Polynomial.X ^ k * q ^ (n + 1)) -
                  polynomialPrimitiveOverField (R * q ^ n)) := by
        rw [hderiv, polynomialPrimitiveOverField_add,
          polynomialPrimitiveOverField_C_mul,
          polynomialPrimitiveOverField_sub_local]
      have hend := polynomialPrimitiveOverField_derivative_eval_sub
        (G * q ^ (n + 1)) A B
      rw [hprim] at hend
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
        Polynomial.eval_C, Polynomial.eval_sub] at hend
      change ((n + 1 : ℕ) : K) *
          ((polynomialPrimitiveOverField (Polynomial.X ^ k * q ^ (n + 1))).eval B -
            (polynomialPrimitiveOverField (Polynomial.X ^ k * q ^ (n + 1))).eval A) = _
      simp only [polynomialSegmentMomentOverField, Nat.succ_sub_one]
      simp only [Nat.cast_succ] at hend ⊢
      linear_combination hend

/-- A polynomial division identity supplies an explicit row of the formal
pole-cleared differential system over the same coefficient field as the
moment series. -/
theorem fieldMomentSeries_cleared_row_of_polynomial_division
    {K : Type*} [Field K] [CharZero K]
    (q G R : Polynomial K) (A B : K) (k : ℕ)
    (hdiv : q * Polynomial.X ^ k = q.derivative * G + R) :
    PowerSeries.X * PowerSeries.derivative
        (fieldSegmentMomentSeries q (Polynomial.X ^ k) A B) =
      PowerSeries.X * fieldSegmentMomentSeries q R A B +
        PowerSeries.C (G.eval B) * endpointPowerSeries (q.eval B) -
        PowerSeries.C (G.eval A) * endpointPowerSeries (q.eval A) -
        fieldSegmentMomentSeries q G.derivative A B := by
  exact fieldMomentSeries_cleared_row_of_recurrence q G R A B k
    (fieldMoment_recurrence_of_polynomial_division q G R A B k hdiv)

#print axioms fieldMoment_recurrence_of_polynomial_division
#print axioms fieldMomentSeries_cleared_row_of_polynomial_division

end EitIa
