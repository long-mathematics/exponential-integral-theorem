import EitIa.MomentNumberField

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- A finite family of algebraic polynomial phases, polynomial amplitudes,
and segment endpoints all lie in one finite number field, together with every
polynomial segment moment of every family member. -/
theorem finite_family_polynomial_moments_in_common_number_field
    {ι : Type*} [Fintype ι]
    (q s : ι → Polynomial ℂ) (A B : ι → ℂ)
    (hq : ∀ i n, IsAlgebraic ℚ ((q i).coeff n))
    (hs : ∀ i n, IsAlgebraic ℚ ((s i).coeff n))
    (hA : ∀ i, IsAlgebraic ℚ (A i))
    (hB : ∀ i, IsAlgebraic ℚ (B i)) :
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
      (∀ i n, (q i).coeff n ∈ K) ∧
      (∀ i n, (s i).coeff n ∈ K) ∧
      (∀ i, A i ∈ K) ∧
      (∀ i, B i ∈ K) ∧
      ∀ (i : ι) (m : ℕ),
        (∫ t : ℝ in (0 : ℝ)..1,
          (B i - A i) * (s i).eval (A i + (t : ℂ) * (B i - A i)) *
            (q i).eval (A i + (t : ℂ) * (B i - A i)) ^ m) ∈ K := by
  classical
  let S : Finset ℂ := Finset.univ.biUnion fun i =>
    (((q i).support.image (q i).coeff) ∪ ((s i).support.image (s i).coeff)) ∪
      {A i, B i}
  have hS : ∀ z ∈ S, IsAlgebraic ℚ z := by
    intro z hz
    change z ∈ Finset.univ.biUnion (fun i =>
      (((q i).support.image (q i).coeff) ∪ ((s i).support.image (s i).coeff)) ∪
        {A i, B i}) at hz
    obtain ⟨i, hi, hzi⟩ := Finset.mem_biUnion.mp hz
    rcases Finset.mem_union.mp hzi with hcoeff | hendpoint
    · rcases Finset.mem_union.mp hcoeff with hqcoeff | hscoeff
      · obtain ⟨n, hn, hval⟩ := Finset.mem_image.mp hqcoeff
        rw [← hval]
        exact hq i n
      · obtain ⟨n, hn, hval⟩ := Finset.mem_image.mp hscoeff
        rw [← hval]
        exact hs i n
    · rcases Finset.mem_insert.mp hendpoint with hEqA | hRest
      · rw [hEqA]
        exact hA i
      · have hEqB : z = B i := Finset.mem_singleton.mp hRest
        rw [hEqB]
        exact hB i
  obtain ⟨K, hK, hmem⟩ := finite_algebraic_data_in_number_field S hS
  have hqK : ∀ i n, (q i).coeff n ∈ K := by
    intro i n
    by_cases hn : n ∈ (q i).support
    · apply hmem
      change (q i).coeff n ∈ Finset.univ.biUnion (fun j =>
        (((q j).support.image (q j).coeff) ∪ ((s j).support.image (s j).coeff)) ∪
          {A j, B j})
      refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ?_⟩
      exact Finset.mem_union.mpr (Or.inl
        (Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr ⟨n, hn, rfl⟩))))
    · have hz : (q i).coeff n = 0 := by
        simpa [Polynomial.mem_support_iff] using hn
      rw [hz]
      exact K.zero_mem
  have hsK : ∀ i n, (s i).coeff n ∈ K := by
    intro i n
    by_cases hn : n ∈ (s i).support
    · apply hmem
      change (s i).coeff n ∈ Finset.univ.biUnion (fun j =>
        (((q j).support.image (q j).coeff) ∪ ((s j).support.image (s j).coeff)) ∪
          {A j, B j})
      refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ?_⟩
      exact Finset.mem_union.mpr (Or.inl
        (Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr ⟨n, hn, rfl⟩))))
    · have hz : (s i).coeff n = 0 := by
        simpa [Polynomial.mem_support_iff] using hn
      rw [hz]
      exact K.zero_mem
  have hAK : ∀ i, A i ∈ K := by
    intro i
    apply hmem
    change A i ∈ Finset.univ.biUnion (fun j =>
      (((q j).support.image (q j).coeff) ∪ ((s j).support.image (s j).coeff)) ∪
        {A j, B j})
    refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ?_⟩
    exact Finset.mem_union.mpr (Or.inr (Finset.mem_insert_self _ _))
  have hBK : ∀ i, B i ∈ K := by
    intro i
    apply hmem
    change B i ∈ Finset.univ.biUnion (fun j =>
      (((q j).support.image (q j).coeff) ∪ ((s j).support.image (s j).coeff)) ∪
        {A j, B j})
    refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i, ?_⟩
    exact Finset.mem_union.mpr (Or.inr
      (Finset.mem_insert.mpr (Or.inr (Finset.mem_singleton_self _))))
  have hMoment : ∀ (i : ι) (m : ℕ),
      (∫ t : ℝ in (0 : ℝ)..1,
        (B i - A i) * (s i).eval (A i + (t : ℂ) * (B i - A i)) *
          (q i).eval (A i + (t : ℂ) * (B i - A i)) ^ m) ∈ K := by
    intro i m
    exact polynomial_segment_moment_mem_intermediateField K (q i) (s i) (A i) (B i)
      (hqK i) (hsK i) (hAK i) (hBK i) m
  exact ⟨K, hK, hqK, hsK, hAK, hBK, hMoment⟩

#print axioms finite_family_polynomial_moments_in_common_number_field
end EitIa
