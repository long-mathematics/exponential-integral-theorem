import EitIa.LaurentResidue

noncomputable section
namespace EitIa

open scoped PowerSeries


/-- A simple-pole term plus a remainder of nonnegative order has order at least
`-1`; cancellation can only raise the order. -/
theorem LaurentSeries.order_simple_pole_add_of_nonnegative_remainder
    {K : Type*} [Field K]
    (b : K) (R : LaurentSeries K) (hR : 0 ≤ R.order) :
    (-1 : ℤ) ≤ (HahnSeries.single (-1) b + R).order := by
  by_cases hzero : HahnSeries.single (-1) b + R = 0
  · rw [hzero, HahnSeries.order_zero]
    omega
  · apply (HahnSeries.le_order_iff_forall hzero).2
    intro n hn
    have hnR : n < R.order := lt_of_lt_of_le (by omega) hR
    rw [HahnSeries.coeff_add]
    rw [HahnSeries.coeff_eq_zero_of_lt_order hnR]
    simp [show n ≠ -1 by omega]

/-- The local residue theorem extracts the coefficient of the distinguished
simple pole in a decomposition `B = b u⁻¹ + R`. This is the final algebraic
step in identifying and killing a simple-pole coefficient. The hypotheses
`hB` and `hode` are the local order and ODE inputs; constructing this local
Laurent expansion from the global rational/analytic transfer equation remains
separate. -/
theorem LaurentSeries.simple_pole_coefficient_eq_zero {K : Type*} [Field K] [CharZero K]
    (H B R : LaurentSeries K) (ξ b : K)
    (hB : (-1 : ℤ) ≤ B.order)
    (hode : LaurentSeries.derivative K H + ξ • H = -B)
    (hdecomp : B = HahnSeries.single (-1) b + R)
    (hR : R.coeff (-1) = 0) :
    b = 0 := by
  have hres := (LaurentSeries.local_residue_zero_of_ode H B ξ hB hode).2
  have hcoeff : (HahnSeries.single (-1) b + R).coeff (-1) = 0 := by
    rw [← hdecomp]
    exact hres
  have hb : b + R.coeff (-1) = 0 := by
    simpa only [HahnSeries.coeff_add, HahnSeries.coeff_single_same] using hcoeff
  simpa [hR] using hb

/-- When the remainder is regular (`R.order ≥ 0`), its `u⁻¹` coefficient
vanishes automatically. Thus an explicit decomposition into one simple-pole
term and a regular remainder suffices to apply the local ODE residue theorem. -/
theorem LaurentSeries.simple_pole_coefficient_eq_zero_of_regular_remainder
    {K : Type*} [Field K] [CharZero K]
    (H B R : LaurentSeries K) (ξ b : K)
    (hode : LaurentSeries.derivative K H + ξ • H = -B)
    (hdecomp : B = HahnSeries.single (-1) b + R)
    (hR : 0 ≤ R.order) :
    b = 0 := by
  have hB : (-1 : ℤ) ≤ B.order := by
    rw [hdecomp]
    exact LaurentSeries.order_simple_pole_add_of_nonnegative_remainder b R hR
  have hRcoeff : R.coeff (-1) = 0 :=
    HahnSeries.coeff_eq_zero_of_lt_order (by omega)
  exact LaurentSeries.simple_pole_coefficient_eq_zero H B R ξ b hB hode hdecomp hRcoeff

#print axioms LaurentSeries.simple_pole_coefficient_eq_zero
#print axioms LaurentSeries.simple_pole_coefficient_eq_zero_of_regular_remainder

end EitIa
