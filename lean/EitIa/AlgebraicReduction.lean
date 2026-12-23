import EitIa.PolynomialReduction
import Mathlib.FieldTheory.AlgebraicClosure

open scoped Polynomial
set_option maxHeartbeats 800000

noncomputable section
namespace EitIa

/-- Polynomial division in the moment reduction preserves algebraic
coefficients. We perform the division in the relative algebraic closure of
`ℚ` in `ℂ`, then map the quotient and remainder back to `ℂ`. -/
theorem moment_polynomial_division_algebraic
    (q : Polynomial ℂ) (k : ℕ) (hq : 2 ≤ q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ g r : Polynomial ℂ,
      q * Polynomial.X ^ k = q.derivative * g + r ∧
      g.natDegree ≤ k + 1 ∧ g.derivative.natDegree ≤ k ∧
      r.degree < (q.natDegree - 1 : ℕ) ∧
      (∀ n, IsAlgebraic ℚ (g.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (r.coeff n)) := by
  classical
  let K : IntermediateField ℚ ℂ := algebraicClosure ℚ ℂ
  let liftCoeff : ℂ → K := fun c =>
    if hc : IsAlgebraic ℚ c then
      ⟨c, (mem_algebraicClosure_iff (F := ℚ) (E := ℂ)).2 hc⟩
    else 0
  let qK : Polynomial K :=
    ∑ n ∈ q.support, Polynomial.monomial n (liftCoeff (q.coeff n))
  have hlift (n : ℕ) : algebraMap K ℂ (liftCoeff (q.coeff n)) = q.coeff n := by
    simp [liftCoeff, hq_alg n]
  have hmap : qK.map (algebraMap K ℂ) = q := by
    change (∑ n ∈ q.support,
      Polynomial.monomial n (liftCoeff (q.coeff n))).map (algebraMap K ℂ) = q
    rw [Polynomial.map_sum]
    calc
      (∑ n ∈ q.support,
          (Polynomial.monomial n (liftCoeff (q.coeff n))).map (algebraMap K ℂ)) =
          ∑ n ∈ q.support, Polynomial.monomial n (q.coeff n) := by
            apply Finset.sum_congr rfl
            intro n hn
            simp [hlift n]
      _ = q := q.as_sum_support.symm
  have hdeg : qK.natDegree = q.natDegree := by
    rw [← hmap, Polynomial.natDegree_map_eq_of_injective (algebraMap K ℂ).injective]
  have hqK : 2 ≤ qK.natDegree := by omega
  obtain ⟨gK, rK, hdecompK, hdegG, hdegGderiv, hdegR⟩ :=
    moment_polynomial_division qK k hqK
  let g : Polynomial ℂ := gK.map (algebraMap K ℂ)
  let r : Polynomial ℂ := rK.map (algebraMap K ℂ)
  have hdecomp : q * Polynomial.X ^ k = q.derivative * g + r := by
    calc
      q * Polynomial.X ^ k = (qK.map (algebraMap K ℂ)) * Polynomial.X ^ k := by rw [hmap]
      _ = (qK * Polynomial.X ^ k).map (algebraMap K ℂ) := by simp
      _ = (qK.derivative * gK + rK).map (algebraMap K ℂ) :=
        congrArg (fun p : Polynomial K => p.map (algebraMap K ℂ)) hdecompK
      _ = qK.derivative.map (algebraMap K ℂ) * (gK.map (algebraMap K ℂ)) +
          rK.map (algebraMap K ℂ) := by simp
      _ = q.derivative * g + r := by
        change qK.derivative.map (algebraMap K ℂ) * (gK.map (algebraMap K ℂ)) +
          rK.map (algebraMap K ℂ) = q.derivative * (gK.map (algebraMap K ℂ)) +
          rK.map (algebraMap K ℂ)
        rw [← Polynomial.derivative_map, hmap]

  have hdegreeG : g.natDegree ≤ k + 1 := by
    change (gK.map (algebraMap K ℂ)).natDegree ≤ k + 1
    rw [Polynomial.natDegree_map_eq_of_injective (algebraMap K ℂ).injective]
    exact hdegG
  have hdegreeGderiv : g.derivative.natDegree ≤ k := by
    change (gK.map (algebraMap K ℂ)).derivative.natDegree ≤ k
    rw [Polynomial.derivative_map,
      Polynomial.natDegree_map_eq_of_injective (algebraMap K ℂ).injective]
    exact hdegGderiv
  have hdegreeR : r.degree < (q.natDegree - 1 : ℕ) := by
    change (rK.map (algebraMap K ℂ)).degree < (q.natDegree - 1 : ℕ)
    rw [Polynomial.degree_map_eq_of_injective (algebraMap K ℂ).injective, ← hdeg]
    exact hdegR
  have hcoeffG : ∀ n, IsAlgebraic ℚ (g.coeff n) := by
    intro n
    change IsAlgebraic ℚ ((gK.map (algebraMap K ℂ)).coeff n)
    rw [Polynomial.coeff_map]
    exact IntermediateField.isAlgebraic_iff.mp
      (Algebra.IsAlgebraic.isAlgebraic (R := ℚ) (A := K) (gK.coeff n))
  have hcoeffR : ∀ n, IsAlgebraic ℚ (r.coeff n) := by
    intro n
    change IsAlgebraic ℚ ((rK.map (algebraMap K ℂ)).coeff n)
    rw [Polynomial.coeff_map]
    exact IntermediateField.isAlgebraic_iff.mp
      (Algebra.IsAlgebraic.isAlgebraic (R := ℚ) (A := K) (rK.coeff n))
  exact ⟨g, r, hdecomp, hdegreeG, hdegreeGderiv, hdegreeR, hcoeffG, hcoeffR⟩

#print axioms moment_polynomial_division_algebraic
end EitIa
