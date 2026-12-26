import EitIa.TreeInput
import EitIa.BranchOrders

noncomputable section
namespace EitIa
variable {G : Type} [Field G] [Algebra ℂ G]

def poleSum (t : G) (E : Finset ℂ) (b : ℂ → ℂ) : G :=
  ∑ β ∈ E, algebraMap ℂ G (b β) / (t - algebraMap ℂ G β)

/-- The regular equation puts the lateral difference of H in the branch
field. Its equation there and the projective pole count kill the density. -/
theorem edge_vanishes (hp : ProjectiveInput) {D : Derivation ℂ G G}
    {t H B : G} (ht : D t = 1) {ξ : ℂ} (hξ : ξ ≠ 0)
    (E : Finset ℂ) (b : ℂ → ℂ) (hL : RegularEquation D t H)
    (hode : D H + algebraMap ℂ G ξ * H = -(B + poleSum t E b))
    {f : ℂ → ℂ} (hf : EdgeRepresentation D t B f) (z : ℂ) : f z = 0 := by
  obtain ⟨K, fieldK, algK, δ, u, J, S, x, c, k, q, I, hu, hfin, hq, hk,
    h1, hj, he⟩ := hf
  obtain ⟨C⟩ := hp K δ u hu hfin
  have hr : J.rel (poleSum t E b) 0 := by
    simpa only [poleSum, Finset.sum_const_zero] using
      J.sum E _ _ (fun β _ => J.pole ht hu h1 (b β) β)
  have hB := J.add hj hr
  rw [add_zero, ← edge_primitive] at hB
  obtain ⟨h, _, heq⟩ := J.solve hξ hL hode hB
  have br := branchPrimitive_of_polynomial C S x
    (fun i => c i / ((k i : ℂ) + 1)) (fun i => k i + 1) q hq hk
  have hz := C.eliminate_branch br ξ hξ h heq
  change δ (∑ i ∈ S, algebraMap ℂ K (c i / ((k i : ℂ) + 1)) *
    x i ^ (k i + 1)) = 0 at hz
  rw [edge_primitive] at hz
  rw [he, hz, map_zero]

end EitIa
