import Mathlib

noncomputable section
namespace EitIa

/-- The coefficient of `z * V` when `V` is written in exponential form
`V = ∑ vₙ zⁿ/n!`. -/
def expMulCoeff (v : ℕ → ℂ) (n : ℕ) : ℂ :=
  if n = 0 then 0 else (n : ℂ) * v (n - 1)

/-- Formal Borel transform in the reciprocal variable `w = 1/t`.
The coefficient at `w^(n+1)` is `vₙ`, corresponding to `vₙ t^(-n-1)`.
-/
def formalBorel (v : ℕ → ℂ) : PowerSeries ℂ :=
  PowerSeries.mk (fun n => if n = 0 then 0 else v (n - 1))

@[simp]
theorem coeff_formalBorel (v : ℕ → ℂ) (n : ℕ) :
    PowerSeries.coeff n (formalBorel v) = if n = 0 then 0 else v (n - 1) := by
  simp [formalBorel]

/-- Multiplication by `z` before the Borel transform becomes `-d/dt`.
In the reciprocal coordinate `w=1/t`, this is `w² d/dw`. -/
theorem formalBorel_expMulCoeff (v : ℕ → ℂ) :
    formalBorel (expMulCoeff v) =
      (PowerSeries.X : PowerSeries ℂ) ^ 2 * PowerSeries.derivative (formalBorel v) := by
  ext n
  cases n with
  | zero => simp [formalBorel, expMulCoeff, PowerSeries.coeff_X_pow_mul']
  | succ n =>
    cases n with
    | zero => simp [formalBorel, expMulCoeff, PowerSeries.coeff_X_pow_mul']
    | succ n =>
      rw [show n + 1 + 1 = n + 2 by omega]
      rw [PowerSeries.coeff_X_pow_mul (PowerSeries.derivative (formalBorel v)) 2 n]
      rw [PowerSeries.coeff_derivative]
      simp [formalBorel, expMulCoeff]
      ring

/-- The coefficient recurrence for `U=(z-ξ)V`, after Borel transformation:
`B(U) = -(D+ξ)B(V)`. In reciprocal coordinates, `-D` is `w² d/dw`. -/
theorem formalBorel_shift_sub_scale (v : ℕ → ℂ) (ξ : ℂ) :
    formalBorel (fun n => expMulCoeff v n - ξ * v n) =
      (PowerSeries.X : PowerSeries ℂ) ^ 2 * PowerSeries.derivative (formalBorel v) -
        PowerSeries.C ξ * formalBorel v := by
  ext n
  cases n with
  | zero => simp [formalBorel, expMulCoeff]
  | succ n =>
    cases n with
    | zero => simp [formalBorel, expMulCoeff, PowerSeries.coeff_X_pow_mul']
    | succ n =>
      rw [show n + 1 + 1 = n + 2 by omega]
      rw [map_sub]
      rw [PowerSeries.coeff_X_pow_mul (PowerSeries.derivative (formalBorel v)) 2 n]
      rw [PowerSeries.coeff_derivative, PowerSeries.coeff_C_mul]
      simp [formalBorel, expMulCoeff]
      ring

#print axioms formalBorel_expMulCoeff
#print axioms formalBorel_shift_sub_scale
end EitIa
