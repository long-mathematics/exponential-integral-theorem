import EitIa.MomentGrowth

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- A finite family of polynomial segments admits one exponential moment bound
uniform over both the segment index and the moment order. -/
theorem exists_uniform_exponential_bound_polynomial_segment_moments
    {ι : Type*} [Fintype ι]
    (q s : ι → Polynomial ℂ) (A B : ι → ℂ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (i : ι) (m : ℕ),
      ‖∫ t : ℝ in (0 : ℝ)..1,
        (B i - A i) * (s i).eval (A i + (t : ℂ) * (B i - A i)) *
          (q i).eval (A i + (t : ℂ) * (B i - A i)) ^ m‖ ≤ C ^ (m + 1) := by
  classical
  let c : ι → ℝ := fun i =>
    Classical.choose
      (exists_exponential_bound_polynomial_segment_moment (q i) (s i) (A i) (B i))
  have hc : ∀ i, 1 ≤ c i ∧ ∀ m : ℕ,
      ‖∫ t : ℝ in (0 : ℝ)..1,
        (B i - A i) * (s i).eval (A i + (t : ℂ) * (B i - A i)) *
          (q i).eval (A i + (t : ℂ) * (B i - A i)) ^ m‖ ≤ (c i) ^ (m + 1) := by
    intro i
    exact Classical.choose_spec
      (exists_exponential_bound_polynomial_segment_moment (q i) (s i) (A i) (B i))
  let C : ℝ := 1 + ∑ i ∈ Finset.univ, c i
  have hc_nonneg (i : ι) : 0 ≤ c i := le_trans zero_le_one (hc i).1
  have hsum_nonneg : 0 ≤ ∑ i ∈ Finset.univ, c i :=
    Finset.sum_nonneg fun i _ => hc_nonneg i
  have hC : 1 ≤ C := by
    dsimp [C]
    linarith
  refine ⟨C, hC, ?_⟩
  intro i m
  have hci_sum : c i ≤ ∑ j ∈ Finset.univ, c j :=
    Finset.single_le_sum (fun j _ => hc_nonneg j) (Finset.mem_univ i)
  have hci_C : c i ≤ C := by
    dsimp [C]
    linarith
  have hpow : (c i) ^ (m + 1) ≤ C ^ (m + 1) :=
    pow_le_pow_left₀ (hc_nonneg i) hci_C _
  exact (hc i).2 m |>.trans hpow

#print axioms exists_uniform_exponential_bound_polynomial_segment_moments
end EitIa
