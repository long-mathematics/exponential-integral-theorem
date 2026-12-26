import EitIa.RationalTransport

noncomputable section
namespace EitIa
open Polynomial
variable {G K : Type} [Field G] [Algebra ℂ G] [Field K] [Algebra ℂ K]
    {D : Derivation ℂ G G} {t : G} {δ : Derivation ℂ K K} {u : K}

/-- A lateral difference killing the constant germ kills every simple
rational pole, even when the frequency lies on the tree. -/
theorem DifferentialTransport.pole (J : DifferentialTransport D t δ u)
    (ht : D t = 1) (hu : δ u = 1) (h1 : J.rel 1 0) (a β : ℂ) :
    J.rel (algebraMap ℂ G a / (t - algebraMap ℂ G β)) 0 := by
  let p : ℂ[X] := X - C β
  have hp : p ≠ 0 := X_sub_C_ne_zero β
  have he : aeval t p * (algebraMap ℂ G a / (t - algebraMap ℂ G β)) =
      algebraMap ℂ G a := by
    simpa only [p, map_sub, aeval_X, aeval_C] using
      mul_div_cancel₀ (algebraMap ℂ G a) (parameter_nonzero D ht hp)
  have ha : J.rel (algebraMap ℂ G a) 0 := by simpa using J.scale a h1
  rw [← he] at ha
  obtain ⟨z,hz⟩ := J.cancel p hp ha
  have hz0 := (mul_eq_zero.mp (J.unique (J.mul p hz) ha)).resolve_left
    (parameter_nonzero δ hu hp)
  exact hz0 ▸ hz

end EitIa
