import Mathlib.FieldTheory.RatFunc.AsPolynomial
import EitIa.HolonomicRows

noncomputable section
namespace EitIa

/-- A finite family of rational functions has a common polynomial
denominator. Clearing that denominator preserves nontriviality of the
coefficient family. This is the denominator-clearing step needed after a
rational-function ODE has been constructed. -/
theorem ratFunc_family_clear_denominators
    {K : Type*} [Field K] {ι : Type*} [Fintype ι]
    (c : ι → RatFunc K) :
    ∃ p : ι → Polynomial K, ∃ Q : Polynomial K,
      Q ≠ 0 ∧
      (∀ i, (p i : RatFunc K) = (Q : RatFunc K) * c i) ∧
      (c ≠ 0 → p ≠ 0) := by
  classical
  let Q : Polynomial K := ∏ i, (c i).denom
  have hQ : Q ≠ 0 := by
    dsimp [Q]
    apply Finset.prod_ne_zero_iff.mpr
    intro i hi
    exact RatFunc.denom_ne_zero (c i)
  have hdiv : ∀ i, (c i).denom ∣ Q := by
    intro i
    dsimp [Q]
    exact Finset.dvd_prod_of_mem (fun j => (c j).denom) (Finset.mem_univ i)
  let q : ι → Polynomial K := fun i => Classical.choose (hdiv i)
  have hq : ∀ i, Q = (c i).denom * q i := by
    intro i
    exact Classical.choose_spec (hdiv i)
  let p : ι → Polynomial K := fun i => (c i).num * q i
  have hclear : ∀ i, (p i : RatFunc K) = (Q : RatFunc K) * c i := by
    intro i
    have hden : ((c i).denom : RatFunc K) ≠ 0 :=
      RatFunc.algebraMap_ne_zero (RatFunc.denom_ne_zero (c i))
    have hrep : (c i).num / (c i).denom = c i := RatFunc.num_div_denom (c i)
    have hnum : ((c i).num : RatFunc K) = c i * (c i).denom := by
      calc
        ((c i).num : RatFunc K) =
            ((c i).num : RatFunc K) / (c i).denom * (c i).denom :=
          (div_mul_cancel₀ _ hden).symm
        _ = c i * (c i).denom := by rw [hrep]
    change algebraMap (Polynomial K) (RatFunc K) ((c i).num * q i) =
      (Q : RatFunc K) * c i
    rw [map_mul]
    change ((c i).num : RatFunc K) * (q i : RatFunc K) = (Q : RatFunc K) * c i
    have hqCast : (Q : RatFunc K) = (c i).denom * (q i : RatFunc K) := by
      calc
        (Q : RatFunc K) = algebraMap (Polynomial K) (RatFunc K)
            ((c i).denom * q i) :=
          congrArg (algebraMap (Polynomial K) (RatFunc K)) (hq i)
        _ = (c i).denom * (q i : RatFunc K) :=
          map_mul (algebraMap (Polynomial K) (RatFunc K)) _ _
    rw [hnum, hqCast]
    ring
  refine ⟨p, Q, hQ, hclear, ?_⟩
  intro hc hp
  apply hc
  funext i
  by_contra hci
  have hzero : (p i : RatFunc K) = 0 := by
    simpa using congrArg (algebraMap (Polynomial K) (RatFunc K)) (congrFun hp i)
  rw [hclear i] at hzero
  exact (mul_ne_zero (RatFunc.algebraMap_ne_zero hQ) hci) hzero

/-- A nonzero rational-coefficient linear relation remains a nonzero
polynomial-coefficient relation after clearing a common denominator. The
values may lie in any field receiving the rational functions through `φ`. -/
theorem ratFunc_relation_to_polynomial
    {K L : Type*} [Field K] [Field L] {ι : Type*} [Fintype ι]
    (φ : RatFunc K →+* L) (c : ι → RatFunc K) (v : ι → L)
    (hc : c ≠ 0) (hrel : ∑ i, φ (c i) * v i = 0) :
    ∃ p : ι → Polynomial K, p ≠ 0 ∧
      ∑ i, φ (p i) * v i = 0 := by
  obtain ⟨p, Q, hQ, hclear, hp⟩ := ratFunc_family_clear_denominators c
  refine ⟨p, hp hc, ?_⟩
  calc
    (∑ i, φ (p i) * v i) =
        ∑ i, (φ (Q : RatFunc K) * φ (c i)) * v i := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [hclear i, map_mul]
    _ = ∑ i, φ (Q : RatFunc K) * (φ (c i) * v i) := by
      apply Finset.sum_congr rfl
      intro i hi
      ring
    _ = φ (Q : RatFunc K) * ∑ i, φ (c i) * v i := by
      rw [Finset.mul_sum]
    _ = 0 := by rw [hrel, mul_zero]

/-- A first-order differential system with rational-function coefficients
produces a nonzero scalar ODE with polynomial coefficients. The derivations
are abstract differential-field data, so this theorem applies once the chosen
function field and its derivation have been supplied. -/
theorem exists_polynomial_scalar_ode_of_rational_system
    {K L : Type*} [Field K] [Field L] {n : ℕ}
    (Dₖ : RatFunc K →+ RatFunc K) (Dₗ : L →+ L)
    (φ : RatFunc K →+* L)
    (hDmul : ∀ a b, Dₗ (a * b) = Dₗ a * b + a * Dₗ b)
    (hcompat : ∀ a, Dₗ (φ a) = φ (Dₖ a))
    (A : Fin n → Fin n → RatFunc K) (y : Fin n → L)
    (hsys : ∀ i, Dₗ (y i) = ∑ j, φ (A i j) * y j) :
    ∀ seed : Fin n, ∃ p : Fin (n + 1) → Polynomial K,
      p ≠ 0 ∧ ∑ m, φ (p m) * iterDeriv Dₗ m (y seed) = 0 := by
  intro seed
  obtain ⟨c, hc, hrel⟩ := exists_nontrivial_scalar_ode_of_system
    Dₖ Dₗ φ hDmul hcompat A y hsys seed
  exact ratFunc_relation_to_polynomial φ c
    (fun m => iterDeriv Dₗ m (y seed)) hc hrel

#print axioms ratFunc_family_clear_denominators
#print axioms ratFunc_relation_to_polynomial
#print axioms exists_polynomial_scalar_ode_of_rational_system

end EitIa
