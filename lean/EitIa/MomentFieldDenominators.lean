import EitIa.FamilyScaledMomentDenominator
import EitIa.FamilyAlgebraicDenominators
import EitIa.ConjugateMoments

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- Integrality of a scaled value in `ℂ` reflects to an intermediate field
through its injective inclusion. -/
theorem isIntegral_nat_multiple_of_intermediateField_val
    (K : IntermediateField ℚ ℂ) (D : ℕ) (x : K)
    (h : IsIntegral ℤ ((D : ℂ) * (x : ℂ))) :
    IsIntegral ℤ ((D : K) * x) := by
  have hval : IsIntegral ℤ ((((D : K) * x : K) : ℂ)) := by
    simpa using h
  exact (IntermediateField.coe_isIntegral_iff (R := ℤ)
    (x := (D : K) * x)).mp hval

/-- A finite family of polynomials and endpoints over an intermediate number
field inherits a common denominator clearing all field-valued moments through
index `N`. The complex segment integrals are identified with the field-valued
moments by their explicit polynomial primitives, and integrality is reflected
back along the injective field inclusion. -/
theorem integral_intermediateField_family_moments_with_common_denominator
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ)
    (s q : ι → Polynomial K) (A B : ι → K) (d N : ℕ)
    (hs : ∀ i n, IsIntegral ℤ ((d : K) * (s i).coeff n))
    (hq : ∀ i n, IsIntegral ℤ ((d : K) * (q i).coeff n))
    (hA : ∀ i, IsIntegral ℤ ((d : K) * A i))
    (hB : ∀ i, IsIntegral ℤ ((d : K) * B i)) :
    ∀ i m, m ≤ N →
      IsIntegral ℤ
        ((finiteFamilyPolynomialSegmentMomentCommonDenominator
            (fun i => (s i).map K.val.toRingHom)
            (fun i => (q i).map K.val.toRingHom) d N : K) *
          polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m) := by
  classical
  let sC : ι → Polynomial ℂ := fun i => (s i).map K.val.toRingHom
  let qC : ι → Polynomial ℂ := fun i => (q i).map K.val.toRingHom
  let aC : ι → ℂ := fun i => A i
  let bC : ι → ℂ := fun i => B i
  let D := finiteFamilyPolynomialSegmentMomentCommonDenominator sC qC d N
  have hsC : ∀ i n, IsIntegral ℤ ((d : ℂ) * (sC i).coeff n) := by
    intro i n
    rw [Polynomial.coeff_map]
    have hmap := IsIntegral.map (K.val.restrictScalars ℤ) (hs i n)
    simpa [sC] using hmap
  have hqC : ∀ i n, IsIntegral ℤ ((d : ℂ) * (qC i).coeff n) := by
    intro i n
    rw [Polynomial.coeff_map]
    have hmap := IsIntegral.map (K.val.restrictScalars ℤ) (hq i n)
    simpa [qC] using hmap
  have hAC : ∀ i, IsIntegral ℤ ((d : ℂ) * aC i) := by
    intro i
    have hmap := IsIntegral.map (K.val.restrictScalars ℤ) (hA i)
    simpa [aC] using hmap
  have hBC : ∀ i, IsIntegral ℤ ((d : ℂ) * bC i) := by
    intro i
    have hmap := IsIntegral.map (K.val.restrictScalars ℤ) (hB i)
    simpa [bC] using hmap
  intro i m hm
  have hcomplex := integral_finite_family_segment_moments_with_common_denominator
    sC qC aC bC d N hsC hqC hAC hBC i m hm
  have hmoment := polynomialSegmentMomentOverField_map_eq_integral
    K.val.toRingHom (q i) (s i) (A i) (B i) m
  have hmoment' : K.val (polynomialSegmentMomentOverField
      (q i) (s i) (A i) (B i) m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (K.val (B i) - K.val (A i)) *
          ((s i).map K.val.toRingHom).eval
            (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) *
          ((q i).map K.val.toRingHom).eval
            (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) ^ m := by
    simpa using hmoment
  have hmomentScaled : K.val (polynomialSegmentMomentOverField
      (q i) (s i) (A i) (B i) m) =
      (K.val (B i) - K.val (A i)) *
        (∫ t : ℝ in (0 : ℝ)..1,
          ((s i).map K.val.toRingHom).eval
              (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) *
            ((q i).map K.val.toRingHom).eval
              (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) ^ m) := by
    rw [hmoment']
    rw [← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro t ht
    ring
  have hcomplex' : IsIntegral ℤ
      ((D : ℂ) * K.val (polynomialSegmentMomentOverField
        (q i) (s i) (A i) (B i) m)) := by
    rw [hmomentScaled]
    simpa [D, sC, qC, aC, bC, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc]
      using hcomplex
  have hfield := isIntegral_nat_multiple_of_intermediateField_val K D
    (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m) hcomplex'
  simpa [D, sC, qC, finiteFamilyPolynomialSegmentMomentCommonDenominator] using hfield

/-- The common field-valued moment denominator is positive for `d ≥ 1`. -/
theorem intermediateField_family_moment_common_denominator_pos
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ)
    (s q : ι → Polynomial K) (d N : ℕ) (hd : 1 ≤ d) :
    0 < finiteFamilyPolynomialSegmentMomentCommonDenominator
      (fun i => (s i).map K.val.toRingHom)
      (fun i => (q i).map K.val.toRingHom) d N :=
  finiteFamilyPolynomialSegmentMomentCommonDenominator_pos
    (fun i => (s i).map K.val.toRingHom)
    (fun i => (q i).map K.val.toRingHom) d N hd

/-- One natural exponential base bounds the common denominator for all
field-valued moments in a finite family. -/
theorem exists_natural_exponential_bound_intermediateField_family_moment_denominator
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ)
    (s q : ι → Polynomial K) (d : ℕ) (hd : 1 ≤ d) :
    ∃ C : ℕ, 1 < C ∧
      ∀ N,
        (finiteFamilyPolynomialSegmentMomentCommonDenominator
          (fun i => (s i).map K.val.toRingHom)
          (fun i => (q i).map K.val.toRingHom) d N : ℝ) ≤
          (C : ℝ) ^ (N + 1) :=
  exists_natural_exponential_bound_finite_family_common_denominator
    (fun i => (s i).map K.val.toRingHom)
    (fun i => (q i).map K.val.toRingHom) d hd

/-- A finite-dimensional intermediate number field supplies all algebraicity
hypotheses automatically. Mapping the family to `ℂ` gives one positive
coefficient denominator and a natural exponential base chosen before the
cutoff `N`; the explicit common moment denominator then clears every
field-valued moment through each cutoff. -/
theorem exists_common_denominator_for_finite_dimensional_field_family_moments
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (s q : ι → Polynomial K) (A B : ι → K) :
    ∃ d C : ℕ, 0 < d ∧ 1 < C ∧
      ∀ N, ∃ D : ℕ,
        D = finiteFamilyPolynomialSegmentMomentCommonDenominator
          (fun i => (s i).map K.val.toRingHom)
          (fun i => (q i).map K.val.toRingHom) d N ∧
        0 < D ∧
        (D : ℝ) ≤ (C : ℝ) ^ (N + 1) ∧
        ∀ i m, m ≤ N →
          IsIntegral ℤ
            ((D : K) * polynomialSegmentMomentOverField
              (q i) (s i) (A i) (B i) m) := by
  classical
  let sC : ι → Polynomial ℂ := fun i => (s i).map K.val.toRingHom
  let qC : ι → Polynomial ℂ := fun i => (q i).map K.val.toRingHom
  let aC : ι → ℂ := fun i => A i
  let bC : ι → ℂ := fun i => B i
  have hsAlg : ∀ i n, IsAlgebraic ℚ ((sC i).coeff n) := by
    intro i n
    rw [Polynomial.coeff_map]
    exact IsAlgebraic.algHom (K.val.restrictScalars ℚ)
      (IsAlgebraic.of_finite (R := ℚ) ((s i).coeff n))
  have hqAlg : ∀ i n, IsAlgebraic ℚ ((qC i).coeff n) := by
    intro i n
    rw [Polynomial.coeff_map]
    exact IsAlgebraic.algHom (K.val.restrictScalars ℚ)
      (IsAlgebraic.of_finite (R := ℚ) ((q i).coeff n))
  have hAAlg : ∀ i, IsAlgebraic ℚ (aC i) := by
    intro i
    simpa [aC] using
      (IsAlgebraic.algHom (K.val.restrictScalars ℚ)
        (IsAlgebraic.of_finite (R := ℚ) (A i)))
  have hBAlg : ∀ i, IsAlgebraic ℚ (bC i) := by
    intro i
    simpa [bC] using
      (IsAlgebraic.algHom (K.val.restrictScalars ℚ)
        (IsAlgebraic.of_finite (R := ℚ) (B i)))
  obtain ⟨d, C, hd, hC, hAll⟩ :=
    exists_common_denominator_for_algebraic_finite_family_moments
      sC qC aC bC hsAlg hqAlg hAAlg hBAlg
  refine ⟨d, C, hd, hC, ?_⟩
  intro N
  obtain ⟨D, hD, hDpos, hDbound, hclear⟩ := hAll N
  refine ⟨D, hD, hDpos, hDbound, ?_⟩
  intro i m hm
  have hcomplex := hclear i m hm
  have hmoment := polynomialSegmentMomentOverField_map_eq_integral
    K.val.toRingHom (q i) (s i) (A i) (B i) m
  have hmoment' : K.val (polynomialSegmentMomentOverField
      (q i) (s i) (A i) (B i) m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (K.val (B i) - K.val (A i)) *
          (sC i).eval (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) *
          (qC i).eval (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i))) ^ m := by
    simpa [sC, qC] using hmoment
  have hmomentProduct : K.val (polynomialSegmentMomentOverField
      (q i) (s i) (A i) (B i) m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (K.val (B i) - K.val (A i)) *
          ((sC i * qC i ^ m).eval
            (K.val (A i) + (t : ℂ) * (K.val (B i) - K.val (A i)))) := by
    rw [hmoment']
    apply intervalIntegral.integral_congr
    intro t ht
    simp [Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc]
  have hcomplex' : IsIntegral ℤ
      ((D : ℂ) * K.val (polynomialSegmentMomentOverField
        (q i) (s i) (A i) (B i) m)) := by
    rw [hmomentProduct]
    simpa [sC, qC, aC, bC, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc]
      using hcomplex
  exact isIntegral_nat_multiple_of_intermediateField_val K D
    (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m) hcomplex'

#print axioms isIntegral_nat_multiple_of_intermediateField_val
#print axioms integral_intermediateField_family_moments_with_common_denominator
#print axioms intermediateField_family_moment_common_denominator_pos
#print axioms exists_natural_exponential_bound_intermediateField_family_moment_denominator
#print axioms exists_common_denominator_for_finite_dimensional_field_family_moments

end EitIa
