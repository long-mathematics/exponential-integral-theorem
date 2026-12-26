import EitIa.Family

open scoped BigOperators

noncomputable section
namespace EitIa

/-- A finite family of polynomial phases with weighted, finitely supported
boundary data. The weights in each boundary are required to sum to zero
in the admissibility condition. -/
structure CompactBoundaryFamily where
  indices : Finset ℕ
  phase : ℕ → Polynomial ℂ
  amplitude : ℕ → Polynomial ℂ
  outerWeight : ℕ → ℂ
  points : ℕ → Finset ℕ
  point : ℕ → ℕ → ℂ
  boundaryWeight : ℕ → ℕ → ℂ

/-- Algebraicity, degree bounds, and degree-zero boundary conditions. -/
def CompactBoundaryFamily.Admissible (d : CompactBoundaryFamily) : Prop :=
  ∀ j ∈ d.indices,
    2 ≤ (d.phase j).natDegree ∧
    (d.amplitude j).degree ≤ ((d.phase j).natDegree - 2 : ℕ) ∧
    (∀ n, IsAlgebraic ℚ ((d.phase j).coeff n)) ∧
    (∀ n, IsAlgebraic ℚ ((d.amplitude j).coeff n)) ∧
    IsAlgebraic ℚ (d.outerWeight j) ∧
    (∀ e ∈ d.points j,
      IsAlgebraic ℚ (d.point j e) ∧ IsAlgebraic ℚ (d.boundaryWeight j e)) ∧
    (∑ e ∈ d.points j, d.boundaryWeight j e) = 0

/-- Evaluate the boundary by summing primitives based at the origin. -/
def compactBoundaryPeriod (d : CompactBoundaryFamily) (z : ℂ) : ℂ :=
  ∑ j ∈ d.indices, d.outerWeight j *
    ∑ e ∈ d.points j, d.boundaryWeight j e *
      weightedExpSegment (d.phase j) (d.amplitude j) 0 (d.point j e) z

/-- Realize each weighted boundary point by a radial segment. -/
def CompactBoundaryFamily.toSegmentFamily (d : CompactBoundaryFamily) : SegmentFamily where
  indices := d.indices
  phase := d.phase
  amplitude := d.amplitude
  outerWeight := d.outerWeight
  segments := d.points
  start := fun _ _ => 0
  finish := d.point
  segmentWeight := d.boundaryWeight

theorem CompactBoundaryFamily.toSegmentFamily_admissible
    (d : CompactBoundaryFamily) (h : d.Admissible) :
    d.toSegmentFamily.Admissible := by
  intro j hj
  obtain ⟨hq, hs, hqa, hsa, hw, hp, _⟩ := h j hj
  refine ⟨hq, hs, hqa, hsa, hw, ?_⟩
  intro e he
  obtain ⟨he₁, he₂⟩ := hp e he
  exact ⟨by simpa [CompactBoundaryFamily.toSegmentFamily] using
    (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ)), he₁, he₂⟩

theorem CompactBoundaryFamily.segmentPeriod_toSegmentFamily
    (d : CompactBoundaryFamily) (z : ℂ) :
    segmentPeriod d.toSegmentFamily z = compactBoundaryPeriod d z := rfl

/-- A primitive of the entire integrand exists on the complex plane. -/
theorem weightedExp_primitive (q s : Polynomial ℂ) (z : ℂ) :
    ∃ g : ℂ → ℂ, ∀ x, HasDerivAt g
      (s.eval x * Complex.exp (z * q.eval x)) x := by
  have h : Differentiable ℂ
      (fun x : ℂ => s.eval x * Complex.exp (z * q.eval x)) := by fun_prop
  obtain ⟨g, hg⟩ := h.isExactOn_univ
  exact ⟨g, fun x => hg x (Set.mem_univ _)⟩

/-- Evaluation of an oriented segment by any primitive of the integrand. -/
theorem weightedExpSegment_eq_primitive (q s : Polynomial ℂ) (A B z : ℂ)
    (g : ℂ → ℂ)
    (hg : ∀ x, HasDerivAt g (s.eval x * Complex.exp (z * q.eval x)) x) :
    weightedExpSegment q s A B z = g B - g A := by
  have hd (x : ℂ) :
      HasDerivAt (fun w : ℂ => A + w * (B - A)) (B - A) x := by
    simpa using ((hasDerivAt_id x).mul_const (B - A)).const_add A
  have hc : Continuous (fun t : ℝ =>
      (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
        Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))) := by fun_prop
  have hder (t : ℝ) : HasDerivAt
      (fun u : ℝ => g (A + (u : ℂ) * (B - A)))
      ((B - A) * s.eval (A + (t : ℂ) * (B - A)) *
        Complex.exp (z * q.eval (A + (t : ℂ) * (B - A)))) t := by
    have hh := ((hg _).comp (t : ℂ) (hd _)).comp_ofReal
    simpa only [Function.comp_apply, mul_assoc, mul_comm, mul_left_comm] using hh
  unfold weightedExpSegment
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hder t) (hc.intervalIntegrable _ _)]
  simp

/-- A continuously differentiable parametrized piece. Piecewise smooth
chains can be represented by finite sums of such pieces. -/
structure SmoothExpPiece where
  path : ℝ → ℂ
  velocity : ℝ → ℂ
  hasDeriv : ∀ t, HasDerivAt path (velocity t) t
  continuous_velocity : Continuous velocity

/-- Integral over a parametrized piece with its given orientation. -/
def weightedExpPiece (q s : Polynomial ℂ) (p : SmoothExpPiece) (z : ℂ) : ℂ :=
  ∫ t : ℝ in (0 : ℝ)..1,
    p.velocity t * s.eval (p.path t) * Complex.exp (z * q.eval (p.path t))

theorem weightedExpPiece_eq_primitive (q s : Polynomial ℂ)
    (p : SmoothExpPiece) (z : ℂ) (g : ℂ → ℂ)
    (hg : ∀ x, HasDerivAt g (s.eval x * Complex.exp (z * q.eval x)) x) :
    weightedExpPiece q s p z = g (p.path 1) - g (p.path 0) := by
  have hd (t : ℝ) : HasDerivAt (fun u : ℝ => g (p.path u))
      (p.velocity t * s.eval (p.path t) * Complex.exp (z * q.eval (p.path t))) t := by
    have hh := (((hg (p.path t)).hasFDerivAt.restrictScalars ℝ).comp t
      (p.hasDeriv t).hasFDerivAt).hasDerivAt
    simpa [Function.comp_def, mul_assoc, mul_comm, mul_left_comm] using hh
  have hc : Continuous (fun t : ℝ =>
      p.velocity t * s.eval (p.path t) * Complex.exp (z * q.eval (p.path t))) := by
    have hp : Continuous p.path := continuous_iff_continuousAt.mpr
      (fun t => (p.hasDeriv t).continuousAt)
    exact (p.continuous_velocity.mul (s.continuous.comp hp)).mul
      (Complex.continuous_exp.comp ((continuous_const.mul (q.continuous.comp hp))))
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hd t) (hc.intervalIntegrable _ _)

/-- A finite formal sum of continuously differentiable pieces for each phase.
The phase and amplitude are supplied by the boundary family. -/
structure SmoothChain where
  pieces : ℕ → Finset ℕ
  piece : ℕ → ℕ → SmoothExpPiece
  weight : ℕ → ℕ → ℂ

/-- Equality of the weighted endpoint functionals, tested against every
function on the plane. -/
def SmoothChain.BoundaryMatches (c : SmoothChain) (d : CompactBoundaryFamily) : Prop :=
  ∀ j ∈ d.indices, ∀ g : ℂ → ℂ,
    (∑ e ∈ c.pieces j, c.weight j e *
      (g ((c.piece j e).path 1) - g ((c.piece j e).path 0))) =
    ∑ e ∈ d.points j, d.boundaryWeight j e * g (d.point j e)

/-- The period of the finite sum of parametrized pieces. -/
def smoothChainPeriod (d : CompactBoundaryFamily) (c : SmoothChain) (z : ℂ) : ℂ :=
  ∑ j ∈ d.indices, d.outerWeight j *
    ∑ e ∈ c.pieces j, c.weight j e *
      weightedExpPiece (d.phase j) (d.amplitude j) (c.piece j e) z

set_option maxHeartbeats 400000 in
/-- Endpoint equality identifies the smooth-chain and radial-boundary periods. -/
theorem smoothChainPeriod_eq_boundary (d : CompactBoundaryFamily) (c : SmoothChain)
    (hd : d.Admissible) (hc : c.BoundaryMatches d) (z : ℂ) :
    smoothChainPeriod d c z = compactBoundaryPeriod d z := by
  unfold smoothChainPeriod compactBoundaryPeriod
  apply Finset.sum_congr rfl
  intro j hj
  apply congrArg (fun x : ℂ => d.outerWeight j * x)
  obtain ⟨g, hg⟩ := weightedExp_primitive (d.phase j) (d.amplitude j) z
  have hzero := (hd j hj).2.2.2.2.2.2
  calc
    (∑ e ∈ c.pieces j, c.weight j e *
        weightedExpPiece (d.phase j) (d.amplitude j) (c.piece j e) z) =
        ∑ e ∈ c.pieces j, c.weight j e *
          (g ((c.piece j e).path 1) - g ((c.piece j e).path 0)) := by
            apply Finset.sum_congr rfl
            intro e he
            rw [weightedExpPiece_eq_primitive _ _ _ _ g hg]
    _ = ∑ e ∈ d.points j, d.boundaryWeight j e * g (d.point j e) := hc j hj g
    _ = ∑ e ∈ d.points j, d.boundaryWeight j e *
          weightedExpSegment (d.phase j) (d.amplitude j) 0 (d.point j e) z := by
            symm
            simp_rw [weightedExpSegment_eq_primitive _ _ _ _ _ g hg, mul_sub]
            rw [Finset.sum_sub_distrib, ← Finset.sum_mul, hzero, zero_mul, sub_zero]

/-- Conditional transfer for degree-zero algebraic boundaries. -/
theorem compactBoundary_transfer_iff
    (ht : FiniteSegmentTransferStatement)
    (d : CompactBoundaryFamily) (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (hd : d.Admissible) (hξ : IsAlgebraic ℚ ξ) (hξ₀ : ξ ≠ 0)
    (hb : ∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) :
    compactBoundaryPeriod d ξ + exponentialPolynomial E b ξ = 0 ↔
      (∀ z, compactBoundaryPeriod d z = 0) ∧ (∀ β ∈ E, b β = 0) := by
  constructor
  · intro h
    have hs : segmentPeriod d.toSegmentFamily ξ + exponentialPolynomial E b ξ = 0 := h
    obtain ⟨hp, hb'⟩ := ht d.toSegmentFamily E b ξ
      (d.toSegmentFamily_admissible hd) hξ hξ₀ hb hs
    exact ⟨fun z => hp z, hb'⟩
  · rintro ⟨hp, hb'⟩
    have he : exponentialPolynomial E b ξ = 0 := by
      unfold exponentialPolynomial
      apply Finset.sum_eq_zero
      intro β hβ
      simp [hb' β hβ]
    rw [hp ξ, he, add_zero]

/-- Conditional transfer for a smooth chain with the specified algebraic
degree-zero boundary. -/
theorem smoothChain_transfer_iff
    (ht : FiniteSegmentTransferStatement)
    (d : CompactBoundaryFamily) (c : SmoothChain)
    (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (hd : d.Admissible) (hc : c.BoundaryMatches d)
    (hξ : IsAlgebraic ℚ ξ) (hξ₀ : ξ ≠ 0)
    (hb : ∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) :
    smoothChainPeriod d c ξ + exponentialPolynomial E b ξ = 0 ↔
      (∀ z, smoothChainPeriod d c z = 0) ∧ (∀ β ∈ E, b β = 0) := by
  simpa only [smoothChainPeriod_eq_boundary d c hd hc] using
    compactBoundary_transfer_iff ht d E b ξ hd hξ hξ₀ hb

end EitIa
