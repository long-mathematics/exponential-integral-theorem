import EitIa.DifferentialTransport

noncomputable section
namespace EitIa
open Polynomial

variable {G K : Type} [Field G] [Algebra ℂ G] [Field K] [Algebra ℂ K]

theorem parameter_nonzero (D : Derivation ℂ G G) {t : G} (ht : D t = 1)
    {p : ℂ[X]} (hp : p ≠ 0) : aeval t p ≠ 0 := by
  have ht' : Transcendental ℂ t := by
    intro ha
    have hi := ha.isIntegral
    have hdeg := IsAlgClosed.degree_eq_one_of_irreducible ℂ (minpoly.irreducible hi)
    have hz := minpoly.aeval ℂ t
    rw [eq_X_add_C_of_degree_eq_one hdeg, (minpoly.monic hi).leadingCoeff, C_1,
      one_mul, aeval_add, aeval_X, aeval_C, add_eq_zero_iff_eq_neg] at hz
    rw [hz, map_neg, Derivation.map_algebraMap, neg_zero] at ht
    exact zero_ne_one ht
  exact fun h => hp (transcendental_iff.mp ht' p h)

/-- Two expansions of the same rational function, with a shared denominator. -/
def SameFraction (t : G) (u : K) (x : G) (y : K) : Prop :=
  ∃ a b : ℂ[X], b ≠ 0 ∧ aeval t b * x = aeval t a ∧ aeval u b * y = aeval u a

private theorem fraction_derivative (D : Derivation ℂ G G) {t : G} (ht : D t = 1)
    {a b : ℂ[X]} {x : G} (hx : aeval t b * x = aeval t a) :
    aeval t (b^2) * D x = aeval t (b * a.derivative - b.derivative * a) := by
  have h := congrArg D hx
  simp only [Derivation.leibniz, Derivation.map_aeval, smul_eq_mul, ht, mul_one] at h
  rw [map_pow, map_sub, map_mul, map_mul, ← hx, ← h]
  ring

/-- Re-expansion at another parameter is well defined on rational functions
and commutes with differentiation, including at a pole. -/
def rationalTransport (D : Derivation ℂ G G) (t : G) (ht : D t = 1)
    (δ : Derivation ℂ K K) (u : K) (hu : δ u = 1) : DifferentialTransport D t δ u where
  rel := SameFraction t u
  zero := ⟨0, 1, one_ne_zero, by simp, by simp⟩
  unique := by
    rintro x y z ⟨a,b,hb,hx,hy⟩ ⟨c,d,hd,hx',hz⟩
    have he : d * a = b * c := by
      apply sub_eq_zero.mp
      by_contra h
      apply parameter_nonzero D ht h
      rw [map_sub, map_mul, map_mul, ← hx, ← hx']
      ring
    apply mul_left_cancel₀ (mul_ne_zero (parameter_nonzero δ hu hd) (parameter_nonzero δ hu hb))
    have ee := congrArg (aeval u) he
    rw [map_mul, map_mul, ← hy, ← hz] at ee
    linear_combination ee
  add := by
    rintro x y x' y' ⟨a,b,hb,hx,hy⟩ ⟨c,d,hd,hx',hy'⟩
    refine ⟨d*a+b*c, b*d, mul_ne_zero hb hd, ?_, ?_⟩
    · rw [map_mul, map_add, map_mul, map_mul, ← hx, ← hx']
      ring
    · rw [map_mul, map_add, map_mul, map_mul, ← hy, ← hy']
      ring
  diff := by
    rintro x y ⟨a,b,hb,hx,hy⟩
    exact ⟨_, b^2, pow_ne_zero _ hb, fraction_derivative D ht hx, fraction_derivative δ hu hy⟩
  mul := by
    rintro p x y ⟨a,b,hb,hx,hy⟩
    refine ⟨p*a, b, hb, ?_, ?_⟩
    · rw [map_mul, ← hx]; ring
    · rw [map_mul, ← hy]; ring
  cancel := by
    rintro p hp x y ⟨a,b,hb,hx,_⟩
    refine ⟨aeval u a / aeval u (b*p), a, b*p, mul_ne_zero hb hp, ?_, ?_⟩
    · rw [map_mul, mul_assoc, hx]
    · exact mul_div_cancel₀ _ (parameter_nonzero δ hu (mul_ne_zero hb hp))

theorem same_fraction_pole (D : Derivation ℂ G G) {t : G} (ht : D t = 1)
    (δ : Derivation ℂ K K) {u : K} (hu : δ u = 1) (a β : ℂ) :
    SameFraction t u (algebraMap ℂ G a / (t - algebraMap ℂ G β))
      (algebraMap ℂ K a / (u - algebraMap ℂ K β)) := by
  have hp := X_sub_C_ne_zero β
  refine ⟨C a, X - C β, hp, ?_, ?_⟩
  · simpa only [map_sub, aeval_X, aeval_C] using
      mul_div_cancel₀ (algebraMap ℂ G a) (parameter_nonzero D ht hp)
  · simpa only [map_sub, aeval_X, aeval_C] using
      mul_div_cancel₀ (algebraMap ℂ K a) (parameter_nonzero δ hu hp)

end EitIa
