import EitIa.EFunction
import EitIa.ConjugateGrowth

noncomputable section
namespace EitIa

/-- For each member of a finite family, the power series whose n-th
coefficient is its field-valued polynomial segment moment divided by n!. -/
def polynomialSegmentMomentPowerSeries
    {ι : Type*}
    (K : IntermediateField ℚ ℂ)
    (q s : ι → Polynomial K) (A B : ι → K) (i : ι) : PowerSeries K :=
  PowerSeries.mk (fun n =>
    polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n /
      (Nat.factorial n : K))

@[simp]
theorem coeff_polynomialSegmentMomentPowerSeries
    {ι : Type*}
    (K : IntermediateField ℚ ℂ)
    (q s : ι → Polynomial K) (A B : ι → K) (i : ι) (n : ℕ) :
    PowerSeries.coeff n (polynomialSegmentMomentPowerSeries K q s A B i) =
      polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n /
        (Nat.factorial n : K) := by
  simp [polynomialSegmentMomentPowerSeries]

/-- Multiplying coefficient n of the moment series by n! recovers exactly
its field-valued polynomial segment moment. -/
theorem factorialScaledCoeff_polynomialSegmentMomentPowerSeries
    {ι : Type*}
    (K : IntermediateField ℚ ℂ)
    (q s : ι → Polynomial K) (A B : ι → K) (i : ι) (n : ℕ) :
    factorialScaledCoeff (polynomialSegmentMomentPowerSeries K q s A B i) n =
      polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n := by
  unfold factorialScaledCoeff polynomialSegmentMomentPowerSeries
  rw [PowerSeries.coeff_mk]
  let a : K := (Nat.factorial n : K)
  let b : K := polynomialSegmentMomentOverField (q i) (s i) (A i) (B i) n
  have ha : a ≠ 0 := by
    dsimp [a]
    exact_mod_cast Nat.factorial_ne_zero n
  change a * (b / a) = b
  calc
    a * (b / a) = a * (b * a⁻¹) := by rw [div_eq_mul_inv]
    _ = (a * b) * a⁻¹ := by ring
    _ = (a * b) / a := by rw [div_eq_mul_inv]
    _ = b := mul_div_cancel_left₀ b ha

/-- All complex embeddings satisfy one exponential bound for the
factorial-scaled coefficients of the finite family of moment series. This is
the arithmetic conjugate-growth clause only; it asserts neither holonomicity
nor convergence of the power series. -/
theorem exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ C : ℕ, 1 < C ∧
      ∀ (σ : K →ₐ[ℚ] ℂ) (i : ι) (n : ℕ),
        ‖σ (factorialScaledCoeff
          (polynomialSegmentMomentPowerSeries K q s A B i) n)‖ ≤
            (C : ℝ) ^ (n + 1) := by
  obtain ⟨C, hC, hbound⟩ :=
    exists_uniform_nat_exponential_bound_all_number_field_conjugates K q s A B
  refine ⟨C, hC, ?_⟩
  intro σ i n
  rw [factorialScaledCoeff_polynomialSegmentMomentPowerSeries]
  exact hbound σ i n

/-- The conjugate-growth estimate with ring homomorphisms, matching the
embedding parameter used by `IsEFunction`. Every such homomorphism from the
field K is converted to its canonical ℚ-algebra homomorphism. -/
theorem exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries_ringHom
    {ι : Type*} [Fintype ι]
    (K : IntermediateField ℚ ℂ) [FiniteDimensional ℚ K]
    (q s : ι → Polynomial K) (A B : ι → K) :
    ∃ C : ℕ, 1 < C ∧
      ∀ (σ : K →+* ℂ) (i : ι) (n : ℕ),
        ‖σ (factorialScaledCoeff
          (polynomialSegmentMomentPowerSeries K q s A B i) n)‖ ≤
            (C : ℝ) ^ (n + 1) := by
  obtain ⟨C, hC, hbound⟩ :=
    exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries K q s A B
  refine ⟨C, hC, ?_⟩
  intro σ i n
  simpa [ringHomToNumberFieldAlgHom] using
    hbound (ringHomToNumberFieldAlgHom K σ) i n

#print axioms coeff_polynomialSegmentMomentPowerSeries
#print axioms factorialScaledCoeff_polynomialSegmentMomentPowerSeries
#print axioms exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries
#print axioms exists_uniform_exponential_bound_factorialScaledCoeff_momentSeries_ringHom

end EitIa
