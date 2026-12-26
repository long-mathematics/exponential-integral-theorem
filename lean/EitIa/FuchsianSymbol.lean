import Mathlib

namespace EitIa

open scoped Polynomial

theorem fuchsian_symbol_ne_zero (n : ℕ) (p : ℕ → ℂ[X]) (a : ℂ)
    (ha : a ≠ 0) (htop : p n ≠ 0)
    (hdeg : ∀ i < n, (p i).degree < (p n).degree) :
    (∑ i ∈ Finset.range (n+1), p i * Polynomial.C (a ^ i)) ≠ 0 := by
  have hlow : (∑ i ∈ Finset.range n, p i * Polynomial.C (a ^ i)).degree <
      (p n * Polynomial.C (a ^ n)).degree := by
    rw [Polynomial.degree_mul_C (pow_ne_zero _ ha)]
    apply lt_of_le_of_lt (Polynomial.degree_sum_le _ _)
    apply (Finset.sup_lt_iff (bot_lt_iff_ne_bot.mpr
      (Polynomial.degree_ne_bot.mpr htop))).mpr
    intro i hi
    rw [Polynomial.degree_mul_C (pow_ne_zero _ ha)]
    exact hdeg i (Finset.mem_range.mp hi)
  intro hz
  rw [Finset.sum_range_succ] at hz
  have hd := Polynomial.degree_add_eq_right_of_degree_lt hlow
  rw [hz, Polynomial.degree_zero] at hd
  have hn : (p n * Polynomial.C (a ^ n)) ≠ 0 :=
    mul_ne_zero htop (Polynomial.C_ne_zero.mpr (pow_ne_zero _ ha))
  exact (Polynomial.degree_ne_bot.mpr hn) hd.symm

end EitIa
