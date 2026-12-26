import EitIa.FuchsianSymbol

noncomputable section
namespace EitIa
open Polynomial

variable {G K : Type} [Field G] [Algebra ℂ G] [Field K] [Algebra ℂ K]

/-- A partial, single-valued linear operation on germs commuting with differentiation
and rational multipliers. The two uses are a lateral difference and re-expansion
of a rational function at a finite point. No value on H is required. -/
structure DifferentialTransport (D : Derivation ℂ G G) (t : G)
    (δ : Derivation ℂ K K) (u : K) where
  rel : G → K → Prop
  zero : rel 0 0
  unique : ∀ {x y z}, rel x y → rel x z → y = z
  add : ∀ {x y x' y'}, rel x y → rel x' y' → rel (x + x') (y + y')
  diff : ∀ {x y}, rel x y → rel (D x) (δ y)
  mul : ∀ (p : ℂ[X]) {x y}, rel x y → rel (aeval t p * x) (aeval u p * y)
  cancel : ∀ (p : ℂ[X]) (_ : p ≠ 0) {x y},
    rel (aeval t p * x) y → ∃ z, rel x z

/-- The top degree condition is the part of regular singularity at infinity
used after clearing denominators. The order-zero operator is allowed. -/
def RegularEquation (D : Derivation ℂ G G) (t H : G) : Prop :=
  ∃ (n : ℕ) (p : ℕ → ℂ[X]), p n ≠ 0 ∧
    (∀ i < n, (p i).degree < (p n).degree) ∧
    ∑ i ∈ Finset.range (n+1), aeval t (p i) * D^[i] H = 0

namespace DifferentialTransport
variable {D : Derivation ℂ G G} {t : G} {δ : Derivation ℂ K K} {u : K}
    (J : DifferentialTransport D t δ u)

theorem scale (a : ℂ) {x y} (h : J.rel x y) :
    J.rel (algebraMap ℂ G a * x) (algebraMap ℂ K a * y) := by
  simpa only [aeval_C] using J.mul (C a) h

theorem neg {x y} (h : J.rel x y) : J.rel (-x) (-y) := by
  simpa using J.scale (-1) h

theorem sum {ι : Type} (s : Finset ι) (x : ι → G) (y : ι → K)
    (h : ∀ i ∈ s, J.rel (x i) (y i)) : J.rel (∑ i ∈ s, x i) (∑ i ∈ s, y i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using J.zero
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact J.add (h i (by simp)) (ih fun j hj => h j (by simp [hj]))

/-- Right division by D+ξ, computed on H. The difference between DⁱH and
(-ξ)ⁱH lies in the differential span of B, so its image exists. -/
theorem remainder {H B : G} {b : K} {ξ : ℂ}
    (h : D H + algebraMap ℂ G ξ * H = -B) (hb : J.rel B b) (i : ℕ) :
    ∃ y, J.rel (D^[i] H - algebraMap ℂ G ((-ξ)^i) * H) y := by
  induction i with
  | zero => simpa using (show ∃ y, J.rel 0 y from ⟨0, J.zero⟩)
  | succ i ih =>
    obtain ⟨y, hy⟩ := ih
    have hr := J.add (J.diff hy) (J.scale ((-ξ)^i) (J.neg hb))
    refine ⟨δ y + algebraMap ℂ K ((-ξ)^i) * -b, ?_⟩
    convert hr using 1
    rw [Function.iterate_succ_apply', map_sub, Derivation.leibniz,
      Derivation.map_algebraMap, smul_eq_mul, smul_eq_mul, ← h, pow_succ, map_mul, map_neg]
    ring

/-- Regular singularity forces H into the same domain as B. This replaces
a separate analytic continuation and monodromy argument for H. -/
theorem solve {H B : G} {b : K} {ξ : ℂ} (hξ : ξ ≠ 0)
    (hL : RegularEquation D t H) (h : D H + algebraMap ℂ G ξ * H = -B)
    (hb : J.rel B b) :
    ∃ y, J.rel H y ∧ δ y + algebraMap ℂ K ξ * y = -b := by
  obtain ⟨n, p, hp, hdeg, hL⟩ := hL
  choose y hy using J.remainder h hb
  let r := ∑ i ∈ Finset.range (n+1), p i * C ((-ξ)^i)
  have hr : r ≠ 0 := fuchsian_symbol_ne_zero n p (-ξ) (neg_ne_zero.mpr hξ) hp hdeg
  have hs := J.sum (Finset.range (n+1)) _ _ (fun i _ => J.mul (p i) (hy i))
  simp only [mul_sub, Finset.sum_sub_distrib, hL, zero_sub] at hs
  have hs' := J.neg hs
  rw [neg_neg] at hs'
  have he : aeval t r * H = ∑ i ∈ Finset.range (n+1),
      aeval t (p i) * (algebraMap ℂ G ((-ξ)^i) * H) := by
    simp only [r, map_sum, map_mul, aeval_C, Finset.sum_mul, mul_assoc]
  rw [← he] at hs'
  obtain ⟨z, hz⟩ := J.cancel r hr hs'
  refine ⟨z, hz, J.unique (J.add (J.diff hz) (J.scale ξ hz)) ?_⟩
  rw [h]
  exact J.neg hb

end DifferentialTransport
end EitIa
