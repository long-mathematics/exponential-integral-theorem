import EitIa.MomentSystem
import EitIa.AlgebraicEval

open scoped Polynomial BigOperators

noncomputable section
namespace EitIa

/-- All `deg(q)-1` moment relations can be chosen simultaneously with
algebraic coefficients, uniformly in the endpoints and parameter. -/
theorem finite_moment_system
    (q : Polynomial ℂ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ G R : Fin (q.natDegree - 1) → Polynomial ℂ,
      (∀ k n, IsAlgebraic ℚ ((G k).coeff n)) ∧
      (∀ k n, IsAlgebraic ℚ ((R k).coeff n)) ∧
      (∀ k n, IsAlgebraic ℚ ((G k).derivative.coeff n)) ∧
      (∀ k A B, IsAlgebraic ℚ A → IsAlgebraic ℚ B →
        IsAlgebraic ℚ ((G k).eval A) ∧ IsAlgebraic ℚ ((G k).eval B) ∧
          IsAlgebraic ℚ (q.eval A) ∧ IsAlgebraic ℚ (q.eval B)) ∧
      ∀ (k : Fin (q.natDegree - 1)) (A B z : ℂ),
        (∑ i ∈ Finset.range (q.natDegree - 1), (G k).derivative.coeff i *
          weightedExpSegment q (Polynomial.X ^ i) A B z) +
        z * (deriv (fun w => weightedExpSegment q (Polynomial.X ^ (k : ℕ)) A B w) z -
          ∑ i ∈ Finset.range (q.natDegree - 1), (R k).coeff i *
            weightedExpSegment q (Polynomial.X ^ i) A B z) =
          (G k).eval B * Complex.exp (z * q.eval B) -
            (G k).eval A * Complex.exp (z * q.eval A) := by
  classical
  have hh : ∀ k : Fin (q.natDegree - 1), ∃ g r : Polynomial ℂ,
      (∀ n, IsAlgebraic ℚ (g.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (r.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (g.derivative.coeff n)) ∧
      ∀ A B z : ℂ,
        (∑ i ∈ Finset.range (q.natDegree - 1), g.derivative.coeff i *
          weightedExpSegment q (Polynomial.X ^ i) A B z) +
        z * (deriv (fun w => weightedExpSegment q (Polynomial.X ^ (k : ℕ)) A B w) z -
          ∑ i ∈ Finset.range (q.natDegree - 1), r.coeff i *
            weightedExpSegment q (Polynomial.X ^ i) A B z) =
          g.eval B * Complex.exp (z * q.eval B) -
            g.eval A * Complex.exp (z * q.eval A) := by
    intro k
    exact finite_moment_differential_relation q k hq k.isLt hqalg
  choose G R hG hR hGderiv hrel using hh
  refine ⟨G, R, hG, hR, hGderiv, ?_, hrel⟩
  intro k A B hA hB
  obtain ⟨hqA, hqB, hgA, hgB⟩ :=
    moment_endpoint_values_algebraic q (G k) A B hqalg (hG k) hA hB
  exact ⟨hgA, hgB, hqA, hqB⟩

/-- Away from `z = 0`, the simultaneous moment relations solve for the
actual derivatives. The coefficients are algebraic constants or such
constants divided by `z`; the endpoint exponentials supply the other system
coordinates. -/
theorem finite_moment_system_solved
    (q : Polynomial ℂ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ G R : Fin (q.natDegree - 1) → Polynomial ℂ,
      (∀ k n, IsAlgebraic ℚ ((R k).coeff n)) ∧
      (∀ k n, IsAlgebraic ℚ ((G k).derivative.coeff n)) ∧
      (∀ k A B, IsAlgebraic ℚ A → IsAlgebraic ℚ B →
        IsAlgebraic ℚ ((G k).eval A) ∧ IsAlgebraic ℚ ((G k).eval B)) ∧
      (∀ A, IsAlgebraic ℚ A → IsAlgebraic ℚ (q.eval A)) ∧
      ∀ (A B : ℂ) (k : Fin (q.natDegree - 1)) (z : ℂ), z ≠ 0 →
          deriv (fun w => weightedExpSegment q (Polynomial.X ^ (k : ℕ)) A B w) z =
            (∑ i ∈ Finset.range (q.natDegree - 1), (R k).coeff i *
              weightedExpSegment q (Polynomial.X ^ i) A B z) +
            ((G k).eval B * Complex.exp (z * q.eval B) -
             (G k).eval A * Complex.exp (z * q.eval A) -
             ∑ i ∈ Finset.range (q.natDegree - 1), (G k).derivative.coeff i *
               weightedExpSegment q (Polynomial.X ^ i) A B z) / z := by
  obtain ⟨G, R, hG, hR, hGderiv, hend, hrel⟩ := finite_moment_system q hq hqalg
  refine ⟨G, R, hR, hGderiv, ?_, ?_, ?_⟩
  · intro k A B hA hB
    exact ⟨(hend k A B hA hB).1, (hend k A B hA hB).2.1⟩
  · intro A hA
    exact isAlgebraic_eval_of_coeff q A hqalg hA
  · intro A B k z hz
    have h := hrel k A B z
    field_simp
    linear_combination h

/-- The endpoint exponentials are the remaining scalar coordinates in the
finite differential system. -/
theorem endpoint_exponential_derivative (β z : ℂ) :
    deriv (fun w : ℂ => Complex.exp (w * β)) z =
      β * Complex.exp (z * β) := by
  simpa [Function.comp_def, mul_comm] using
    ((Complex.hasDerivAt_exp (z * β)).comp z ((hasDerivAt_id z).mul_const β)).deriv

#print axioms endpoint_exponential_derivative
#print axioms finite_moment_system_solved
#print axioms finite_moment_system
end EitIa
