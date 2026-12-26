import EitIa.CurveOrders
import EitIa.JumpTransport

noncomputable section
namespace EitIa

/-- Standard projective function-field facts used in the proof. For a finite
extension of ℂ(t), take the places of its smooth projective model with their
local differentiation laws and the rigidity of global regular functions. -/
def ProjectiveInput : Prop :=
  ∀ (K : Type) [Field K] [Algebra ℂ K] (δ : Derivation ℂ K K) (u : K),
    δ u = 1 → FiniteDimensional (IntermediateField.adjoin ℂ ({u} : Set K)) K →
    Nonempty (CurveOrders K δ u)

/-- The edge density in the monomial basis of each amplitude. -/
def edgeDensity {K : Type} [Field K] [Algebra ℂ K] (δ : Derivation ℂ K K)
    (S : Finset ℕ) (x : ℕ → K) (c : ℕ → ℂ) (k : ℕ → ℕ) : K :=
  ∑ i ∈ S, algebraMap ℂ K (c i) * (x i ^ k i * δ (x i))

theorem edge_primitive {K : Type} [Field K] [Algebra ℂ K] (δ : Derivation ℂ K K)
    (S : Finset ℕ) (x : ℕ → K) (c : ℕ → ℂ) (k : ℕ → ℕ) :
    δ (∑ i ∈ S, algebraMap ℂ K (c i / ((k i : ℂ) + 1)) * x i ^ (k i + 1)) =
      edgeDensity δ S x c k := by
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro i _
  have : CharZero K := charZero_of_injective_algebraMap
    (algebraMap ℂ K).injective
  have hn : (k i : K) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (k i)
  rw [Derivation.leibniz, Derivation.map_algebraMap]
  simp only [smul_eq_mul, mul_zero,
    add_zero, Derivation.leibniz_pow, Nat.add_sub_cancel, nsmul_eq_mul,
    map_div₀, map_add, map_natCast, map_one, Nat.cast_add, Nat.cast_one]
  field_simp

/-- Data from one open edge of the common tree. The jump is divided by
the nonzero orientation factor ±2πi. Its primitive is expressed in monomials
of the inverse branches, with the integration constants omitted. The edge
period is linear in its density. Only that linearity is used. -/
def EdgeRepresentation {G : Type} [Field G] [Algebra ℂ G]
    (D : Derivation ℂ G G) (t B : G) (f : ℂ → ℂ) : Prop :=
  ∃ (K : Type) (_ : Field K) (_ : Algebra ℂ K) (δ : Derivation ℂ K K) (u : K)
    (J : DifferentialTransport D t δ u)
    (S : Finset ℕ) (x : ℕ → K) (c : ℕ → ℂ) (k : ℕ → ℕ)
    (q : ℕ → Polynomial ℂ) (integrate : ℂ → K →ₗ[ℂ] ℂ),
    δ u = 1 ∧ FiniteDimensional (IntermediateField.adjoin ℂ ({u} : Set K)) K ∧
    (∀ i ∈ S, Polynomial.aeval (x i) (q i) = u) ∧
    (∀ i ∈ S, k i + 1 < (q i).natDegree) ∧ J.rel 1 0 ∧
    J.rel B (edgeDensity δ S x c k) ∧ ∀ z, f z = integrate z (edgeDensity δ S x c k)

end EitIa
