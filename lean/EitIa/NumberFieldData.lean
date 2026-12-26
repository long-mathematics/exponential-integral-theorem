import Mathlib

noncomputable section
namespace EitIa

/-- Every finite set of algebraic complex numbers lies in a single finite
extension of the rationals inside `ℂ`. -/
theorem finite_algebraic_data_in_number_field
    (S : Finset ℂ) (hS : ∀ x ∈ S, IsAlgebraic ℚ x) :
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧ ∀ x ∈ S, x ∈ K := by
  classical
  let K := IntermediateField.adjoin ℚ (S : Set ℂ)
  have : Finite (S : Set ℂ) := S.finite_toSet.to_subtype
  refine ⟨K, ?_, ?_⟩
  · exact IntermediateField.finiteDimensional_adjoin (fun x hx => (hS x hx).isIntegral)
  · intro x hx
    exact IntermediateField.subset_adjoin ℚ (S : Set ℂ) hx

/-- The coefficients of two algebraic polynomials and two algebraic endpoints
can be placed in one fixed number field. This provides the common field needed
before estimating all conjugates and denominators of their moments. -/
theorem polynomial_data_in_number_field
    (q s : Polynomial ℂ) (A B : ℂ)
    (hq : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hs : ∀ n, IsAlgebraic ℚ (s.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
      (∀ n, q.coeff n ∈ K) ∧ (∀ n, s.coeff n ∈ K) ∧ A ∈ K ∧ B ∈ K := by
  classical
  let S : Finset ℂ := (q.support.image q.coeff ∪ s.support.image s.coeff) ∪ {A, B}
  have hS : ∀ x ∈ S, IsAlgebraic ℚ x := by
    intro x hx
    simp only [S, Finset.mem_union, Finset.mem_image, Finset.mem_insert,
      Finset.mem_singleton] at hx
    rcases hx with (⟨n, _, rfl⟩ | ⟨n, _, rfl⟩) | rfl | rfl
    · exact hq n
    · exact hs n
    · exact hA
    · exact hB
  obtain ⟨K, hK, hmem⟩ := finite_algebraic_data_in_number_field S hS
  refine ⟨K, hK, ?_, ?_, ?_, ?_⟩
  · intro n
    by_cases hn : n ∈ q.support
    · apply hmem
      exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
        (Or.inl (Finset.mem_image.mpr ⟨n, hn, rfl⟩))))
    · have hz : q.coeff n = 0 := by simpa [Polynomial.mem_support_iff] using hn
      rw [hz]
      exact K.zero_mem
  · intro n
    by_cases hn : n ∈ s.support
    · apply hmem
      exact Finset.mem_union.mpr (Or.inl (Finset.mem_union.mpr
        (Or.inr (Finset.mem_image.mpr ⟨n, hn, rfl⟩))))
    · have hz : s.coeff n = 0 := by simpa [Polynomial.mem_support_iff] using hn
      rw [hz]
      exact K.zero_mem
  · apply hmem
    simp [S]
  · apply hmem
    simp [S]

#print axioms finite_algebraic_data_in_number_field
#print axioms polynomial_data_in_number_field
end EitIa
