import EitIa.EFunction
import Mathlib.Analysis.Calculus.Deriv.Mul

noncomputable section
namespace EitIa

universe u

private theorem eFunctionValue_eq_mul_of_formal_factor
    {K : Type*} [Field K]
    (f g : PowerSeries K) (ξ : K) (σ : K →+* ℂ)
    (hfactor : (PowerSeries.X - PowerSeries.C ξ) * g = f)
    (hfsum : ∀ z : ℂ, Summable (fun n => σ (PowerSeries.coeff n f) * z ^ n))
    (hgsum : ∀ z : ℂ, Summable (fun n => σ (PowerSeries.coeff n g) * z ^ n))
    (z : ℂ) :
    eFunctionValue f σ z = (z - σ ξ) * eFunctionValue g σ z := by
  let α : ℂ := σ ξ
  have hcoeff0 :
      σ (PowerSeries.coeff 0 f) = -α * σ (PowerSeries.coeff 0 g) := by
    have h0 : PowerSeries.coeff 0 f = -ξ * PowerSeries.coeff 0 g := by
      rw [← hfactor, sub_mul, map_sub, PowerSeries.coeff_zero_X_mul,
        PowerSeries.coeff_C_mul]
      simp
    rw [h0, map_mul, map_neg]
  have hcoeffSucc (n : ℕ) :
      σ (PowerSeries.coeff (n + 1) f) =
        σ (PowerSeries.coeff n g) - α * σ (PowerSeries.coeff (n + 1) g) := by
    have hsucc : PowerSeries.coeff (n + 1) f =
        PowerSeries.coeff n g - ξ * PowerSeries.coeff (n + 1) g := by
      rw [← hfactor, sub_mul, map_sub]
      have hX : PowerSeries.coeff (n + 1) (PowerSeries.X * g) =
          PowerSeries.coeff n g := by
        simpa using (PowerSeries.coeff_X_pow_mul' g 1 (n + 1))
      rw [hX, PowerSeries.coeff_C_mul]
    rw [hsucc, map_sub, map_mul]
  let u : ℕ → ℂ := fun n => σ (PowerSeries.coeff n g) * z ^ n
  let v : ℕ → ℂ := fun n => σ (PowerSeries.coeff n f) * z ^ n
  have hu : Summable u := by
    simpa [u] using hgsum z
  have hv : Summable v := by
    simpa [v] using hfsum z
  have hutail : Summable (fun n => u (n + 1)) :=
    (summable_nat_add_iff 1).2 hu
  have hterm (n : ℕ) : v (n + 1) = u n * z - α * u (n + 1) := by
    simp only [u, v, pow_succ]
    rw [hcoeffSucc n]
    ring
  have htail :
      (∑' n, v (n + 1)) = (∑' n, u n) * z - α * (∑' n, u (n + 1)) := by
    calc
      (∑' n, v (n + 1)) = ∑' n, (u n * z - α * u (n + 1)) :=
        tsum_congr fun n => hterm n
      _ = (∑' n, u n * z) - ∑' n, α * u (n + 1) := by
        calc
          (∑' n, (u n * z - α * u (n + 1))) =
              ∑' n, (u n * z + -(α * u (n + 1))) := by
            congr 1
          _ = (∑' n, u n * z) + ∑' n, -(α * u (n + 1)) :=
            (hu.mul_right z).tsum_add (hutail.mul_left α).neg
          _ = (∑' n, u n * z) - ∑' n, α * u (n + 1) := by
            rw [tsum_neg]
            rfl
      _ = (∑' n, u n) * z - α * (∑' n, u (n + 1)) := by
        rw [hu.tsum_mul_right z, hutail.tsum_mul_left α]
  have hshift : u 0 + ∑' n, u (n + 1) = ∑' n, u n := by
    simpa using hu.sum_add_tsum_nat_add 1
  calc
    eFunctionValue f σ z = u 0 * (-α) + ∑' n, v (n + 1) := by
      rw [eFunctionValue]
      calc
        (∑' n, v n) = v 0 + ∑' n, v (n + 1) := by
          simpa [v] using (hv.sum_add_tsum_nat_add 1).symm
        _ = u 0 * (-α) + ∑' n, v (n + 1) := by
          congr 1
          simp only [v, u, pow_zero, mul_one]
          rw [hcoeff0]
          ring
    _ = (z - α) * eFunctionValue g σ z := by
      rw [eFunctionValue]
      rw [htail]
      rw [← hshift]
      simp only [u]
      ring

/-- The formal Beukers factorization determines the removable analytic
quotient everywhere. At the root, differentiating the factorization gives
the value of the quotient. -/
theorem beukersQuotientValueObligation_of_formal_factor
    {K : Type*} [Field K] [NumberField K]
    (f g : PowerSeries K) (ξ : K) (σ : K →+* ℂ)
    (hf : IsEFunction f) (hg : IsEFunction g)
    (hfactor : (PowerSeries.X - PowerSeries.C ξ) * g = f) :
    BeukersQuotientValueObligation f g ξ σ := by
  rcases hf with ⟨_, Cf, hCf, hFgrowth, hFden, hFsum, hFanalytic⟩
  rcases hg with ⟨_, Cg, hCg, hGgrowth, hGden, hGsum, hGanalytic⟩
  let α : ℂ := σ ξ
  have hpoint (z : ℂ) :
      eFunctionValue f σ z = (z - α) * eFunctionValue g σ z := by
    simpa [α] using eFunctionValue_eq_mul_of_formal_factor f g ξ σ hfactor
      (hFsum σ) (hGsum σ) z
  intro z
  by_cases hz : z = α
  · subst z
    simp [removableQuotientValue, α]
    have hφ : HasDerivAt (fun w : ℂ => w - α) 1 α := by
      simpa using (hasDerivAt_id α).sub_const α
    have hg' : HasDerivAt (eFunctionValue g σ)
        (deriv (eFunctionValue g σ) α) α :=
      (hGanalytic σ α).differentiableAt.hasDerivAt
    have hprod : deriv (fun w : ℂ => (w - α) * eFunctionValue g σ w) α =
        eFunctionValue g σ α := by
      have hfun : (fun w : ℂ => (w - α) * eFunctionValue g σ w) =
          (fun w : ℂ => w - α) * (eFunctionValue g σ) := by
        funext w
        rfl
      rw [hfun]
      simpa using (hφ.mul hg').deriv
    have hEqFun : eFunctionValue f σ =
        (fun w : ℂ => (w - α) * eFunctionValue g σ w) := funext hpoint
    rw [hEqFun]
    exact hprod.symm
  · have hz' : z ≠ σ ξ := by simpa [α] using hz
    simp only [removableQuotientValue, if_neg hz']
    change eFunctionValue g σ z =
      eFunctionValue f σ z / (z - α)
    rw [hpoint z]
    field_simp [sub_ne_zero.mpr hz]

/-- Under the explicit Beukers division input, the quotient is an E-function
and satisfies the removable analytic value identity proved above. -/
theorem exists_beukers_quotient_with_value_obligation
    {K : Type u} [Field K] [NumberField K]
    (hBeukers : BeukersDivisionInput.{u})
    (f : PowerSeries K) (ξ : K) (σ : K →+* ℂ)
    (hf : IsEFunction f) (hξ : ξ ≠ 0)
    (hzero : eFunctionValue f σ (σ ξ) = 0) :
    ∃ g : PowerSeries K,
      (PowerSeries.X - PowerSeries.C ξ) * g = f ∧ IsEFunction g ∧
        BeukersQuotientValueObligation f g ξ σ := by
  obtain ⟨g, hfactor, hg⟩ := hBeukers K f ξ σ hf hξ hzero
  exact ⟨g, hfactor, hg,
    beukersQuotientValueObligation_of_formal_factor f g ξ σ hf hg hfactor⟩

#print axioms beukersQuotientValueObligation_of_formal_factor
#print axioms exists_beukers_quotient_with_value_obligation

end EitIa
