import EitIa.MomentSeriesAnalytic

noncomputable section
namespace EitIa

/-- For a finite family of polynomial segment moment series, the arithmetic,
summability, and analyticity clauses of `IsEFunction` are proved. A member
therefore satisfies the proposed interface if its formal series is holonomic.
This conditional assembly does not establish holonomicity. -/
theorem momentSeries_isEFunction_of_holonomic
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [NumberField K]
    (q s : ι → Polynomial K) (A B : ι → K) (i : ι)
    (hhol : IsHolonomicPowerSeries (polynomialSegmentMomentPowerSeries K q s A B i)) :
    IsEFunction (polynomialSegmentMomentPowerSeries K q s A B i) := by
  obtain ⟨d, C, hd, hC, hGrowth, hDen⟩ :=
    exists_arithmetic_bounds_for_finite_family_moment_series K q s A B
  refine ⟨hhol, C, hC, ?_, ?_, ?_, ?_⟩
  · intro σ n
    exact hGrowth σ i n
  · intro N
    obtain ⟨D, hD, hDpos, hDbound, hDclear⟩ := hDen N
    refine ⟨D, hDpos, ?_, ?_⟩
    · exact_mod_cast hDbound
    · intro n hn
      exact hDclear i n hn
  · intro σ z
    exact summable_polynomialSegmentMomentPowerSeries K q s A B σ i z
  · intro σ z
    exact analyticAt_eFunctionValue_polynomialSegmentMomentPowerSeries K q s A B σ i z

#print axioms momentSeries_isEFunction_of_holonomic

end EitIa
