import EitIa.ConjugateMoments
import EitIa.FamilyGrowth

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- The embeddings of a finite-dimensional intermediate field form a finite
family. A power basis identifies them with roots of one fixed polynomial. -/
@[instance_reducible]
noncomputable def finite_number_field_embedding_fintype
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K] :
    Fintype (K →ₐ[ℚ] ℂ) := by
  letI : Algebra.IsSeparable ℚ K := inferInstance
  exact PowerBasis.AlgHom.fintype (Field.powerBasisOfFiniteOfSeparable ℚ K)

/-- Every unital ring hom from an intermediate number field to ℂ canonically
respects the ℚ-algebra structures. -/
def ringHomToNumberFieldAlgHom
    (K : IntermediateField ℚ ℂ) (f : K →+* ℂ) : K →ₐ[ℚ] ℂ where
  toRingHom := f
  commutes' := by
    intro r
    simpa using map_ratCast f r

/-- The ring homomorphisms of a finite-dimensional intermediate field into ℂ
form a finite type as well. -/
@[instance_reducible]
noncomputable def finite_number_field_ringHom_fintype
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K] :
    Fintype (K →+* ℂ) := by
  letI : Fintype (K →ₐ[ℚ] ℂ) := finite_number_field_embedding_fintype K
  exact Fintype.ofInjective (ringHomToNumberFieldAlgHom K) (by
    intro f g h
    apply RingHom.ext
    intro x
    have hx := congrArg (fun φ : K →ₐ[ℚ] ℂ => φ x) h
    exact hx)

/-- For a finite family over a finite-dimensional intermediate field, one
constant bounds all embedded polynomial segment moments, uniformly over every
ℚ-embedding into ℂ and every moment order. The equality between each embedded
field-valued moment and its complex segment integral comes from the primitive
identity in `ConjugateMoments`. -/
theorem exists_uniform_exponential_bound_all_number_field_conjugates
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ C : ℝ, 1 ≤ C ∧
      ∀ (σ : K →ₐ[ℚ] ℂ) (i : ι) (m : ℕ),
        ‖σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m)‖ ≤
          C ^ (m + 1) := by
  classical
  letI : Fintype (K →ₐ[ℚ] ℂ) := finite_number_field_embedding_fintype K
  let qEmb : (K →ₐ[ℚ] ℂ) × ι → Polynomial ℂ :=
    fun ij => (q ij.2).map ij.1.toRingHom
  let sEmb : (K →ₐ[ℚ] ℂ) × ι → Polynomial ℂ :=
    fun ij => (s ij.2).map ij.1.toRingHom
  let aEmb : (K →ₐ[ℚ] ℂ) × ι → ℂ := fun ij => ij.1 (A ij.2)
  let bEmb : (K →ₐ[ℚ] ℂ) × ι → ℂ := fun ij => ij.1 (B ij.2)
  obtain ⟨C, hC, hgrowth⟩ :=
    exists_uniform_exponential_bound_polynomial_segment_moments qEmb sEmb aEmb bEmb
  refine ⟨C, hC, ?_⟩
  intro σ i m
  have hEq := polynomialSegmentMomentOverField_map_eq_integral
    σ.toRingHom (q i) (s i) (A i) (B i) m
  change ‖σ.toRingHom
    (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m)‖ ≤ C ^ (m + 1)
  rw [hEq]
  simpa [qEmb, sEmb, aEmb, bEmb] using hgrowth (σ, i) m

/-- The same uniform estimate stated for arbitrary unital ring homomorphisms
`K →+* ℂ`; the `ℚ`-algebra structure is automatic for field homomorphisms. -/
theorem exists_uniform_exponential_bound_all_number_field_ring_embeddings
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ C : ℝ, 1 ≤ C ∧
      ∀ (σ : K →+* ℂ) (i : ι) (m : ℕ),
        ‖σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m)‖ ≤
          C ^ (m + 1) := by
  obtain ⟨C, hC, hbound⟩ :=
    exists_uniform_exponential_bound_all_number_field_conjugates K q s A B
  refine ⟨C, hC, ?_⟩
  intro σ i m
  simpa [ringHomToNumberFieldAlgHom] using
    hbound (ringHomToNumberFieldAlgHom K σ) i m

/-- A natural base greater than one can replace the real base in the uniform
conjugate estimate. This is often convenient when applying the estimate to
definitions whose growth parameter is a natural number. -/
theorem exists_uniform_nat_exponential_bound_all_number_field_conjugates
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ C : ℕ, 1 < C ∧
      ∀ (σ : K →ₐ[ℚ] ℂ) (i : ι) (m : ℕ),
        ‖σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m)‖ ≤
          (C : ℝ) ^ (m + 1) := by
  obtain ⟨R, hR, hbound⟩ :=
    exists_uniform_exponential_bound_all_number_field_conjugates K q s A B
  obtain ⟨C, hRC⟩ : ∃ C : ℕ, R < (C : ℝ) := exists_nat_gt R
  refine ⟨C, ?_, ?_⟩
  · have h1C : (1 : ℝ) < (C : ℝ) := lt_of_le_of_lt hR hRC
    exact_mod_cast h1C
  · intro σ i m
    calc
      ‖σ (polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) m)‖ ≤
          R ^ (m + 1) := hbound σ i m
      _ ≤ (C : ℝ) ^ (m + 1) := by
        gcongr

/-- Version for a finite family originally presented over ℂ, assuming all
coefficients and endpoints are contained in the chosen number field. -/
theorem exists_uniform_exponential_bound_all_number_field_conjugates_of_complex_family
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial ℂ) (A B : ι → ℂ)
    (hq : ∀ i n, (q i).coeff n ∈ K)
    (hs : ∀ i n, (s i).coeff n ∈ K)
    (hA : ∀ i, A i ∈ K) (hB : ∀ i, B i ∈ K) :
    ∃ C : ℝ, 1 ≤ C ∧
      ∀ (σ : K →ₐ[ℚ] ℂ) (i : ι) (m : ℕ),
        ‖σ (polynomialSegmentMomentOverField
          (polynomialLiftToIntermediateField K (q i) (hq i))
          (polynomialLiftToIntermediateField K (s i) (hs i))
          ⟨A i, hA i⟩ ⟨B i, hB i⟩ m)‖ ≤ C ^ (m + 1) := by
  let qK : ι → Polynomial K := fun i =>
    polynomialLiftToIntermediateField K (q i) (hq i)
  let sK : ι → Polynomial K := fun i =>
    polynomialLiftToIntermediateField K (s i) (hs i)
  let aK : ι → K := fun i => ⟨A i, hA i⟩
  let bK : ι → K := fun i => ⟨B i, hB i⟩
  simpa [qK, sK, aK, bK] using
    (exists_uniform_exponential_bound_all_number_field_conjugates K qK sK aK bK)

/-- Natural-base version of the complex-family conjugate estimate. The
coefficient and endpoint membership hypotheses construct the field-valued
family; this theorem only supplies the uniform growth bound. -/
theorem exists_uniform_nat_exponential_bound_all_number_field_conjugates_of_complex_family
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial ℂ) (A B : ι → ℂ)
    (hq : ∀ i n, (q i).coeff n ∈ K)
    (hs : ∀ i n, (s i).coeff n ∈ K)
    (hA : ∀ i, A i ∈ K) (hB : ∀ i, B i ∈ K) :
    ∃ C : ℕ, 1 < C ∧
      ∀ (σ : K →ₐ[ℚ] ℂ) (i : ι) (m : ℕ),
        ‖σ (polynomialSegmentMomentOverField
          (polynomialLiftToIntermediateField K (q i) (hq i))
          (polynomialLiftToIntermediateField K (s i) (hs i))
          ⟨A i, hA i⟩ ⟨B i, hB i⟩ m)‖ ≤ (C : ℝ) ^ (m + 1) := by
  obtain ⟨C, hC, hbound⟩ :=
    exists_uniform_exponential_bound_all_number_field_conjugates_of_complex_family
      K q s A B hq hs hA hB
  obtain ⟨D, hCD⟩ : ∃ D : ℕ, C < (D : ℝ) := exists_nat_gt C
  refine ⟨D, ?_, ?_⟩
  · have h1D : (1 : ℝ) < (D : ℝ) := lt_of_le_of_lt hC hCD
    exact_mod_cast h1D
  · intro σ i m
    calc
      ‖σ (polynomialSegmentMomentOverField
          (polynomialLiftToIntermediateField K (q i) (hq i))
          (polynomialLiftToIntermediateField K (s i) (hs i))
          ⟨A i, hA i⟩ ⟨B i, hB i⟩ m)‖ ≤ (C : ℝ) ^ (m + 1) := hbound σ i m
      _ ≤ (D : ℝ) ^ (m + 1) := by
        gcongr

#print axioms exists_uniform_exponential_bound_all_number_field_conjugates
#print axioms exists_uniform_exponential_bound_all_number_field_ring_embeddings
#print axioms exists_uniform_exponential_bound_all_number_field_conjugates_of_complex_family
#print axioms exists_uniform_nat_exponential_bound_all_number_field_conjugates
#print axioms exists_uniform_nat_exponential_bound_all_number_field_conjugates_of_complex_family
end EitIa
