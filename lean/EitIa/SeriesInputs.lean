import EitIa.EFunction
import EitIa.Family
import EitIa.Borel

noncomputable section
namespace EitIa

/-- An E-function's factorial-scaled coefficient sequence, with no choice
of a common number field imposed on a function and its quotient. -/
def ESequence (u : ℕ → ℂ) : Prop :=
  ∃ (K : Type) (_ : Field K) (_ : NumberField K) (f : PowerSeries K)
    (σ : K →+* ℂ), IsEFunction f ∧ ∀ n, σ (factorialScaledCoeff f n) = u n

def expSeriesValue (u : ℕ → ℂ) (z : ℂ) : ℂ :=
  ∑' n, (u n / (n.factorial : ℂ)) * z ^ n

def periodCoeffs (d : SegmentFamily) (n : ℕ) : ℂ :=
  iteratedDeriv n (segmentPeriod d) 0

def totalCoeffs (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) (n : ℕ) : ℂ :=
  periodCoeffs d n + ∑ β ∈ E, b β * β^n

/-- Paper I, Proposition 2.2, in the finite-sum form with the Taylor
identification and elementary exponential terms included. -/
def MomentInput : Prop :=
  ∀ (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ),
    d.Admissible → (∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) →
    ESequence (totalCoeffs d E b) ∧
    ∀ z, expSeriesValue (totalCoeffs d E b) z =
      segmentPeriod d z + exponentialPolynomial E b z

/-- Beukers, Proposition 4.1, in factorial-scaled coordinates. -/
def DivisionInput : Prop :=
  ∀ (u : ℕ → ℂ) (ξ : ℂ), ESequence u → IsAlgebraic ℚ ξ → ξ ≠ 0 →
    expSeriesValue u ξ = 0 →
    ∃ v, ESequence v ∧ ∀ n, u n = expMulCoeff v n - ξ * v n

theorem divide_relation (hm : MomentInput) (hd : DivisionInput)
    (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (ha : d.Admissible) (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0)
    (hb : ∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β))
    (hz : segmentPeriod d ξ + exponentialPolynomial E b ξ = 0) :
    ∃ v, ESequence v ∧ totalCoeffs d E b = fun n => expMulCoeff v n - ξ * v n := by
  obtain ⟨hu, he⟩ := hm d E b ha hb
  obtain ⟨v, hv, hv'⟩ := hd _ ξ hu hξ hξ0 ((he ξ).trans hz)
  exact ⟨v, hv, funext hv'⟩

end EitIa
