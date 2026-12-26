import EitIa.MomentMatrix
import EitIa.FamilyNumberField

open scoped Interval Polynomial BigOperators

noncomputable section
namespace EitIa

/-- The moment system can be realized with one finite intermediate number
field containing every coefficient used in its rational matrix, the phase and
amplitude coefficients, and the endpoints. -/
theorem exists_moment_matrix_system_in_common_number_field
    (q : Polynomial ℂ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (s : Polynomial ℂ) (hsalg : ∀ n, IsAlgebraic ℚ (s.coeff n))
    (A B : ℂ) (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    ∃ G R : Fin (q.natDegree - 1) → Polynomial ℂ,
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
      (∀ n, q.coeff n ∈ K) ∧
      (∀ n, s.coeff n ∈ K) ∧
      (∀ k n, (R k).coeff n ∈ K) ∧
      (∀ k n, (G k).derivative.coeff n ∈ K) ∧
      (∀ k, (G k).eval A ∈ K ∧ (G k).eval B ∈ K) ∧
      q.eval A ∈ K ∧ q.eval B ∈ K ∧
      A ∈ K ∧ B ∈ K ∧
      ∀ (z : ℂ), z ≠ 0 → ∀ i : MomentIndex (q.natDegree - 1),
        deriv (fun w => momentVector (q.natDegree - 1) q A B w i) z =
          ∑ j : MomentIndex (q.natDegree - 1),
            momentMatrix (q.natDegree - 1) q A B z G R i j *
              momentVector (q.natDegree - 1) q A B z j := by
  obtain ⟨G, R, hR, hGderiv, hend, hqeval, hsystem⟩ :=
    exists_moment_matrix_system q hq hqalg
  let ι := Fin (q.natDegree - 1) ⊕ Bool
  let qFamily : ι → Polynomial ℂ := fun i =>
    match i with
    | Sum.inl k => R k
    | Sum.inr (Bool.true) => q
    | Sum.inr (Bool.false) => 0
  let sFamily : ι → Polynomial ℂ := fun i =>
    match i with
    | Sum.inl k => (G k).derivative
    | Sum.inr (Bool.true) => s
    | Sum.inr (Bool.false) => 0
  let aFamily : ι → ℂ := fun i =>
    match i with
    | Sum.inl k => (G k).eval A
    | Sum.inr (Bool.true) => q.eval A
    | Sum.inr (Bool.false) => A
  let bFamily : ι → ℂ := fun i =>
    match i with
    | Sum.inl k => (G k).eval B
    | Sum.inr (Bool.true) => q.eval B
    | Sum.inr (Bool.false) => B
  have hqFamily : ∀ i n, IsAlgebraic ℚ ((qFamily i).coeff n) := by
    intro i n
    cases i with
    | inl k => exact hR k n
    | inr b =>
      cases b with
      | true => simpa [qFamily] using hqalg n
      | false => simpa [qFamily] using (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))
  have hsFamily : ∀ i n, IsAlgebraic ℚ ((sFamily i).coeff n) := by
    intro i n
    cases i with
    | inl k => exact hGderiv k n
    | inr b =>
      cases b with
      | true => simpa [sFamily] using hsalg n
      | false => simpa [sFamily] using (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))
  have haFamily : ∀ i, IsAlgebraic ℚ (aFamily i) := by
    intro i
    cases i with
    | inl k => exact (hend k A B hA hB).1
    | inr b =>
      cases b with
      | true => simpa [aFamily] using hqeval A hA
      | false => simpa [aFamily] using hA
  have hbFamily : ∀ i, IsAlgebraic ℚ (bFamily i) := by
    intro i
    cases i with
    | inl k => exact (hend k A B hA hB).2
    | inr b =>
      cases b with
      | true => simpa [bFamily] using hqeval B hB
      | false => simpa [bFamily] using hB
  obtain ⟨K, hK, hqK, hsK, haK, hbK, _⟩ :=
    finite_family_polynomial_moments_in_common_number_field
      qFamily sFamily aFamily bFamily hqFamily hsFamily haFamily hbFamily
  refine ⟨G, R, K, hK, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro n
    simpa [qFamily] using hqK (Sum.inr true) n
  · intro n
    simpa [sFamily] using hsK (Sum.inr true) n
  · intro k n
    simpa [qFamily] using hqK (Sum.inl k) n
  · intro k n
    simpa [sFamily] using hsK (Sum.inl k) n
  · intro k
    exact ⟨by simpa [aFamily] using haK (Sum.inl k),
      by simpa [bFamily] using hbK (Sum.inl k)⟩
  · simpa [aFamily] using haK (Sum.inr true)
  · simpa [bFamily] using hbK (Sum.inr true)
  · simpa [aFamily] using haK (Sum.inr false)
  · simpa [bFamily] using hbK (Sum.inr false)
  · exact hsystem A B

#print axioms exists_moment_matrix_system_in_common_number_field

end EitIa
