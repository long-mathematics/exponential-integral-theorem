import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.Derivative

open PowerSeries LaurentSeries

namespace EitIa

/-- Laurent-series differentiation agrees with formal power-series
differentiation on the canonical embedded subring. -/
theorem laurentDerivative_ofPowerSeries {K : Type*} [CommRing K]
    (f : PowerSeries K) :
    LaurentSeries.derivative K (algebraMap (PowerSeries K) (LaurentSeries K) f) =
      algebraMap (PowerSeries K) (LaurentSeries K) (PowerSeries.derivative f) := by
  ext n
  cases n with
  | ofNat n =>
      simp only [LaurentSeries.derivative, LaurentSeries.hasseDeriv_coeff]
      simp only [Int.ofNat_eq_natCast]
      have hi : (n : ℤ) + (1 : ℕ) = ((n + 1 : ℕ) : ℤ) := by
        simpa using (Int.natCast_add n 1).symm
      rw [hi]
      change (Ring.choose ((n + 1 : ℕ) : ℤ) 1 : ℤ) •
          (((f : PowerSeries K) : LaurentSeries K).coeff ((n + 1 : ℕ) : ℤ)) =
        (((PowerSeries.derivative f : PowerSeries K) : LaurentSeries K).coeff (n : ℤ))
      rw [PowerSeries.coeff_coe, PowerSeries.coeff_coe]
      simp only [if_neg (by omega : ¬ ((n + 1 : ℕ) : ℤ) < 0),
        if_neg (by omega : ¬ (n : ℤ) < 0),
        Int.natAbs_natCast]
      rw [PowerSeries.coeff_derivative]
      rw [Ring.choose_one_right]
      simp only [Int.cast_natCast, Nat.cast_add]
      norm_cast
      push_cast
      ring
  | negSucc n =>
      cases n with
      | zero =>
          simp [LaurentSeries.derivative, LaurentSeries.hasseDeriv_coeff,
            PowerSeries.coeff_coe]
      | succ n =>
          simp [LaurentSeries.derivative, LaurentSeries.hasseDeriv_coeff,
            PowerSeries.coeff_coe] <;> omega

#print axioms laurentDerivative_ofPowerSeries

end EitIa
