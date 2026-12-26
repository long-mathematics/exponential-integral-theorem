import EitIa.Integral
import EitIa.LinearFormula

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

/-- The linear Lindemann--Weierstrass consequence used for affine phases:
for distinct algebraic complex phases, the difference of their exponentials
is transcendental. This follows from the linear independence of exponentials
at distinct algebraic complex numbers, after grouping a possible zero phase. -/
def LindemannWeierstrassExpDifference : Prop :=
  ∀ (α β : ℂ), IsAlgebraic ℚ α → IsAlgebraic ℚ β → α ≠ β →
    Transcendental ℚ (Complex.exp β - Complex.exp α)

/-- Under the linear Lindemann--Weierstrass consequence, distinct endpoints
under a nonconstant affine algebraic phase give a transcendental difference
of exponential endpoint values. -/
lemma affineExponentialDifference_transcendental
    (hLW : LindemannWeierstrassExpDifference)
    (a b A B ξ : ℂ)
    (ha : IsAlgebraic ℚ a) (hb : IsAlgebraic ℚ b)
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ)
    (ha0 : a ≠ 0) (hAB : A ≠ B) (hξ0 : ξ ≠ 0) :
    Transcendental ℚ
      (Complex.exp (ξ * (a * B + b)) - Complex.exp (ξ * (a * A + b))) := by
  have hphaseA : IsAlgebraic ℚ (ξ * (a * A + b)) :=
    hξ.mul ((ha.mul hA).add hb)
  have hphaseB : IsAlgebraic ℚ (ξ * (a * B + b)) :=
    hξ.mul ((ha.mul hB).add hb)
  have hphaseNe : ξ * (a * A + b) ≠ ξ * (a * B + b) := by
    intro hEq
    have hzero : ξ * (a * B + b) - ξ * (a * A + b) = 0 :=
      sub_eq_zero.mpr hEq.symm
    have hdiff : ξ * (a * B + b) - ξ * (a * A + b) = ξ * a * (B - A) := by ring
    rw [hdiff] at hzero
    exact (mul_ne_zero (mul_ne_zero hξ0 ha0) (sub_ne_zero.mpr hAB.symm)) hzero
  exact hLW (ξ * (a * A + b)) (ξ * (a * B + b)) hphaseA hphaseB hphaseNe

/-- Algebraic consequence of the affine endpoint formula. The formula is a
separate proved calculus lemma, supplied explicitly here so this implication
can be compiled independently of its implementation. -/
lemma expInterval_linear_transcendental_of_endpoint_formula
    (hLW : LindemannWeierstrassExpDifference)
    (q : Polynomial ℂ) (a b A B ξ : ℂ)
    (ha : IsAlgebraic ℚ a) (hb : IsAlgebraic ℚ b)
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ)
    (ha0 : a ≠ 0) (hAB : A ≠ B) (hξ0 : ξ ≠ 0)
    (hformula : (ξ * a) * expInterval q A B ξ =
      Complex.exp (ξ * (a * B + b)) - Complex.exp (ξ * (a * A + b))) :
    Transcendental ℚ (expInterval q A B ξ) := by
  have hnumTrans := affineExponentialDifference_transcendental
    hLW a b A B ξ ha hb hA hB hξ ha0 hAB hξ0
  change ¬ IsAlgebraic ℚ (expInterval q A B ξ)
  intro hvalue
  have hscaleAlg : IsAlgebraic ℚ ((ξ * a) * expInterval q A B ξ) :=
    (hξ.mul ha).mul hvalue
  have hnumAlg : IsAlgebraic ℚ
      (Complex.exp (ξ * (a * B + b)) - Complex.exp (ξ * (a * A + b))) := by
    rw [← hformula]
    exact hscaleAlg
  exact hnumTrans hnumAlg

/-- Combine the reduced EIT Ia transfer input for degree at least two with the
linear Lindemann--Weierstrass input for degree one. This proves the conditional
straight-segment result for every nonconstant algebraic complex polynomial. -/
theorem expInterval_transcendental_of_paperIa_and_lindemannWeierstrass
    (htransfer : PaperIaSegmentLinearTransfer)
    (hLW : LindemannWeierstrassExpDifference)
    (q : Polynomial ℂ) (A B ξ : ℂ)
    (hq : 0 < q.natDegree)
    (hq_alg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B)
    (hξ : IsAlgebraic ℚ ξ) (hξ0 : ξ ≠ 0) (hAB : A ≠ B) :
    Transcendental ℚ (expInterval q A B ξ) := by
  by_cases hlinear : q.natDegree = 1
  · obtain ⟨a, ha0, b, hqform⟩ := (Polynomial.natDegree_eq_one).mp hlinear
    have hcoeff1 : q.coeff 1 = a := by
      rw [← hqform]
      simp
    have hcoeff0 : q.coeff 0 = b := by
      rw [← hqform]
      simp
    have ha : IsAlgebraic ℚ a := by
      rw [← hcoeff1]
      exact hq_alg 1
    have hb : IsAlgebraic ℚ b := by
      rw [← hcoeff0]
      exact hq_alg 0
    exact expInterval_linear_transcendental_of_endpoint_formula hLW q a b A B ξ
      ha hb hA hB hξ ha0 hAB hξ0
      (expInterval_affine_formula q a b A B ξ hqform.symm ha0 hAB hξ0)
  · have hq2 : 2 ≤ q.natDegree := by omega
    exact expInterval_transcendental_of_paperIa htransfer q A B ξ hq2 hq_alg
      hA hB hξ hξ0 hAB

#print axioms expInterval_transcendental_of_paperIa
#print axioms affineExponentialDifference_transcendental
#print axioms expInterval_linear_transcendental_of_endpoint_formula
#print axioms expInterval_transcendental_of_paperIa_and_lindemannWeierstrass

end EitIa
