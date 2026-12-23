import EitIa.IteratedMoments
import Mathlib.Analysis.Complex.CauchyIntegral

noncomputable section
namespace EitIa

/-- The weighted exponential segment is entire. The parameter derivative was
proved under the integral in `MomentDerivative`. -/
theorem analyticAt_weightedExpSegment
    (q s : Polynomial ℂ) (A B z : ℂ) :
    AnalyticAt ℂ (fun w => weightedExpSegment q s A B w) z := by
  have hd : Differentiable ℂ (fun w => weightedExpSegment q s A B w) := by
    intro w
    exact (hasDerivAt_weightedExpSegment q s A B w).differentiableAt
  have ha : AnalyticOnNhd ℂ (fun w => weightedExpSegment q s A B w) Set.univ :=
    Complex.analyticOnNhd_univ_iff_differentiable.mpr hd
  exact ha z (by simp)

/-- The local Taylor expansion at zero has coefficient n equal to the image
of the field-valued polynomial segment moment divided by n!. No E-function
assumption is used. `HasFPowerSeriesAt` asserts convergence on some positive
radius around zero; this theorem makes no global radius claim. -/
theorem weightedExpSegment_hasFPowerSeriesAt_fieldMoments
    (K : IntermediateField ℚ ℂ)
    (q s : Polynomial ℂ) (A B : ℂ)
    (hq : ∀ i, q.coeff i ∈ K) (hs : ∀ i, s.coeff i ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    HasFPowerSeriesAt (fun z => weightedExpSegment q s A B z)
      (FormalMultilinearSeries.ofScalars ℂ (fun n =>
        K.val (polynomialSegmentMomentOverField
          (polynomialLiftToIntermediateField K q hq)
          (polynomialLiftToIntermediateField K s hs)
          ⟨A, hA⟩ ⟨B, hB⟩ n) / (Nat.factorial n : ℂ))) 0 := by
  have hcoeff (n : ℕ) :
      iteratedDeriv n (fun z => weightedExpSegment q s A B z) 0 /
          (Nat.factorial n : ℂ) =
        K.val (polynomialSegmentMomentOverField
          (polynomialLiftToIntermediateField K q hq)
          (polynomialLiftToIntermediateField K s hs)
          ⟨A, hA⟩ ⟨B, hB⟩ n) / (Nat.factorial n : ℂ) :=
    normalized_iteratedDeriv_weightedExpSegment_eq_fieldMoment
      K q s A B n hq hs hA hB
  have hseries :
      FormalMultilinearSeries.ofScalars ℂ
          (fun n => iteratedDeriv n (fun z => weightedExpSegment q s A B z) 0 /
            (Nat.factorial n : ℂ)) =
        FormalMultilinearSeries.ofScalars ℂ (fun n =>
          K.val (polynomialSegmentMomentOverField
            (polynomialLiftToIntermediateField K q hq)
            (polynomialLiftToIntermediateField K s hs)
            ⟨A, hA⟩ ⟨B, hB⟩ n) / (Nat.factorial n : ℂ)) := by
    congr 1
    funext n
    exact hcoeff n
  rw [← hseries]
  exact (analyticAt_weightedExpSegment q s A B 0).hasFPowerSeriesAt

#print axioms analyticAt_weightedExpSegment
#print axioms weightedExpSegment_hasFPowerSeriesAt_fieldMoments

end EitIa
