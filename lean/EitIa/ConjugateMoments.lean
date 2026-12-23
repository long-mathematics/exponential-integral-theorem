import EitIa.MomentNumberField

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- The termwise polynomial expression using division by `n + 1`. Its role as
a primitive is used here only after mapping to characteristic-zero `ℂ`. -/
def polynomialPrimitiveOverField {K : Type*} [Field K] (p : Polynomial K) : Polynomial K :=
  p.sum fun n a => Polynomial.monomial (n + 1) (a / (n + 1 : K))

/-- A ring embedding commutes with the explicit polynomial primitive. The
injectivity hypothesis ensures that coefficient support is preserved. -/
theorem polynomialPrimitiveOverField_map
    {K : Type*} [Field K] (σ : K →+* ℂ) (hσ : Function.Injective σ)
    (p : Polynomial K) :
    (polynomialPrimitiveOverField p).map σ =
      polynomialPrimitive (p.map σ) := by
  classical
  unfold polynomialPrimitiveOverField polynomialPrimitive
  rw [Polynomial.sum_def, Polynomial.map_sum, Polynomial.sum_def,
    Polynomial.support_map_of_injective p hσ]
  simp only [Polynomial.map_monomial, Polynomial.coeff_map]
  congr 1
  ext n
  simp [map_div₀]


/-- A polynomial whose coefficients are known to lie in an intermediate field,
viewed as a polynomial over that field. -/
def polynomialLiftToIntermediateField
    (K : IntermediateField ℚ ℂ) (p : Polynomial ℂ)
    (hp : ∀ n, p.coeff n ∈ K) : Polynomial K :=
  ∑ n ∈ p.support, Polynomial.monomial n ⟨p.coeff n, hp n⟩

theorem polynomial_map_liftToIntermediateField
    (K : IntermediateField ℚ ℂ) (p : Polynomial ℂ)
    (hp : ∀ n, p.coeff n ∈ K) :
    (polynomialLiftToIntermediateField K p hp).map K.val.toRingHom = p := by
  classical
  unfold polynomialLiftToIntermediateField
  rw [Polynomial.map_sum]
  simp only [Polynomial.map_monomial]
  exact p.as_sum_support.symm

/-- The field-valued moment is the primitive endpoint difference. This is an
algebraic definition; its complex integral representation is proved below. -/
def polynomialSegmentMomentOverField {K : Type*} [Field K]
    (q s : Polynomial K) (A B : K) (m : ℕ) : K :=
  let p := s * q ^ m
  (polynomialPrimitiveOverField p).eval B - (polynomialPrimitiveOverField p).eval A

theorem polynomialSegmentMomentOverField_map_eq_integral
    {K : Type*} [Field K] (σ : K →+* ℂ)
    (q s : Polynomial K) (A B : K) (m : ℕ) :
    σ (polynomialSegmentMomentOverField q s A B m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (σ B - σ A) * (s.map σ).eval (σ A + (t : ℂ) * (σ B - σ A)) *
          (q.map σ).eval (σ A + (t : ℂ) * (σ B - σ A)) ^ m := by
  classical
  let p : Polynomial K := s * q ^ m
  let pσ : Polynomial ℂ := (s.map σ) * (q.map σ) ^ m
  have hσ : Function.Injective σ := RingHom.injective σ
  calc
    σ (polynomialSegmentMomentOverField q s A B m) =
        (polynomialPrimitive pσ).eval (σ B) -
          (polynomialPrimitive pσ).eval (σ A) := by
      change σ ((polynomialPrimitiveOverField p).eval B -
          (polynomialPrimitiveOverField p).eval A) = _
      rw [map_sub, ← Polynomial.eval_map_apply σ B, ← Polynomial.eval_map_apply σ A]
      rw [polynomialPrimitiveOverField_map σ hσ p]
      simp [p, pσ, Polynomial.map_mul, Polynomial.map_pow]
    _ = ∫ t : ℝ in (0 : ℝ)..1,
        (σ B - σ A) * (s.map σ).eval (σ A + (t : ℂ) * (σ B - σ A)) *
          (q.map σ).eval (σ A + (t : ℂ) * (σ B - σ A)) ^ m := by
      symm
      simpa [pσ, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc] using
        (polynomial_segment_integral_eq_primitive pσ (σ A) (σ B))

/-- For polynomials originally presented over ℂ with coefficients in K, the
field-valued moment embeds to the segment integral formed from the coefficient-
wise images under any field embedding `σ : K →+* ℂ`. No commutation of `σ`
with integration is assumed; the equality follows from the explicit primitive. -/
theorem polynomial_segment_moment_lift_embedding_eq_integral
    (K : IntermediateField ℚ ℂ) (σ : K →+* ℂ)
    (q s : Polynomial ℂ) (A B : ℂ) (m : ℕ)
    (hq : ∀ n, q.coeff n ∈ K) (hs : ∀ n, s.coeff n ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    σ (polynomialSegmentMomentOverField
      (polynomialLiftToIntermediateField K q hq)
      (polynomialLiftToIntermediateField K s hs)
      ⟨A, hA⟩ ⟨B, hB⟩ m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (σ ⟨B, hB⟩ - σ ⟨A, hA⟩) *
          ((polynomialLiftToIntermediateField K s hs).map σ).eval
            (σ ⟨A, hA⟩ + (t : ℂ) * (σ ⟨B, hB⟩ - σ ⟨A, hA⟩)) *
          ((polynomialLiftToIntermediateField K q hq).map σ).eval
            (σ ⟨A, hA⟩ + (t : ℂ) * (σ ⟨B, hB⟩ - σ ⟨A, hA⟩)) ^ m := by
  exact polynomialSegmentMomentOverField_map_eq_integral σ
    (polynomialLiftToIntermediateField K q hq)
    (polynomialLiftToIntermediateField K s hs)
    ⟨A, hA⟩ ⟨B, hB⟩ m

/-- Coercing the field-valued moment through the intermediate-field
inclusion recovers the original complex segment integral. This explicitly
identifies the algebraic witness with the analytic moment. -/
theorem polynomial_segment_moment_field_value_eq_integral
    (K : IntermediateField ℚ ℂ)
    (q s : Polynomial ℂ) (A B : ℂ) (m : ℕ)
    (hq : ∀ n, q.coeff n ∈ K) (hs : ∀ n, s.coeff n ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    K.val (polynomialSegmentMomentOverField
      (polynomialLiftToIntermediateField K q hq)
      (polynomialLiftToIntermediateField K s hs)
      ⟨A, hA⟩ ⟨B, hB⟩ m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
          q.eval (A + (t : ℂ) * (B - A)) ^ m := by
  have h := polynomial_segment_moment_lift_embedding_eq_integral
    K K.val.toRingHom q s A B m hq hs hA hB
  rw [polynomial_map_liftToIntermediateField K s hs,
    polynomial_map_liftToIntermediateField K q hq] at h
  simpa using h

/-- Any embedding sends the field-valued moment to the integral for the
coefficientwise embedded polynomials and embedded endpoints. -/
theorem polynomial_segment_moment_any_embedding_eq_integral
    (K : IntermediateField ℚ ℂ) (σ : K →+* ℂ)
    (q s : Polynomial ℂ) (A B : ℂ) (m : ℕ)
    (hq : ∀ n, q.coeff n ∈ K) (hs : ∀ n, s.coeff n ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    σ (polynomialSegmentMomentOverField
      (polynomialLiftToIntermediateField K q hq)
      (polynomialLiftToIntermediateField K s hs)
      ⟨A, hA⟩ ⟨B, hB⟩ m) =
      ∫ t : ℝ in (0 : ℝ)..1,
        (σ ⟨B, hB⟩ - σ ⟨A, hA⟩) *
          ((polynomialLiftToIntermediateField K s hs).map σ).eval
            (σ ⟨A, hA⟩ + (t : ℂ) * (σ ⟨B, hB⟩ - σ ⟨A, hA⟩)) *
          ((polynomialLiftToIntermediateField K q hq).map σ).eval
            (σ ⟨A, hA⟩ + (t : ℂ) * (σ ⟨B, hB⟩ - σ ⟨A, hA⟩)) ^ m :=
  polynomial_segment_moment_lift_embedding_eq_integral K σ q s A B m hq hs hA hB

#print axioms polynomialSegmentMomentOverField_map_eq_integral
#print axioms polynomial_segment_moment_lift_embedding_eq_integral
#print axioms polynomial_segment_moment_field_value_eq_integral
#print axioms polynomial_segment_moment_any_embedding_eq_integral

end EitIa
