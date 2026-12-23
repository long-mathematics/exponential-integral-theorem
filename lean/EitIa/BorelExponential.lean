import EitIa.Borel

noncomputable section
namespace EitIa

/-- The formal Borel transform of `exp(βz)` is `w/(1-βw)`. The identity
is stated without division, so it is valid in the formal power-series ring. -/
theorem formalBorel_exponential (β : ℂ) :
    (1 - PowerSeries.C β * PowerSeries.X) * formalBorel (fun n => β ^ n) =
      PowerSeries.X := by
  rw [sub_mul, one_mul, mul_assoc]
  ext n
  cases n with
  | zero =>
      simp [formalBorel]
  | succ n =>
    cases n with
    | zero =>
        simp [formalBorel]
    | succ n =>
        rw [show n + 1 + 1 = n + 2 by omega]
        rw [map_sub, PowerSeries.coeff_C_mul]
        rw [show (PowerSeries.X : PowerSeries ℂ) = PowerSeries.X ^ 1 by simp]
        rw [PowerSeries.coeff_X_pow_mul']
        simp [formalBorel, PowerSeries.coeff_X]
        ring

/-- The formal Borel transform distributes over a finite exponential sum,
with the algebraic coefficients retained as coefficients in the series. -/
theorem formalBorel_finite_exponential_sum
    (E : Finset ℂ) (b : ℂ → ℂ) :
    formalBorel (fun n => ∑ β ∈ E, b β * β ^ n) =
      ∑ β ∈ E, PowerSeries.C (b β) * formalBorel (fun n => β ^ n) := by
  ext n
  cases n with
  | zero => simp [formalBorel]
  | succ n => simp [formalBorel, PowerSeries.coeff_C_mul]

#print axioms formalBorel_finite_exponential_sum
#print axioms formalBorel_exponential
end EitIa
