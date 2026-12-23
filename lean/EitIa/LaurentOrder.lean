import Mathlib.RingTheory.LaurentSeries

noncomputable section
namespace EitIa

open scoped PowerSeries

/-- At a pole, the ordinary derivative of a formal Laurent series has order
exactly one below the series order. The nonzero leading coefficient cannot
vanish after multiplication by the negative integer exponent in characteristic
zero. This is the local derivative fact needed at finite points of the curve. -/
theorem LaurentSeries.derivative_order_of_neg {K : Type*} [Field K] [CharZero K]
    (f : LaurentSeries K) (hf : f ≠ 0) (hord : f.order < 0) :
    (LaurentSeries.derivative K f).order = f.order - 1 := by
  have hcoeff : (LaurentSeries.derivative K f).coeff (f.order - 1) ≠ 0 := by
    rw [LaurentSeries.derivative_apply, LaurentSeries.hasseDeriv_coeff, Nat.cast_one,
      Int.sub_add_cancel, Ring.choose_one_right]
    rw [← Int.cast_smul_eq_zsmul K f.order (f.coeff f.order), smul_eq_mul]
    have hcast : (f.order : K) ≠ 0 := Int.cast_ne_zero.mpr (ne_of_lt hord)
    have hlead : f.coeff f.order ≠ 0 := by
      intro h
      exact hf ((HahnSeries.coeff_order_eq_zero).mp h)
    exact mul_ne_zero hcast hlead
  have hderiv : LaurentSeries.derivative K f ≠ 0 := by
    intro hzero
    have hc := hcoeff
    rw [hzero] at hc
    exact hc (by simp)
  apply le_antisymm
  · exact HahnSeries.order_le_of_coeff_ne_zero hcoeff
  · apply (HahnSeries.le_order_iff_forall hderiv).2
    intro n hn
    rw [LaurentSeries.derivative_apply, LaurentSeries.hasseDeriv_coeff, Nat.cast_one]
    have hn' : n + 1 < f.order := by omega
    rw [HahnSeries.coeff_eq_zero_of_lt_order hn', smul_zero]

#print axioms LaurentSeries.derivative_order_of_neg

end EitIa
