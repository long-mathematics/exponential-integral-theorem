import EitIa.MomentDerivative
import EitIa.ConjugateMoments

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- Repeated differentiation in the complex parameter inserts q^n into the
polynomial amplitude. -/
theorem iteratedDeriv_weightedExpSegment
    (q s : Polynomial ℂ) (A B z : ℂ) (n : ℕ) :
    iteratedDeriv n (fun w => weightedExpSegment q s A B w) z =
      weightedExpSegment q (s * q ^ n) A B z := by
  induction n generalizing z with
  | zero => simp
  | succ n ih =>
      rw [iteratedDeriv_succ]
      have hfun : iteratedDeriv n (fun w => weightedExpSegment q s A B w) =
          fun w => weightedExpSegment q (s * q ^ n) A B w := by
        funext w
        exact ih w
      rw [hfun]
      simpa [pow_succ, mul_assoc] using
        (hasDerivAt_weightedExpSegment q (s * q ^ n) A B z).deriv

/-- At parameter zero, the inserted-amplitude integral is the ordinary
polynomial segment moment. -/
theorem weightedExpSegment_zero_is_polynomial_moment
    (q s : Polynomial ℂ) (A B : ℂ) (n : ℕ) :
    weightedExpSegment q (s * q ^ n) A B 0 =
      ∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
          q.eval (A + (t : ℂ) * (B - A)) ^ n := by
  simp [weightedExpSegment, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc]

/-- The n-th parameter derivative at zero equals the chosen field-valued
moment under K's inclusion into ℂ. No analyticity assumption is used. -/
theorem iteratedDeriv_weightedExpSegment_eq_fieldMoment
    (K : IntermediateField ℚ ℂ)
    (q s : Polynomial ℂ) (A B : ℂ) (n : ℕ)
    (hq : ∀ i, q.coeff i ∈ K) (hs : ∀ i, s.coeff i ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    iteratedDeriv n (fun z => weightedExpSegment q s A B z) 0 =
      K.val (polynomialSegmentMomentOverField
        (polynomialLiftToIntermediateField K q hq)
        (polynomialLiftToIntermediateField K s hs)
        ⟨A, hA⟩ ⟨B, hB⟩ n) := by
  rw [iteratedDeriv_weightedExpSegment, weightedExpSegment_zero_is_polynomial_moment]
  exact (polynomial_segment_moment_field_value_eq_integral
    K q s A B n hq hs hA hB).symm

/-- The normalized n-th derivative is the normalized field-valued moment.
When the integral is viewed through its analytic Taylor series, this is the
corresponding Taylor coefficient; the identity itself only uses iterated
derivatives. -/
theorem normalized_iteratedDeriv_weightedExpSegment_eq_fieldMoment
    (K : IntermediateField ℚ ℂ)
    (q s : Polynomial ℂ) (A B : ℂ) (n : ℕ)
    (hq : ∀ i, q.coeff i ∈ K) (hs : ∀ i, s.coeff i ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    iteratedDeriv n (fun z => weightedExpSegment q s A B z) 0 /
        (Nat.factorial n : ℂ) =
      K.val (polynomialSegmentMomentOverField
        (polynomialLiftToIntermediateField K q hq)
        (polynomialLiftToIntermediateField K s hs)
        ⟨A, hA⟩ ⟨B, hB⟩ n) / (Nat.factorial n : ℂ) := by
  rw [iteratedDeriv_weightedExpSegment_eq_fieldMoment]

#print axioms iteratedDeriv_weightedExpSegment
#print axioms weightedExpSegment_zero_is_polynomial_moment
#print axioms iteratedDeriv_weightedExpSegment_eq_fieldMoment
#print axioms normalized_iteratedDeriv_weightedExpSegment_eq_fieldMoment

end EitIa
