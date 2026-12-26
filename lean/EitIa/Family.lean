import EitIa.Integral

open scoped Interval BigOperators

noncomputable section
namespace EitIa

/-- Polynomial-amplitude exponential integral over the oriented straight
segment from `A` to `B`. -/
def weightedExpSegment (q s : Polynomial ℂ) (A B z : ℂ) : ℂ :=
  ∫ t : ℝ in (0 : ℝ)..1,
    (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
      Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))

/-- The unit-amplitude specialization agrees with the earlier interval API. -/
theorem weightedExpSegment_one (q : Polynomial ℂ) (A B z : ℂ) :
    weightedExpSegment q 1 A B z = expInterval q A B z := by
  simp [weightedExpSegment, expInterval]

/-- A finite family of phases with finite, algebraically weighted segment
chains. Each chain may have a different finite set of segments. -/
structure SegmentFamily where
  indices : Finset ℕ
  phase : ℕ → Polynomial ℂ
  amplitude : ℕ → Polynomial ℂ
  outerWeight : ℕ → ℂ
  segments : ℕ → Finset ℕ
  start : ℕ → ℕ → ℂ
  finish : ℕ → ℕ → ℂ
  segmentWeight : ℕ → ℕ → ℂ

/-- The compact-period term `F` for finite segment chains. -/
def segmentPeriod (d : SegmentFamily) (z : ℂ) : ℂ :=
  ∑ j ∈ d.indices, d.outerWeight j *
    ∑ e ∈ d.segments j, d.segmentWeight j e *
      weightedExpSegment (d.phase j) (d.amplitude j) (d.start j e) (d.finish j e) z

/-- Algebraicity and degree hypotheses on the finite family. -/
def SegmentFamily.Admissible (d : SegmentFamily) : Prop :=
  ∀ j ∈ d.indices,
    2 ≤ (d.phase j).natDegree ∧
    (d.amplitude j).degree ≤ ((d.phase j).natDegree - 2 : ℕ) ∧
    (∀ n, IsAlgebraic ℚ ((d.phase j).coeff n)) ∧
    (∀ n, IsAlgebraic ℚ ((d.amplitude j).coeff n)) ∧
    IsAlgebraic ℚ (d.outerWeight j) ∧
    (∀ e ∈ d.segments j,
      IsAlgebraic ℚ (d.start j e) ∧ IsAlgebraic ℚ (d.finish j e) ∧
        IsAlgebraic ℚ (d.segmentWeight j e))

/-- Finite exponential polynomial. A finset of frequencies represents
pairwise distinct exponents without imposing distinctness separately. -/
def exponentialPolynomial (E : Finset ℂ) (b : ℂ → ℂ) (z : ℂ) : ℂ :=
  ∑ β ∈ E, b β * Complex.exp (β * z)

/-- The intended finite-segment specialization of the transfer theorem.
This is a statement being formalized, not an assumed theorem or an axiom. -/
def FiniteSegmentTransferStatement : Prop :=
  ∀ (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ),
    d.Admissible → IsAlgebraic ℚ ξ → ξ ≠ 0 →
    (∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) →
    segmentPeriod d ξ + exponentialPolynomial E b ξ = 0 →
      (∀ z, segmentPeriod d z = 0) ∧ (∀ β ∈ E, b β = 0)

#print axioms weightedExpSegment_one
end EitIa
