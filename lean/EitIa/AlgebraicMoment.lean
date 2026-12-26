import EitIa.AlgebraicReduction
import EitIa.MomentRecurrence
import EitIa.MomentDerivative

open scoped Polynomial

noncomputable section
namespace EitIa

/-- Paper Ia's moment differential reduction on a straight segment. The
quotient and remainder have algebraic coefficients and are chosen uniformly
in endpoints and parameter. The derivative is the actual complex derivative
of the weighted exponential integral. -/
theorem algebraic_segment_moment_differential_reduction
    (q : Polynomial ℂ) (k : ℕ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ g r : Polynomial ℂ,
      q * Polynomial.X ^ k = q.derivative * g + r ∧
      g.natDegree ≤ k + 1 ∧ g.derivative.natDegree ≤ k ∧
      r.degree < (q.natDegree - 1 : ℕ) ∧
      (∀ n, IsAlgebraic ℚ (g.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (r.coeff n)) ∧
      ∀ A B z : ℂ,
        weightedExpSegment q g.derivative A B z +
          z * (deriv (fun w => weightedExpSegment q (Polynomial.X ^ k) A B w) z -
            weightedExpSegment q r A B z) =
        g.eval B * Complex.exp (z * q.eval B) -
          g.eval A * Complex.exp (z * q.eval A) := by
  obtain ⟨g, r, hdiv, hg, hgd, hr, hgalg, hralg⟩ :=
    moment_polynomial_division_algebraic q k hq hqalg
  refine ⟨g, r, hdiv, hg, hgd, hr, hgalg, hralg, ?_⟩
  intro A B z
  have hderiv : deriv (fun w => weightedExpSegment q (Polynomial.X ^ k) A B w) z =
      weightedExpSegment q (q * Polynomial.X ^ k) A B z := by
    simpa only [mul_comm] using
      (hasDerivAt_weightedExpSegment q (Polynomial.X ^ k) A B z).deriv
  have hi : weightedExpSegment q (q * Polynomial.X ^ k) A B z =
      weightedExpSegment q (q.derivative * g) A B z +
        weightedExpSegment q r A B z := by
    rw [hdiv, weightedExpSegment_add]
  rw [hderiv, hi]
  have h := weighted_twisted_integration_by_parts q g A B z
  linear_combination h

#print axioms algebraic_segment_moment_differential_reduction
end EitIa
