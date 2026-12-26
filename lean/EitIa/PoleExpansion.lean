import EitIa.ResidueCoefficient
import Mathlib.Basic.Complex.Basic

noncomputable section
namespace EitIa

private theorem regular_add (x y : LaurentSeries ℂ)
    (hx : 0 ≤ x.order) (hy : 0 ≤ y.order) : 0 ≤ (x + y).order := by
  by_cases h : x + y = 0
  · simp [h]
  · exact le_trans (le_min hx hy) (HahnSeries.min_order_le_order_add h)

private theorem regular_const_div (c d : ℂ) (z : LaurentSeries ℂ)
    (hd : d ≠ 0) (hz : z = HahnSeries.C d + HahnSeries.single (1 : ℤ) 1) :
    0 ≤ ((algebraMap ℂ (LaurentSeries ℂ)) c / z).order := by
  have hz0 : z.coeff 0 = d := by
    simp [hz, HahnSeries.C_apply, HahnSeries.coeff_add]
  have hzn : z ≠ 0 := by
    intro h
    rw [h] at hz0
    simpa using hd hz0.symm
  have hzo : z.order = 0 := by
    apply le_antisymm (HahnSeries.order_le_of_coeff_ne_zero (hz0 ▸ hd))
    apply (HahnSeries.le_order_iff_forall hzn).2
    intro j hj
    simp [hz, HahnSeries.C_apply, HahnSeries.coeff_add,
      show j ≠ 0 by omega, show j ≠ 1 by omega]
  by_cases hc : c = 0
  · simp [hc]
  · have hcn : (algebraMap ℂ (LaurentSeries ℂ)) c ≠ 0 := by
      exact (map_ne_zero (algebraMap ℂ (LaurentSeries ℂ))).mpr hc
    have hco : ((algebraMap ℂ (LaurentSeries ℂ)) c).order = 0 := by
      rw [LaurentSeries.algebraMap_apply, HahnSeries.order_C]
    have hqn : (algebraMap ℂ (LaurentSeries ℂ)) c / z ≠ 0 := div_ne_zero hcn hzn
    have ho := HahnSeries.order_mul hqn hzn
    rw [div_mul_cancel₀ _ hzn, hco, hzo] at ho
    omega

private theorem regular_sum (s : Finset ℂ) (f : ℂ → LaurentSeries ℂ)
    (hf : ∀ i ∈ s, 0 ≤ (f i).order) : 0 ≤ (∑ i ∈ s, f i).order := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    rw [Finset.sum_insert ha]
    apply regular_add
    · exact hf a (Finset.mem_insert_self ..)
    · apply ih
      intro i hi
      exact hf i (Finset.mem_insert_of_mem hi)

theorem pole_expansion (E : Finset ℂ) (b : ℂ → ℂ) (β : ℂ) (hβ : β ∈ E) :
    ∃ R : LaurentSeries ℂ,
      (∑ γ ∈ E, algebraMap ℂ (LaurentSeries ℂ) (b γ) /
        (algebraMap ℂ (LaurentSeries ℂ) β + HahnSeries.single (1 : ℤ) (1 : ℂ) -
          algebraMap ℂ (LaurentSeries ℂ) γ)) = HahnSeries.single (-1) (b β) + R ∧
        0 ≤ R.order := by
  classical
  let f : ℂ → LaurentSeries ℂ := fun γ =>
    algebraMap ℂ (LaurentSeries ℂ) (b γ) /
      (algebraMap ℂ (LaurentSeries ℂ) β + HahnSeries.single (1 : ℤ) (1 : ℂ) -
        algebraMap ℂ (LaurentSeries ℂ) γ)
  refine ⟨∑ γ ∈ E.erase β, f γ, ?_, ?_⟩
  · change (∑ γ ∈ E, f γ) = _
    rw [← Finset.add_sum_erase E f hβ]
    congr 1
    dsimp [f]
    rw [add_sub_cancel_left]
    simp [LaurentSeries.algebraMap_apply, HahnSeries.C_apply,
      HahnSeries.single_div_single]
  · apply regular_sum
    intro γ hγ
    have hne : γ ≠ β := (Finset.mem_erase.mp hγ).1
    dsimp [f]
    apply regular_const_div (b γ) (β - γ) _ (sub_ne_zero.mpr (Ne.symm hne))
    rw [map_sub]
    simp only [LaurentSeries.algebraMap_apply]
    abel
