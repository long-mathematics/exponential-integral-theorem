import EitIa.Integral

open scoped Interval

noncomputable section
namespace EitIa

/-- The straight-segment, unit-weight specialization of the reduced linear
transfer theorem used in EIT Ia. The finite set indexes distinct algebraic
exponents, and the conclusion asserts both vanishing of the integral function
and vanishing of every coefficient in the finite exponential sum. This is an
external theorem input, kept explicit as a proposition rather than an axiom. -/
def PaperIaSegmentLinearTransfer : Prop :=
  ∀ (q : Polynomial ℂ) (A B ξ : ℂ) (E : Finset ℂ) (b : ℂ → ℂ),
    2 ≤ q.natDegree →
    (∀ n, IsAlgebraic ℚ (q.coeff n)) →
    IsAlgebraic ℚ A → IsAlgebraic ℚ B →
    IsAlgebraic ℚ ξ → ξ ≠ 0 →
    (∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) →
    expInterval q A B ξ + (∑ β ∈ E, b β * Complex.exp (ξ * β)) = 0 →
    (∀ z, expInterval q A B z = 0) ∧ (∀ β ∈ E, b β = 0)

/-- Assuming the reduced EIT Ia transfer input, a polynomial of degree at
least two gives a transcendental exponential integral between distinct
algebraic complex endpoints. The transfer input is applied only to the
contradiction relation consisting of this integral and one constant
exponential term. -/
theorem expInterval_transcendental_of_paperIa
    (htransfer : PaperIaSegmentLinearTransfer)
    (q : Polynomial ℂ) (A B ξ : ℂ)
    (hq : 2 ≤ q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hAB : A ≠ B) :
    Transcendental ℚ (expInterval q A B ξ) := by
  change ¬ IsAlgebraic ℚ (expInterval q A B ξ)
  intro hvalue
  let b : ℂ → ℂ := fun β => if β = 0 then -expInterval q A B ξ else 0
  have hb : ∀ β ∈ ({0} : Finset ℂ),
      IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β) := by
    intro β hβ
    simp only [Finset.mem_singleton] at hβ
    subst β
    constructor
    · exact isAlgebraic_zero
    · simpa [b] using hvalue.neg
  have hrelation :
      expInterval q A B ξ +
        (∑ β ∈ ({0} : Finset ℂ), b β * Complex.exp (ξ * β)) = 0 := by
    simp [b]
  obtain ⟨hzero, _⟩ := htransfer q A B ξ {0} b hq hq_alg hA hB
    hξ hξ0 hb hrelation
  have hzeroAtZero : expInterval q A B 0 = 0 := hzero 0
  rw [expInterval_zero] at hzeroAtZero
  exact hAB (sub_eq_zero.mp hzeroAtZero).symm

/-- The `ξ = 1` instance of `expInterval_transcendental_of_paperIa`. -/
theorem expInterval_one_transcendental_of_paperIa
    (htransfer : PaperIaSegmentLinearTransfer)
    (q : Polynomial ℂ) (A B : ℂ)
    (hq : 2 ≤ q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hAB : A ≠ B) :
    Transcendental ℚ (expInterval q A B 1) := by
  exact expInterval_transcendental_of_paperIa htransfer q A B 1 hq hq_alg hA hB
    isAlgebraic_one one_ne_zero hAB

#print axioms expInterval_transcendental_of_paperIa

end EitIa
