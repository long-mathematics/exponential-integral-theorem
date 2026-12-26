import EitIa.SeriesInputs
import EitIa.Infinity
import EitIa.EdgeElimination
import EitIa.PoleExpansion
import EitIa.CompactChains
import EitIa.AffineTransfer

noncomputable section
namespace EitIa

/-- André–Chudnovsky–Katz in the Borel coordinates used in Ia. Includes
the standard passage from an E-sequence to a G-series and change of variable. -/
def RegularSingularityInput : Prop :=
  ∀ v, ESequence v → RegularEquation DInf tInf (borelInf v)

/-- Common-tree representation and normalized Cauchy jump, applied only
to the integral term. No parameter, relation, quotient or annihilator occurs. -/
def CommonTreeInput : Prop :=
  ∀ d : SegmentFamily, d.Admissible →
    ∃ (edges : Finset ℕ) (f : ℕ → ℂ → ℂ),
      (∀ z, segmentPeriod d z = ∑ e ∈ edges, f e z) ∧
      ∀ e ∈ edges, EdgeRepresentation DInf tInf (borelInf (periodCoeffs d)) (f e)

/-- The assumptions for the conditional proof, stated independently of the
numerical relation. In particular none assumes transfer. -/
structure IaInputs : Prop where
  moments : MomentInput
  division : DivisionInput
  regular : RegularSingularityInput
  tree : CommonTreeInput
  projective : ProjectiveInput

theorem borel_total (d : SegmentFamily) (E : Finset ℂ) (b : ℂ → ℂ) :
    borelInf (totalCoeffs d E b) =
      borelInf (periodCoeffs d) + poleSum tInf E b := by
  unfold poleSum
  rw [← borelInf_poly]
  have h : formalBorel (totalCoeffs d E b) = formalBorel (periodCoeffs d) +
      formalBorel (fun n => ∑ β ∈ E, b β * β^n) := by
    ext n
    rw [map_add, coeff_formalBorel, coeff_formalBorel, coeff_formalBorel]
    split <;> simp [totalCoeffs]
  unfold borelInf
  rw [h, PowerSeries.coe_add]

/-- After the edge terms vanish, expand the same rational function in
t - β. No genericity condition on β relative to the tree is needed. -/
theorem coefficients_vanish {H : Germ} {ξ : ℂ} (hξ : ξ ≠ 0)
    (E : Finset ℂ) (b : ℂ → ℂ) (hL : RegularEquation DInf tInf H)
    (hode : DInf H + algebraMap ℂ Germ ξ * H = -poleSum tInf E b) :
    ∀ β ∈ E, b β = 0 := by
  intro β hβ
  let u := algebraMap ℂ Germ β + HahnSeries.single (1 : ℤ) (1 : ℂ)
  let J := rationalTransport DInf tInf DInf_tInf germD u (germD_at β)
  have hr : J.rel (poleSum tInf E b) (poleSum u E b) := by
    unfold poleSum
    apply J.sum
    intro γ _
    exact same_fraction_pole DInf DInf_tInf germD (germD_at β) (b γ) γ
  obtain ⟨h, _, heq⟩ := J.solve hξ hL hode hr
  obtain ⟨R, hR, ho⟩ := pole_expansion E b β hβ
  apply LaurentSeries.simple_pole_coefficient_eq_zero_of_regular_remainder
    h (poleSum u E b) R ξ (b β) _ hR ho
  change LaurentSeries.derivative ℂ h + ξ • h = -poleSum u E b
  rw [← HahnSeries.C_mul_eq_smul]
  rw [LaurentSeries.algebraMap_apply] at heq
  exact heq

/-- Paper Ia's forward implication for finite segment families. -/
theorem segment_transfer (inputs : IaInputs) : FiniteSegmentTransferStatement := by
  intro d E b ξ ha hξ hξ0 hb hz
  obtain ⟨v, hv, hcoef⟩ :=
    divide_relation inputs.moments inputs.division d E b ξ ha hξ hξ0 hb hz
  have hL := inputs.regular v hv
  have hode := borelInf_ode v ξ
  rw [← hcoef, borel_total] at hode
  obtain ⟨edges, f, hf, hj⟩ := inputs.tree d ha
  have hF : ∀ z, segmentPeriod d z = 0 := by
    intro z
    rw [hf]
    exact Finset.sum_eq_zero fun e he =>
      edge_vanishes inputs.projective DInf_tInf hξ0 E b hL hode (hj e he) z
  refine ⟨hF, coefficients_vanish hξ0 E b hL ?_⟩
  have hzero : periodCoeffs d = fun _ => 0 := by
    funext n
    unfold periodCoeffs
    rw [show segmentPeriod d = 0 from funext hF]
    simp
  have hB : borelInf (periodCoeffs d) = 0 := by
    have h : formalBorel (periodCoeffs d) = 0 := by
      ext n
      simp [hzero]
    simp [borelInf, h]
  rwa [hB, zero_add] at hode

/-- The conditional transfer theorem for finite chains of C¹ pieces with
degree-zero algebraic boundary. The frequency set can be empty. -/
theorem paperIa_transfer (inputs : IaInputs)
    (d : CompactBoundaryFamily) (c : SmoothChain)
    (E : Finset ℂ) (b : ℂ → ℂ) (ξ : ℂ)
    (hd : d.Admissible) (hc : c.BoundaryMatches d)
    (hξ : IsAlgebraic ℚ ξ) (hξ₀ : ξ ≠ 0)
    (hb : ∀ β ∈ E, IsAlgebraic ℚ β ∧ IsAlgebraic ℚ (b β)) :
    smoothChainPeriod d c ξ + exponentialPolynomial E b ξ = 0 ↔
      (∀ z, smoothChainPeriod d c z = 0) ∧ (∀ β ∈ E, b β = 0) :=
  smoothChain_transfer_iff (segment_transfer inputs) d c E b ξ hd hc hξ hξ₀ hb

/-- The interval consequence for every nonconstant phase, including degree one. -/
theorem paperIa_transcendental (inputs : IaInputs)
    (q : Polynomial ℂ) (A B ξ : ℂ) (hq : 0 < q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0) (hAB : A ≠ B) :
    Transcendental ℚ (expInterval q A B ξ) :=
  expInterval_transcendental_of_transfer (segment_transfer inputs)
    q A B ξ hq hq_alg hA hB hξ hξ0 hAB

end EitIa
