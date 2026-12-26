import Mathlib

noncomputable section
namespace EitIa

/-- A finite set of algebraic complex numbers has a common positive natural
denominator that makes every element an algebraic integer. -/
theorem exists_pos_clearing_finite_algebraic_set
    (S : Finset ℂ) (hS : ∀ x ∈ S, IsAlgebraic ℚ x) :
    ∃ d : ℕ, 0 < d ∧ ∀ x ∈ S, IsIntegral ℤ ((d : ℂ) * x) := by
  classical
  let d : ℕ := S.prod Algebra.natDenominator
  have hZQ : Algebra.IsAlgebraic ℤ ℚ :=
    IsLocalization.isAlgebraic ℚ (nonZeroDivisors ℤ)
  have hden_nonzero : ∀ x ∈ S, Algebra.natDenominator x ≠ 0 := by
    intro x hx
    letI : Algebra.IsAlgebraic ℤ ℚ := hZQ
    exact ((hS x hx).restrictScalars ℤ).natDenominator_ne_zero
  have hdpos : 0 < d := by
    dsimp [d]
    exact Finset.prod_pos fun x hx => Nat.pos_iff_ne_zero.mpr (hden_nonzero x hx)
  refine ⟨d, hdpos, ?_⟩
  intro x hx
  have hdiv : Algebra.natDenominator x ∣ d := by
    dsimp [d]
    exact Finset.dvd_prod_of_mem _ hx
  have hint : IsIntegral ℤ (d • x) :=
    Algebra.natDenominator_dvd_iff.mp hdiv
  simpa [nsmul_eq_mul] using hint

/-- One positive natural denominator clears every coefficient of a finite
family of algebraic complex polynomials, as well as a finite family of
algebraic complex endpoints. Coefficients outside polynomial support are zero
and require no additional denominator. -/
theorem exists_pos_clearing_finite_polynomial_endpoint_family
    {ι : Type*} (J : Finset ι) (p : ι → Polynomial ℂ) (A : Finset ℂ)
    (hp : ∀ j ∈ J, ∀ n, IsAlgebraic ℚ ((p j).coeff n))
    (hA : ∀ x ∈ A, IsAlgebraic ℚ x) :
    ∃ d : ℕ, 0 < d ∧
      (∀ j ∈ J, ∀ n, IsIntegral ℤ ((d : ℂ) * (p j).coeff n)) ∧
      (∀ x ∈ A, IsIntegral ℤ ((d : ℂ) * x)) := by
  classical
  let S : Finset ℂ := J.biUnion (fun j => (p j).support.image (p j).coeff) ∪ A
  have hS : ∀ x ∈ S, IsAlgebraic ℚ x := by
    intro x hx
    dsimp [S] at hx
    rcases Finset.mem_union.mp hx with hcoeff | hendpoint
    · rcases Finset.mem_biUnion.mp hcoeff with ⟨j, hj, hcoeff⟩
      rcases Finset.mem_image.mp hcoeff with ⟨n, hn, rfl⟩
      exact hp j hj n
    · exact hA x hendpoint
  obtain ⟨d, hd, hclear⟩ := exists_pos_clearing_finite_algebraic_set S hS
  refine ⟨d, hd, ?_, ?_⟩
  · intro j hj n
    by_cases hn : n ∈ (p j).support
    · apply hclear
      dsimp [S]
      apply Finset.mem_union_left
      apply Finset.mem_biUnion.mpr
      exact ⟨j, hj, Finset.mem_image.mpr ⟨n, hn, rfl⟩⟩
    · have hz : (p j).coeff n = 0 := Polynomial.notMem_support_iff.mp hn
      simpa [hz] using (isIntegral_zero : IsIntegral ℤ (0 : ℂ))
  · intro x hx
    apply hclear
    dsimp [S]
    exact Finset.mem_union_right _ hx

#print axioms exists_pos_clearing_finite_algebraic_set
#print axioms exists_pos_clearing_finite_polynomial_endpoint_family

end EitIa
