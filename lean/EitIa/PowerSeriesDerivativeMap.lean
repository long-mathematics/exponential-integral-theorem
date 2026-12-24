import Mathlib.RingTheory.PowerSeries.Derivative

noncomputable section
namespace EitIa

/-- Formal differentiation commutes with coefficientwise mapping along a
ring homomorphism. -/
theorem powerSeries_map_derivative
    {K L : Type*} [CommSemiring K] [CommSemiring L]
    (σ : K →+* L) (f : PowerSeries K) :
    PowerSeries.map σ (PowerSeries.derivative f) =
      PowerSeries.derivative (PowerSeries.map σ f) := by
  ext n
  simp [PowerSeries.coeff_map, PowerSeries.coeff_derivative]

/-- The coefficientwise map also commutes with every iterated formal
derivative. -/
theorem powerSeries_map_iterated_derivative
    {K L : Type*} [CommSemiring K] [CommSemiring L]
    (σ : K →+* L) (f : PowerSeries K) (n : ℕ) :
    PowerSeries.map σ ((PowerSeries.derivative.toFun)^[n] f) =
      (PowerSeries.derivative.toFun)^[n] (PowerSeries.map σ f) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [Function.iterate_succ_apply']
      change PowerSeries.map σ (PowerSeries.derivative ((PowerSeries.derivative.toFun)^[n] f)) =
        PowerSeries.derivative ((PowerSeries.derivative.toFun)^[n] (PowerSeries.map σ f))
      rw [powerSeries_map_derivative, ih]

#print axioms powerSeries_map_derivative
#print axioms powerSeries_map_iterated_derivative
end EitIa
