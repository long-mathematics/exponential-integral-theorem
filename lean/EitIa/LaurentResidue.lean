import EitIa.LaurentOrder

noncomputable section
namespace EitIa

open scoped PowerSeries

/-- If `H` solves the formal local equation `H' + ξ H = -B` and `B` has no
pole worse than simple, then `H` has no pole and the coefficient of `u⁻¹` in
`B` vanishes. This is the local residue argument used after the jump is shown
to be meromorphic. -/
theorem LaurentSeries.local_residue_zero_of_ode {K : Type*} [Field K] [CharZero K]
    (H B : LaurentSeries K) (ξ : K)
    (hB : (-1 : ℤ) ≤ B.order)
    (hode : LaurentSeries.derivative K H + ξ • H = -B) :
    0 ≤ H.order ∧ B.coeff (-1) = 0 := by
  have hHorder : 0 ≤ H.order := by
    by_contra hnot
    have hneg : H.order < 0 := lt_of_not_ge hnot
    have hH : H ≠ 0 := by
      intro hzero
      rw [hzero, HahnSeries.order_zero] at hneg
      omega
    have hderivOrder := LaurentSeries.derivative_order_of_neg H hH hneg
    have hderivCoeff :
        (LaurentSeries.derivative K H).coeff (H.order - 1) ≠ 0 := by
      rw [← hderivOrder]
      exact (HahnSeries.coeff_order_eq_zero).not.mpr (by
        intro hzero
        rw [hzero, HahnSeries.order_zero] at hderivOrder
        omega)
    have hHcoeff : H.coeff (H.order - 1) = 0 :=
      HahnSeries.coeff_eq_zero_of_lt_order (by omega)
    have hBcoeff : B.coeff (H.order - 1) = 0 := by
      apply HahnSeries.coeff_eq_zero_of_lt_order
      exact lt_of_lt_of_le (by omega) hB
    have hodeCoeff := congrArg (fun s : LaurentSeries K => s.coeff (H.order - 1)) hode
    have hzero : (LaurentSeries.derivative K H).coeff (H.order - 1) = 0 := by
      simpa [HahnSeries.coeff_add, HahnSeries.coeff_smul, HahnSeries.coeff_neg,
        hHcoeff, hBcoeff] using hodeCoeff
    exact hderivCoeff hzero
  have hHcoeff : H.coeff (-1) = 0 :=
    HahnSeries.coeff_eq_zero_of_lt_order (lt_of_lt_of_le (by norm_num) hHorder)
  have hderivCoeff : (LaurentSeries.derivative K H).coeff (-1) = 0 := by
    rw [LaurentSeries.derivative_apply, LaurentSeries.hasseDeriv_coeff]
    norm_num
  have hodeCoeff := congrArg (fun s : LaurentSeries K => s.coeff (-1)) hode
  constructor
  · exact hHorder
  · simpa [HahnSeries.coeff_add, HahnSeries.coeff_smul, HahnSeries.coeff_neg,
      hHcoeff, hderivCoeff] using hodeCoeff

#print axioms LaurentSeries.local_residue_zero_of_ode

end EitIa
