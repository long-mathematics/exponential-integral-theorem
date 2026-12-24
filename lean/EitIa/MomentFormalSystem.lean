import EitIa.MomentPowerSeries
import Mathlib.RingTheory.PowerSeries.Derivative

open scoped Polynomial BigOperators

noncomputable section
namespace EitIa

/-- The endpoint exponential series over a coefficient field. -/
def endpointPowerSeries {K : Type*} [Field K]
    (β : K) : PowerSeries K :=
  PowerSeries.mk (fun n => β ^ n / (Nat.factorial n : K))

@[simp]
theorem coeff_endpointPowerSeries {K : Type*} [Field K]
    (β : K) (n : ℕ) :
    PowerSeries.coeff n (endpointPowerSeries β) =
      β ^ n / (Nat.factorial n : K) := by
  simp [endpointPowerSeries]

/-- The formal Taylor series of a polynomial weighted segment moment. -/
def fieldSegmentMomentSeries {K : Type*} [Field K]
    (q s : Polynomial K) (A B : K) : PowerSeries K :=
  PowerSeries.mk (fun n =>
    polynomialSegmentMomentOverField q s A B n / (Nat.factorial n : K))

@[simp]
theorem coeff_fieldSegmentMomentSeries {K : Type*} [Field K]
    (q s : Polynomial K) (A B : K) (n : ℕ) :
    PowerSeries.coeff n (fieldSegmentMomentSeries q s A B) =
      polynomialSegmentMomentOverField q s A B n / (Nat.factorial n : K) := by
  simp [fieldSegmentMomentSeries]

/-- A generic coefficient recurrence yields the pole-cleared formal ODE.
The hypotheses are exactly what coefficient extraction gives from
`X * u' = X * v + w`; this lemma does not assume that the series come from
moments. -/
theorem powerSeries_cleared_ode_of_coeff_recurrence
    {K : Type*} [Field K]
    (u v w : PowerSeries K)
    (hzero : PowerSeries.coeff 0 w = 0)
    (hstep : ∀ n : ℕ,
      ((n + 1 : ℕ) : K) * PowerSeries.coeff (n + 1) u =
        PowerSeries.coeff n v + PowerSeries.coeff (n + 1) w) :
    PowerSeries.X * PowerSeries.derivative u =
      PowerSeries.X * v + w := by
  apply PowerSeries.ext
  intro n
  cases n with
  | zero =>
      simp only [PowerSeries.coeff_zero_X_mul, map_add]
      simp only [zero_add]
      exact hzero.symm
  | succ n =>
      simp only [map_add, PowerSeries.coeff_succ_X_mul,
        PowerSeries.coeff_derivative]
      simpa [mul_comm] using hstep n

/-- A field-valued moment recurrence implies the corresponding formal
first-order system row. `G'` and `R` can be arbitrary polynomials here; in
the application, they are the quotient and remainder coefficients from the
finite moment reduction. -/
theorem fieldMomentSeries_cleared_row_of_recurrence
    {K : Type*} [Field K] [CharZero K]
    (q G R : Polynomial K) (A B : K) (k : ℕ)
    (hrec : ∀ n : ℕ,
      (n : K) * polynomialSegmentMomentOverField q (Polynomial.X ^ k) A B n =
        (n : K) * polynomialSegmentMomentOverField q R A B (n - 1) +
          G.eval B * (q.eval B) ^ n - G.eval A * (q.eval A) ^ n -
            polynomialSegmentMomentOverField q G.derivative A B n) :
    PowerSeries.X * PowerSeries.derivative
        (fieldSegmentMomentSeries q (Polynomial.X ^ k) A B) =
      PowerSeries.X * fieldSegmentMomentSeries q R A B +
        PowerSeries.C (G.eval B) * endpointPowerSeries (q.eval B) -
        PowerSeries.C (G.eval A) * endpointPowerSeries (q.eval A) -
        fieldSegmentMomentSeries q G.derivative A B := by
  let u := fieldSegmentMomentSeries q (Polynomial.X ^ k) A B
  let v := fieldSegmentMomentSeries q R A B
  let w := PowerSeries.C (G.eval B) * endpointPowerSeries (q.eval B) -
    PowerSeries.C (G.eval A) * endpointPowerSeries (q.eval A) -
    fieldSegmentMomentSeries q G.derivative A B
  have hzero : PowerSeries.coeff 0 w = 0 := by
    have h := hrec 0
    simp only [Nat.cast_zero, zero_mul, pow_zero] at h
    simpa [w, fieldSegmentMomentSeries, endpointPowerSeries] using h.symm
  have hstep : ∀ n : ℕ,
      ((n + 1 : ℕ) : K) * PowerSeries.coeff (n + 1) u =
        PowerSeries.coeff n v + PowerSeries.coeff (n + 1) w := by
    intro n
    have h := hrec (n + 1)
    have hfact : (Nat.factorial (n + 1) : K) ≠ 0 := by
      exact Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero (n + 1))
    have hfactn : (Nat.factorial n : K) ≠ 0 := by
      exact Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero n)
    have hsub : n + 1 - 1 = n := by omega
    rw [hsub] at h
    simp only [u, v, w, map_sub, map_add, coeff_fieldSegmentMomentSeries,
      coeff_endpointPowerSeries, PowerSeries.coeff_C_mul,
      PowerSeries.coeff_succ_X_mul]
    rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    field_simp [hfact, hfactn]
    simp only [Nat.cast_succ] at h ⊢
    linear_combination h
  have hformal := powerSeries_cleared_ode_of_coeff_recurrence u v w hzero hstep
  change PowerSeries.X * PowerSeries.derivative u =
    PowerSeries.X * v + PowerSeries.C (G.eval B) * endpointPowerSeries (q.eval B) -
      PowerSeries.C (G.eval A) * endpointPowerSeries (q.eval A) -
      fieldSegmentMomentSeries q G.derivative A B
  calc
    PowerSeries.X * PowerSeries.derivative u = PowerSeries.X * v + w := hformal
    _ = _ := by simp [w]; ring

#print axioms powerSeries_cleared_ode_of_coeff_recurrence
#print axioms fieldMomentSeries_cleared_row_of_recurrence

end EitIa
