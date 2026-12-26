import EitIa.BorelExponential
import EitIa.LaurentDerivativeLeibniz

noncomputable section
namespace EitIa

abbrev Germ := LaurentSeries ℂ
local instance : Module ℂ Germ := Algebra.toModule

def germD : Derivation ℂ Germ Germ :=
  Derivation.mk'
    { toFun := fun x => LaurentSeries.derivative ℂ (V := ℂ) x
      map_add' := fun x y => map_add (LaurentSeries.derivative ℂ (V := ℂ)) x y
      map_smul' := by
        intro c x
        change LaurentSeries.derivative ℂ ((algebraMap ℂ Germ) c * x) =
          (algebraMap ℂ Germ) c * LaurentSeries.derivative ℂ x
        rw [LaurentSeries.algebraMap_apply, laurentDerivative_mul]
        have hc : LaurentSeries.derivative ℂ (HahnSeries.C c : Germ) = 0 := by
          rw [HahnSeries.C_apply, laurentDerivative_single]
          simp
        rw [hc]
        simp }
    (by
      intro x y
      change LaurentSeries.derivative ℂ (V := ℂ) (x * y) =
        x * LaurentSeries.derivative ℂ (V := ℂ) y + y * LaurentSeries.derivative ℂ (V := ℂ) x
      rw [laurentDerivative_mul]
      ring)

def wInf : Germ := HahnSeries.single 1 1
def tInf : Germ := HahnSeries.single (-1) 1
def DInf : Derivation ℂ Germ Germ := (-(wInf^2)) • germD

def borelInf (v : ℕ → ℂ) : Germ := (formalBorel v : LaurentSeries ℂ)

theorem DInf_tInf : DInf tInf = 1 := by
  simp [DInf, germD, tInf, wInf, pow_two, HahnSeries.single_mul_single]
  change (-(HahnSeries.single (2 : ℤ) (1 : ℂ)) *
    -(HahnSeries.single (-2 : ℤ) (1 : ℂ)) : Germ) = 1
  rw [← HahnSeries.single_neg, ← HahnSeries.single_neg, HahnSeries.single_mul_single]
  norm_num [HahnSeries.single_zero_one]

theorem germD_at (β : ℂ) :
    germD (algebraMap ℂ Germ β + HahnSeries.single 1 1) = 1 := by
  rw [map_add, Derivation.map_algebraMap]
  simp [germD, HahnSeries.single_zero_one]

theorem borelInf_ode (v : ℕ → ℂ) (ξ : ℂ) :
    DInf (borelInf v) + algebraMap ℂ Germ ξ * borelInf v =
      -borelInf (fun n => expMulCoeff v n - ξ * v n) := by
  have h := congrArg (fun x : PowerSeries ℂ => (x : LaurentSeries ℂ))
    (formalBorel_shift_sub_scale v ξ)
  simp only [PowerSeries.coe_sub, PowerSeries.coe_mul, PowerSeries.coe_pow,
    PowerSeries.coe_X, PowerSeries.coe_C] at h
  change -(wInf ^ 2) * LaurentSeries.derivative ℂ (formalBorel v : LaurentSeries ℂ) +
    algebraMap ℂ Germ ξ * (formalBorel v : LaurentSeries ℂ) =
      -(formalBorel (fun n => expMulCoeff v n - ξ * v n) : LaurentSeries ℂ)
  have hd : LaurentSeries.derivative ℂ (formalBorel v : LaurentSeries ℂ) =
      (PowerSeries.derivative (formalBorel v) : LaurentSeries ℂ) :=
    laurentDerivative_ofPowerSeries (formalBorel v)
  rw [hd, LaurentSeries.algebraMap_apply]
  dsimp [wInf]
  rw [← PowerSeries.coe_X, ← PowerSeries.coe_pow]
  rw [h]
  simp only [PowerSeries.coe_pow, PowerSeries.coe_X]
  ring

private theorem borelInf_exponential (β : ℂ) :
    borelInf (fun n => β ^ n) = 1 / (tInf - algebraMap ℂ Germ β) := by
  have hw : tInf * wInf = 1 := by
    simp [tInf, wInf, HahnSeries.single_mul_single, HahnSeries.single_zero_one]
  have h : (1 - algebraMap ℂ Germ β * wInf) * borelInf (fun n => β ^ n) = wInf := by
    have he := congrArg (fun x : PowerSeries ℂ => (x : LaurentSeries ℂ))
      (formalBorel_exponential β)
    simp only [PowerSeries.coe_mul, PowerSeries.coe_sub, PowerSeries.coe_one,
      PowerSeries.coe_C, PowerSeries.coe_X] at he
    simpa only [borelInf, wInf, LaurentSeries.algebraMap_apply] using he
  have hp : (tInf - algebraMap ℂ Germ β) * borelInf (fun n => β ^ n) = 1 := by
    calc
      _ = tInf * ((1 - algebraMap ℂ Germ β * wInf) * borelInf (fun n => β ^ n)) := by
        calc
          _ = tInf * borelInf (fun n => β ^ n) -
            (algebraMap ℂ Germ β) * borelInf (fun n => β ^ n) := by ring
          _ = _ := by
            calc
              _ = tInf * borelInf (fun n => β ^ n) -
                (algebraMap ℂ Germ β) * (tInf * wInf) * borelInf (fun n => β ^ n) := by
                  rw [hw, mul_one]
              _ = _ := by ring
      _ = 1 := by rw [h, hw]
  have hn : tInf - algebraMap ℂ Germ β ≠ 0 := left_ne_zero_of_mul_eq_one hp
  apply (eq_div_iff hn).2
  simpa only [mul_comm] using hp

theorem borelInf_poly (E : Finset ℂ) (b : ℂ → ℂ) :
    borelInf (fun n => ∑ β ∈ E, b β * β^n) =
      ∑ β ∈ E, algebraMap ℂ Germ (b β) / (tInf - algebraMap ℂ Germ β) := by
  classical
  change (HahnSeries.ofPowerSeries ℤ ℂ)
      (formalBorel (fun n => ∑ β ∈ E, b β * β ^ n)) = _
  rw [formalBorel_finite_exponential_sum, map_sum]
  apply Finset.sum_congr rfl
  intro β hβ
  rw [map_mul, PowerSeries.coe_C]
  change (HahnSeries.C (b β) : Germ) * borelInf (fun n => β ^ n) = _
  rw [borelInf_exponential]
  simp only [LaurentSeries.algebraMap_apply, div_eq_mul_inv, one_mul]

end EitIa
