import EitIa.ClearAlgebraicData
import EitIa.FamilyScaledMomentDenominator

open scoped Interval Polynomial BigOperators

noncomputable section
namespace EitIa

/-- A finite family of algebraic polynomial phases and amplitudes, with
algebraic endpoints, admits one positive coefficient-clearing integer and a
single natural exponential base. For every cutoff N, the explicit family
moment denominator is positive, is at most C^(N+1), and clears every family
moment with index at most N. The conclusion is integrality in ℂ over ℤ. -/
theorem exists_common_denominator_for_algebraic_finite_family_moments
    {ι : Type*} [Fintype ι]
    (s q : ι → Polynomial ℂ) (A B : ι → ℂ)
    (hsAlg : ∀ i n, IsAlgebraic ℚ ((s i).coeff n))
    (hqAlg : ∀ i n, IsAlgebraic ℚ ((q i).coeff n))
    (hAAlg : ∀ i, IsAlgebraic ℚ (A i))
    (hBAlg : ∀ i, IsAlgebraic ℚ (B i)) :
    ∃ d C : ℕ, 0 < d ∧ 1 < C ∧
      ∀ N, ∃ D : ℕ,
        D = finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N ∧
        0 < D ∧
        (D : ℝ) ≤ (C : ℝ) ^ (N + 1) ∧
        ∀ i m, m ≤ N →
          IsIntegral ℤ
            ((D : ℂ) *
              (∫ t : ℝ in (0 : ℝ)..1,
                (B i - A i) * (s i * q i ^ m).eval
                  (A i + (t : ℂ) * (B i - A i)))) := by
  classical
  let p : Sum ι ι → Polynomial ℂ := Sum.elim s q
  let endpoints : Finset ℂ := Finset.univ.image A ∪ Finset.univ.image B
  have hpAlg : ∀ j ∈ Finset.univ, ∀ n, IsAlgebraic ℚ ((p j).coeff n) := by
    intro j _ n
    cases j with
    | inl i => simpa [p] using hsAlg i n
    | inr i => simpa [p] using hqAlg i n
  have hEndpointsAlg : ∀ x ∈ endpoints, IsAlgebraic ℚ x := by
    intro x hx
    rcases Finset.mem_union.mp hx with hA | hB
    · obtain ⟨i, _, hxi⟩ := Finset.mem_image.mp hA
      rw [← hxi]
      exact hAAlg i
    · obtain ⟨i, _, hxi⟩ := Finset.mem_image.mp hB
      rw [← hxi]
      exact hBAlg i
  obtain ⟨d, hd, hcoeff, hendpoints⟩ :=
    exists_pos_clearing_finite_polynomial_endpoint_family
      (J := Finset.univ) p endpoints hpAlg hEndpointsAlg
  have hsInt : ∀ i n, IsIntegral ℤ ((d : ℂ) * (s i).coeff n) := by
    intro i n
    simpa [p] using hcoeff (Sum.inl i) (Finset.mem_univ _) n
  have hqInt : ∀ i n, IsIntegral ℤ ((d : ℂ) * (q i).coeff n) := by
    intro i n
    simpa [p] using hcoeff (Sum.inr i) (Finset.mem_univ _) n
  have hAInt : ∀ i, IsIntegral ℤ ((d : ℂ) * A i) := by
    intro i
    apply hendpoints
    dsimp [endpoints]
    apply Finset.mem_union_left
    exact Finset.mem_image.mpr ⟨i, Finset.mem_univ i, rfl⟩
  have hBInt : ∀ i, IsIntegral ℤ ((d : ℂ) * B i) := by
    intro i
    apply hendpoints
    dsimp [endpoints]
    apply Finset.mem_union_right
    exact Finset.mem_image.mpr ⟨i, Finset.mem_univ i, rfl⟩
  have hdOne : 1 ≤ d := by omega
  obtain ⟨C, hC, hCbound⟩ :=
    exists_natural_exponential_bound_finite_family_common_denominator s q d hdOne
  refine ⟨d, C, hd, hC, ?_⟩
  intro N
  let D := finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N
  have hDpos : 0 < D := by
    dsimp [D]
    exact finiteFamilyPolynomialSegmentMomentCommonDenominator_pos s q d N hdOne
  have hMom := integral_finite_family_segment_moments_with_common_denominator
    s q A B d N hsInt hqInt hAInt hBInt
  refine ⟨D, rfl, hDpos, ?_, ?_⟩
  · simpa [D] using hCbound N
  · intro i m hm
    simpa [D] using hMom i m hm

#print axioms exists_common_denominator_for_algebraic_finite_family_moments

end EitIa
