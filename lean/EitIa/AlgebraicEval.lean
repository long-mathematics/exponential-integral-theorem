import Mathlib

open scoped Polynomial

noncomputable section
namespace EitIa

/-- Evaluating an algebraic-coefficient complex polynomial at an algebraic
complex point preserves algebraicity. -/
theorem isAlgebraic_eval_of_coeff
    (p : Polynomial ℂ) (x : ℂ)
    (hp : ∀ n, IsAlgebraic ℚ (p.coeff n))
    (hx : IsAlgebraic ℚ x) :
    IsAlgebraic ℚ (p.eval x) := by
  rw [Polynomial.eval_eq_sum, Polynomial.sum_def]
  induction p.support using Finset.induction_on with
  | empty => exact isAlgebraic_zero
  | @insert n s hn ih =>
      rw [Finset.sum_insert hn]
      exact (hp n).mul (hx.pow n) |>.add ih

/-- Both endpoint phase values and endpoint polynomial-amplitude values used
by the finite moment differential system are algebraic whenever their
coefficients and endpoints are algebraic. -/
theorem moment_endpoint_values_algebraic
    (q g : Polynomial ℂ) (A B : ℂ)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hgalg : ∀ n, IsAlgebraic ℚ (g.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    IsAlgebraic ℚ (q.eval A) ∧ IsAlgebraic ℚ (q.eval B) ∧
      IsAlgebraic ℚ (g.eval A) ∧ IsAlgebraic ℚ (g.eval B) := by
  exact ⟨isAlgebraic_eval_of_coeff q A hqalg hA,
    isAlgebraic_eval_of_coeff q B hqalg hB,
    isAlgebraic_eval_of_coeff g A hgalg hA,
    isAlgebraic_eval_of_coeff g B hgalg hB⟩

#print axioms isAlgebraic_eval_of_coeff
#print axioms moment_endpoint_values_algebraic
end EitIa
