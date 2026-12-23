import Mathlib

noncomputable section
namespace EitIa

/-- The operator calculation in the paper: if `L = Q ∘ δ + R`,
`L H = 0`, and `δ H = -B`, then `R H = Q B`.
Here `δ = D + ξ`, `R` is multiplication by the rational remainder `r`,
and the operators need only be linear over the constant field. -/
theorem operator_remainder_identity {V : Type*} [AddCommGroup V] [Module ℂ V]
    (L Q δ R : V →ₗ[ℂ] V) (H B : V)
    (hdiv : ∀ x, L x = Q (δ x) + R x)
    (hL : L H = 0) (hδ : δ H = -B) : R H = Q B := by
  have h : 0 = -Q B + R H := by simpa [hL, hδ] using hdiv H
  have h' : R H - Q B = 0 := by
    simpa [sub_eq_add_neg, add_comm] using h.symm
  exact sub_eq_zero.mp h'

/-- If an element lies in the kernel of δ but is not a solution of L,
then the remainder operator in the right-division identity is nonzero. -/
theorem remainder_operator_ne_zero {V : Type*} [AddCommGroup V] [Module ℂ V]
    (L Q δ R : V →ₗ[ℂ] V) (e : V)
    (hdiv : ∀ x, L x = Q (δ x) + R x)
    (he : δ e = 0) (hL : L e ≠ 0) : R ≠ 0 := by
  intro hR
  apply hL
  rw [hdiv e, he, hR]
  simp

/-- The integer-order comparison in the pole count at infinity. This only
checks the inequalities, not the valuation properties used to obtain them. -/
theorem pole_order_inequalities (m k : ℤ) (hm : 0 < m) (hk : k ≤ 0) :
    k - m - 1 < k - 1 ∧ k - m - 1 < -m := by
  omega

#print axioms pole_order_inequalities
#print axioms operator_remainder_identity
#print axioms remainder_operator_ne_zero
end EitIa
