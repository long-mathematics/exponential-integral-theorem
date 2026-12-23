import EitIa.Family
import EitIa.MomentIBP
import EitIa.PolynomialReduction

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- The weighted segment integral is additive in its polynomial amplitude. -/
theorem weightedExpSegment_add (q s r : Polynomial ℂ) (A B z : ℂ) :
    weightedExpSegment q (s + r) A B z =
      weightedExpSegment q s A B z + weightedExpSegment q r A B z := by
  unfold weightedExpSegment
  have hs : Continuous (fun t : ℝ =>
      (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
        Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))) := by fun_prop
  have hr : Continuous (fun t : ℝ =>
      (B - A) * r.eval (A + (t : ℂ) * (B - A)) *
        Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))) := by fun_prop
  rw [← intervalIntegral.integral_add (hs.intervalIntegrable 0 1) (hr.intervalIntegrable 0 1)]
  apply intervalIntegral.integral_congr
  intro t ht
  simp only [Polynomial.eval_add]
  ring

/-- The weighted segment integral is complex-linear in its amplitude. -/
theorem weightedExpSegment_C_mul (q s : Polynomial ℂ) (c A B z : ℂ) :
    weightedExpSegment q (Polynomial.C c * s) A B z =
      c * weightedExpSegment q s A B z := by
  unfold weightedExpSegment
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_congr
  intro t ht
  simp only [Polynomial.eval_C_mul]
  ring

/-- The FTC expression is the weighted integral of `g' + z q' g`. -/
theorem momentIBPIntegral_eq_weighted (q g : Polynomial ℂ) (A B z : ℂ) :
    momentIBPIntegral q g A B z =
      weightedExpSegment q (g.derivative + Polynomial.C z * (q.derivative * g)) A B z := by
  unfold momentIBPIntegral momentIBPIntegrand weightedExpSegment segmentPoint
  apply intervalIntegral.integral_congr
  intro t ht
  simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C]
  ring

/-- The twisted integration-by-parts relation, with no division by `z`. -/
theorem weighted_twisted_integration_by_parts (q g : Polynomial ℂ) (A B z : ℂ) :
    weightedExpSegment q g.derivative A B z +
        z * weightedExpSegment q (q.derivative * g) A B z =
      g.eval B * Complex.exp (z * q.eval B) -
        g.eval A * Complex.exp (z * q.eval A) := by
  have h := momentIBPIntegral_eq_boundary q g A B z
  rw [momentIBPIntegral_eq_weighted, weightedExpSegment_add,
    weightedExpSegment_C_mul] at h
  exact h

/-- Polynomial division and integration by parts give the moment reduction
identity, valid also at `z = 0` without dividing by the parameter. -/
theorem segment_moment_reduction (q : Polynomial ℂ) (k : ℕ)
    (hq : 2 ≤ q.natDegree) :
    ∃ g r : Polynomial ℂ,
      q * Polynomial.X ^ k = q.derivative * g + r ∧
      g.natDegree ≤ k + 1 ∧ g.derivative.natDegree ≤ k ∧
      r.degree < (q.natDegree - 1 : ℕ) ∧
      ∀ A B z : ℂ, weightedExpSegment q g.derivative A B z +
        z * (weightedExpSegment q (q * Polynomial.X ^ k) A B z -
          weightedExpSegment q r A B z) =
      g.eval B * Complex.exp (z * q.eval B) -
        g.eval A * Complex.exp (z * q.eval A) := by
  obtain ⟨g, r, hdiv, hg, hgd, hr⟩ := moment_polynomial_division q k hq
  refine ⟨g, r, hdiv, hg, hgd, hr, ?_⟩
  intro A B z
  have h := weighted_twisted_integration_by_parts q g A B z
  have hi : weightedExpSegment q (q * Polynomial.X ^ k) A B z =
      weightedExpSegment q (q.derivative * g) A B z +
        weightedExpSegment q r A B z := by
    rw [hdiv, weightedExpSegment_add]
  rw [hi]
  linear_combination h

#print axioms segment_moment_reduction
#print axioms weighted_twisted_integration_by_parts
end EitIa
