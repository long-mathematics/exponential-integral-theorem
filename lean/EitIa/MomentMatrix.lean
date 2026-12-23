import EitIa.FiniteSystem

open scoped Polynomial BigOperators

noncomputable section
namespace EitIa

/-- The first `n` coordinates are moments; the last two are the endpoint
exponentials. `true` selects the final endpoint and `false` the initial one. -/
abbrev MomentIndex (n : ℕ) := Fin n ⊕ Bool

/-- The augmented vector of segment moments and endpoint exponentials. -/
def momentVector (n : ℕ) (q : Polynomial ℂ) (A B z : ℂ) : MomentIndex n → ℂ
  | Sum.inl k => weightedExpSegment q (Polynomial.X ^ (k : ℕ)) A B z
  | Sum.inr true => Complex.exp (z * q.eval B)
  | Sum.inr false => Complex.exp (z * q.eval A)

/-- The coefficient matrix suggested by the division and integration by
parts identities. It is used only away from `z = 0`. -/
def momentMatrix (n : ℕ) (q : Polynomial ℂ) (A B z : ℂ)
    (G R : Fin n → Polynomial ℂ) : Matrix (MomentIndex n) (MomentIndex n) ℂ
  | Sum.inl k, Sum.inl j => (R k).coeff j - (G k).derivative.coeff j / z
  | Sum.inl k, Sum.inr true => (G k).eval B / z
  | Sum.inl k, Sum.inr false => - (G k).eval A / z
  | Sum.inr true, Sum.inl _ => 0
  | Sum.inr false, Sum.inl _ => 0
  | Sum.inr true, Sum.inr true => q.eval B
  | Sum.inr false, Sum.inr false => q.eval A
  | Sum.inr _, Sum.inr _ => 0

/-- Expanding a moment row of the matrix recovers the scalar relation. -/
theorem momentMatrix_row (n : ℕ) (q : Polynomial ℂ) (A B z : ℂ)
    (G R : Fin n → Polynomial ℂ) (k : Fin n) :
    ∑ j : MomentIndex n, momentMatrix n q A B z G R (Sum.inl k) j *
      momentVector n q A B z j =
      (∑ i ∈ Finset.range n, (R k).coeff i *
        weightedExpSegment q (Polynomial.X ^ i) A B z) +
      ((G k).eval B * Complex.exp (z * q.eval B) -
       (G k).eval A * Complex.exp (z * q.eval A) -
       ∑ i ∈ Finset.range n, (G k).derivative.coeff i *
         weightedExpSegment q (Polynomial.X ^ i) A B z) / z := by
  rw [Fintype.sum_sum_type]
  simp only [momentMatrix, momentVector, Fintype.sum_bool]
  rw [Fin.sum_univ_eq_sum_range (fun i : ℕ =>
    ((R k).coeff i - (G k).derivative.coeff i / z) *
      weightedExpSegment q (Polynomial.X ^ i) A B z) n]
  simp only [sub_mul, div_mul_eq_mul_div, Finset.sum_sub_distrib,
    ← Finset.sum_div, sub_div, neg_div]
  ring

/-- Endpoint rows encode the elementary differential equations for the two
exponentials. -/
theorem momentMatrix_endpoint_row (n : ℕ) (q : Polynomial ℂ) (A B z : ℂ)
    (G R : Fin n → Polynomial ℂ) (b : Bool) :
    deriv (fun w => momentVector n q A B w (Sum.inr b)) z =
      ∑ j : MomentIndex n, momentMatrix n q A B z G R (Sum.inr b) j *
        momentVector n q A B z j := by
  cases b <;> simp [momentMatrix, momentVector, Fintype.sum_sum_type, mul_comm]

/-- For an algebraic phase of degree at least two, all basic moments and the
two endpoint exponentials satisfy an explicit first-order matrix equation on
`ℂ \ {0}`. The matrix entries are algebraic constants or sums of such
constants with an algebraic constant divided by `z`. -/
theorem exists_moment_matrix_system
    (q : Polynomial ℂ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ G R : Fin (q.natDegree - 1) → Polynomial ℂ,
      (∀ k n, IsAlgebraic ℚ ((R k).coeff n)) ∧
      (∀ k n, IsAlgebraic ℚ ((G k).derivative.coeff n)) ∧
      (∀ k A B, IsAlgebraic ℚ A → IsAlgebraic ℚ B →
        IsAlgebraic ℚ ((G k).eval A) ∧ IsAlgebraic ℚ ((G k).eval B)) ∧
      (∀ A, IsAlgebraic ℚ A → IsAlgebraic ℚ (q.eval A)) ∧
      ∀ (A B z : ℂ), z ≠ 0 → ∀ i : MomentIndex (q.natDegree - 1),
        deriv (fun w => momentVector (q.natDegree - 1) q A B w i) z =
          ∑ j : MomentIndex (q.natDegree - 1),
            momentMatrix (q.natDegree - 1) q A B z G R i j *
              momentVector (q.natDegree - 1) q A B z j := by
  obtain ⟨G, R, hR, hGderiv, hend, hqeval, hrel⟩ :=
    finite_moment_system_solved q hq hqalg
  refine ⟨G, R, hR, hGderiv, hend, hqeval, ?_⟩
  intro A B z hz i
  cases i with
  | inl k =>
      change deriv (fun w => weightedExpSegment q (Polynomial.X ^ (k : ℕ)) A B w) z = _
      rw [momentMatrix_row]
      exact hrel A B k z hz
  | inr b =>
      exact momentMatrix_endpoint_row (q.natDegree - 1) q A B z G R b

#print axioms exists_moment_matrix_system
#print axioms momentMatrix_row
#print axioms momentMatrix_endpoint_row
end EitIa
