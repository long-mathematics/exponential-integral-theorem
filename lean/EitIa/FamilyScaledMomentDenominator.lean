import EitIa.ScaledMomentDenominator

open scoped Interval Polynomial BigOperators

noncomputable section
namespace EitIa

/-- Product of the single-segment common denominators for a finite family. -/
def finiteFamilyPolynomialSegmentMomentCommonDenominator
    {ι : Type*} [Fintype ι]
    (s q : ι → Polynomial ℂ) (d N : ℕ) : ℕ :=
  ∏ i : ι, polynomialSegmentMomentCommonDenominator (s i) (q i) d N

/-- The finite product denominator clears every polynomial segment moment in
the family through index `N`. -/
theorem integral_finite_family_segment_moments_with_common_denominator
    {ι : Type*} [Fintype ι]
    (s q : ι → Polynomial ℂ) (A B : ι → ℂ) (d N : ℕ)
    (hs : ∀ i n, IsIntegral ℤ ((d : ℂ) * (s i).coeff n))
    (hq : ∀ i n, IsIntegral ℤ ((d : ℂ) * (q i).coeff n))
    (hA : ∀ i, IsIntegral ℤ ((d : ℂ) * A i))
    (hB : ∀ i, IsIntegral ℤ ((d : ℂ) * B i)) :
    ∀ i m, m ≤ N →
      IsIntegral ℤ
        ((finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N : ℂ) *
          (∫ t : ℝ in (0 : ℝ)..1,
            (B i - A i) * (s i * q i ^ m).eval (A i + (t : ℂ) * (B i - A i)))) := by
  classical
  intro i m hm
  let Di := polynomialSegmentMomentCommonDenominator (s i) (q i) d N
  let Dfam := finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N
  have hsingle := integral_polynomial_segment_moments_with_common_denominator
    (s i) (q i) (A i) (B i) d N (hs i) (hq i) (hA i) (hB i) m hm
  have hdiv : Di ∣ Dfam := by
    refine ⟨∏ j ∈ Finset.univ.erase i,
      polynomialSegmentMomentCommonDenominator (s j) (q j) d N, ?_⟩
    change (∏ j : ι,
        polynomialSegmentMomentCommonDenominator (s j) (q j) d N) = Di *
        (∏ j ∈ Finset.univ.erase i,
          polynomialSegmentMomentCommonDenominator (s j) (q j) d N)
    exact (Finset.mul_prod_erase Finset.univ
      (fun j => polynomialSegmentMomentCommonDenominator (s j) (q j) d N)
      (Finset.mem_univ i)).symm
  have hmul := integral_nat_multiple_of_dvd Di Dfam
    (∫ t : ℝ in (0 : ℝ)..1,
      (B i - A i) * (s i * q i ^ m).eval (A i + (t : ℂ) * (B i - A i)))
    hsingle hdiv
  simpa [Di, Dfam, finiteFamilyPolynomialSegmentMomentCommonDenominator] using hmul

/-- The finite-family denominator is positive when the shared coefficient
denominator is positive. -/
theorem finiteFamilyPolynomialSegmentMomentCommonDenominator_pos
    {ι : Type*} [Fintype ι]
    (s q : ι → Polynomial ℂ) (d N : ℕ) (hd : 1 ≤ d) :
    0 < finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N := by
  classical
  unfold finiteFamilyPolynomialSegmentMomentCommonDenominator
  apply Finset.prod_pos
  intro i hi
  exact polynomialSegmentMomentCommonDenominator_pos (s i) (q i) d N hd

/-- One natural exponential base bounds the product denominator for an entire
finite family. Each factor uses the single-segment bound, and products of
`(N+1)`-st powers combine into the `(N+1)`-st power of the product. -/
theorem exists_natural_exponential_bound_finite_family_common_denominator
    {ι : Type*} [Fintype ι]
    (s q : ι → Polynomial ℂ) (d : ℕ) (hd : 1 ≤ d) :
    ∃ C : ℕ, 1 < C ∧
      ∀ N,
        (finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N : ℝ) ≤
          (C : ℝ) ^ (N + 1) := by
  classical
  let Ci : ι → ℕ := fun i =>
    Classical.choose
      (exists_natural_exponential_bound_polynomial_segment_common_denominator
        (s i) (q i) d hd)
  have hCi (i : ι) : 1 < Ci i ∧ ∀ N,
      (polynomialSegmentMomentCommonDenominator (s i) (q i) d N : ℝ) ≤
        (Ci i : ℝ) ^ (N + 1) := by
    exact Classical.choose_spec
      (exists_natural_exponential_bound_polynomial_segment_common_denominator
        (s i) (q i) d hd)
  let P : ℕ := ∏ i : ι, Ci i
  let C : ℕ := max 2 P
  refine ⟨C, ?_, ?_⟩
  · dsimp [C]
    omega
  · intro N
    have hprod :
        (∏ i : ι,
          (polynomialSegmentMomentCommonDenominator (s i) (q i) d N : ℝ)) ≤
          ∏ i : ι, (Ci i : ℝ) ^ (N + 1) := by
      apply Finset.prod_le_prod₀
      · intro i hi
        positivity
      · intro i hi
        exact (hCi i).2 N
    calc
      (finiteFamilyPolynomialSegmentMomentCommonDenominator s q d N : ℝ) =
          ∏ i : ι,
            (polynomialSegmentMomentCommonDenominator (s i) (q i) d N : ℝ) := by
              simp [finiteFamilyPolynomialSegmentMomentCommonDenominator]
      _ ≤ ∏ i : ι, (Ci i : ℝ) ^ (N + 1) := hprod
      _ = (∏ i : ι, (Ci i : ℝ)) ^ (N + 1) := by
            simpa using (Finset.prod_pow Finset.univ (N + 1) (fun i => (Ci i : ℝ)))
      _ = (P : ℝ) ^ (N + 1) := by simp [P, Nat.cast_prod]
      _ ≤ (C : ℝ) ^ (N + 1) := by
            gcongr
            exact_mod_cast (le_max_right 2 P)

#print axioms integral_finite_family_segment_moments_with_common_denominator
#print axioms finiteFamilyPolynomialSegmentMomentCommonDenominator_pos
#print axioms exists_natural_exponential_bound_finite_family_common_denominator

end EitIa
