import EitIa.LaurentDerivativeCompat

open PowerSeries LaurentSeries

namespace EitIa

theorem laurentDerivative_single {K : Type*} [CommRing K] (n : ℤ) (a : K) :
    LaurentSeries.derivative K (HahnSeries.single n a) =
      HahnSeries.single (n - 1) (n • a) := by
  simp [LaurentSeries.derivative, LaurentSeries.hasseDeriv_single, Ring.choose_one_right]

theorem laurentDerivative_single_mul_powerSeries {K : Type*} [CommRing K]
    (m : ℤ) (f : PowerSeries K) :
    LaurentSeries.derivative K
        (HahnSeries.single m (1 : K) * (f : LaurentSeries K)) =
      LaurentSeries.derivative K (HahnSeries.single m (1 : K)) * (f : LaurentSeries K) +
        HahnSeries.single m (1 : K) *
          LaurentSeries.derivative K (f : LaurentSeries K) := by
  ext k
  simp [LaurentSeries.derivative, LaurentSeries.hasseDeriv_coeff,
    laurentDerivative_single, laurentDerivative_ofPowerSeries,
    HahnSeries.coeff_single_mul, PowerSeries.coeff_coe,
    PowerSeries.coeff_derivative, Ring.choose_one_right]
  by_cases h : k < m - 1
  · have h₁ : k + 1 < m := by omega
    have h₂ : k - m + 1 < 0 := by omega
    simp [h, h₁, h₂]
  · have h₁ : ¬ k + 1 < m := by omega
    have h₂ : ¬ k - m + 1 < 0 := by omega
    have hi₁ : k + 1 - m = k - m + 1 := by omega
    have hi₂ : k - (m - 1) = k - m + 1 := by omega
    simp [h, h₁, h₂, hi₁, hi₂]
    push_cast
    ring

theorem laurentDerivative_single_mul_single {K : Type*} [CommRing K]
    (m n : ℤ) :
    LaurentSeries.derivative K (HahnSeries.single m (1 : K) * HahnSeries.single n 1) =
      LaurentSeries.derivative K (HahnSeries.single m (1 : K)) * HahnSeries.single n 1 +
        HahnSeries.single m 1 * LaurentSeries.derivative K (HahnSeries.single n 1) := by
  rw [HahnSeries.single_mul_single, laurentDerivative_single, laurentDerivative_single,
    laurentDerivative_single]
  simp only [HahnSeries.single_mul_single]
  have h₁ : m - 1 + n = m + n - 1 := by omega
  have h₂ : m + (n - 1) = m + n - 1 := by omega
  rw [h₁, h₂]
  simp [HahnSeries.single_add, add_smul]

theorem laurentDerivative_mul_monomialPowerSeries {K : Type*} [CommRing K]
    (m n : ℤ) (f g : PowerSeries K) :
    LaurentSeries.derivative K
        ((HahnSeries.single m (1 : K) * (f : LaurentSeries K)) *
          (HahnSeries.single n (1 : K) * (g : LaurentSeries K))) =
      LaurentSeries.derivative K (HahnSeries.single m (1 : K) * (f : LaurentSeries K)) *
          (HahnSeries.single n (1 : K) * (g : LaurentSeries K)) +
        (HahnSeries.single m (1 : K) * (f : LaurentSeries K)) *
          LaurentSeries.derivative K (HahnSeries.single n (1 : K) * (g : LaurentSeries K)) := by
  let u : LaurentSeries K := HahnSeries.single m 1
  let v : LaurentSeries K := HahnSeries.single n 1
  let p : LaurentSeries K := f
  let q : LaurentSeries K := g
  have hprod : (u * p) * (v * q) = HahnSeries.single (m + n) (1 : K) * ((f * g : PowerSeries K) : LaurentSeries K) := by
    dsimp [u, v, p, q]
    calc
      (HahnSeries.single m (1 : K) * (f : LaurentSeries K)) *
          (HahnSeries.single n (1 : K) * (g : LaurentSeries K)) =
        (HahnSeries.single m (1 : K) * HahnSeries.single n 1) *
          ((f : LaurentSeries K) * (g : LaurentSeries K)) := by ac_rfl
      _ = HahnSeries.single (m + n) (1 : K) * ((f * g : PowerSeries K) : LaurentSeries K) := by
        rw [HahnSeries.single_mul_single, ← PowerSeries.coe_mul]
        simp
  have hmono : LaurentSeries.derivative K (HahnSeries.single (m + n) (1 : K)) =
      LaurentSeries.derivative K (HahnSeries.single m (1 : K)) * HahnSeries.single n 1 +
        HahnSeries.single m 1 * LaurentSeries.derivative K (HahnSeries.single n 1) := by
    simpa [HahnSeries.single_mul_single] using
      (laurentDerivative_single_mul_single (K := K) m n)
  have hUV : HahnSeries.single (m + n) (1 : K) =
      HahnSeries.single m (1 : K) * HahnSeries.single n 1 := by
    symm
    simp [HahnSeries.single_mul_single]
  have hcompat (r : PowerSeries K) :
      LaurentSeries.derivative K (r : LaurentSeries K) =
        (PowerSeries.derivative r : LaurentSeries K) := by
    exact laurentDerivative_ofPowerSeries r
  rw [hprod, laurentDerivative_single_mul_powerSeries]
  rw [laurentDerivative_single_mul_powerSeries, laurentDerivative_single_mul_powerSeries]
  rw [hmono]
  have hps : PowerSeries.derivative (f * g) =
      f * PowerSeries.derivative g + g * PowerSeries.derivative f := by
    simpa using (PowerSeries.derivative.leibniz f g)
  simp only [hcompat, hps]
  simp only [PowerSeries.coe_add, PowerSeries.coe_mul]
  rw [hUV]
  ring

theorem laurentDerivative_mul {K : Type*} [CommRing K] (f g : LaurentSeries K) :
    LaurentSeries.derivative K (f * g) =
      LaurentSeries.derivative K f * g + f * LaurentSeries.derivative K g := by
  rw [← LaurentSeries.single_order_mul_powerSeriesPart f,
    ← LaurentSeries.single_order_mul_powerSeriesPart g]
  exact laurentDerivative_mul_monomialPowerSeries
    f.order g.order f.powerSeriesPart g.powerSeriesPart

#print axioms laurentDerivative_mul

end EitIa
