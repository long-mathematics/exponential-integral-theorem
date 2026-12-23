import Mathlib

noncomputable section
namespace EitIa

/-- The point on the straight segment from `A` to `B` at real parameter `t`. -/
def segmentPoint (A B : ℂ) (t : ℝ) : ℂ := A + (t : ℂ) * (B - A)

/-- Pullback to `[0,1]` of `(g' + z q' g) exp(zq) dx` along the straight
segment from `A` to `B`. -/
def momentIBPIntegrand (q g : Polynomial ℂ) (A B z : ℂ) (t : ℝ) : ℂ :=
  (B - A) * (g.derivative.eval (segmentPoint A B t) +
    z * q.derivative.eval (segmentPoint A B t) * g.eval (segmentPoint A B t)) *
    Complex.exp (z * q.eval (segmentPoint A B t))

/-- The straight-segment integral of the twisted derivative. -/
def momentIBPIntegral (q g : Polynomial ℂ) (A B z : ℂ) : ℂ :=
  ∫ t : ℝ in (0 : ℝ)..1, momentIBPIntegrand q g A B z t

/-- Integration by parts / the fundamental theorem of calculus for polynomial
amplitudes on a straight complex segment. -/
theorem momentIBPIntegral_eq_boundary (q g : Polynomial ℂ) (A B z : ℂ) :
    momentIBPIntegral q g A B z =
      g.eval B * Complex.exp (z * q.eval B) -
        g.eval A * Complex.exp (z * q.eval A) := by
  let F : ℝ → ℂ := fun t =>
    g.eval (segmentPoint A B t) * Complex.exp (z * q.eval (segmentPoint A B t))
  have hFderiv (t : ℝ) : HasDerivAt F (momentIBPIntegrand q g A B z t) t := by
    let x := segmentPoint A B t
    have hx : HasDerivAt (segmentPoint A B) (B - A) t := by
      change HasDerivAt (fun u : ℝ => A + (u : ℂ) * (B - A)) (B - A) t
      convert (((hasDerivAt_id (t : ℂ)).mul_const (B - A)).comp_ofReal).const_add A using 1 <;>
        simp
    have hg : HasDerivAt (fun u : ℝ => g.eval (segmentPoint A B u))
        (g.derivative.eval x * (B - A)) t := by
      exact (g.hasDerivAt x).comp t hx
    have hq : HasDerivAt (fun u : ℝ => q.eval (segmentPoint A B u))
        (q.derivative.eval x * (B - A)) t := by
      exact (q.hasDerivAt x).comp t hx
    have hphase : HasDerivAt (fun u : ℝ => z * q.eval (segmentPoint A B u))
        (z * (q.derivative.eval x * (B - A))) t := by
      exact HasDerivAt.const_mul z hq
    have hexp : HasDerivAt
        (fun u : ℝ => Complex.exp (z * q.eval (segmentPoint A B u)))
        (Complex.exp (z * q.eval x) * (z * (q.derivative.eval x * (B - A)))) t := by
      exact (Complex.hasDerivAt_exp (z * q.eval x)).comp t hphase
    have hprod := hg.mul hexp
    convert hprod using 1
    dsimp [F, momentIBPIntegrand, x]
    ring
  have hcont : Continuous (momentIBPIntegrand q g A B z) := by
    unfold momentIBPIntegrand segmentPoint
    fun_prop
  have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t ht => hFderiv t) (hcont.intervalIntegrable 0 1)
  simpa [momentIBPIntegral, F, segmentPoint] using hFTC

/-- Formal residue at the finite exponent `-1` of a Laurent series. -/
def formalResidue (f : LaurentSeries ℂ) : ℂ := f.coeff (-1)

/-- The residue of a formal derivative vanishes. This is the Laurent-series
coefficient fact used when the paper takes the residue of an exact differential. -/
theorem coeff_negOne_derivative_zero (f : LaurentSeries ℂ) :
    (LaurentSeries.derivative ℂ f).coeff (-1) = 0 := by
  simp [LaurentSeries.derivative, LaurentSeries.hasseDeriv_coeff]

/-- The residue of a formal derivative vanishes. This is the Laurent-series
coefficient fact used when the paper takes the residue of an exact differential. -/
theorem formalResidue_derivative_zero (f : LaurentSeries ℂ) :
    formalResidue (LaurentSeries.derivative ℂ f) = 0 := by
  exact coeff_negOne_derivative_zero f

#print axioms momentIBPIntegral_eq_boundary
#print axioms coeff_negOne_derivative_zero
#print axioms formalResidue_derivative_zero
end EitIa
