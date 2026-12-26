import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.LinearIndependent.Defs

noncomputable section

namespace EitIa

/-- If a coordinate type has `n` elements, any `n + 1` vectors over a field
indexed by those coordinates have a nontrivial linear relation. This version
is directly applicable to a row family indexed by `MomentIndex n`. -/
theorem exists_nontrivial_relation_finite_coordinates
    (K : Type*) [Field K] (ι : Type*) [Fintype ι]
    (v : Fin (Fintype.card ι + 1) → (ι → K)) :
    ∃ c : Fin (Fintype.card ι + 1) → K,
      c ≠ 0 ∧ ∀ k : ι, ∑ j, c j * v j k = 0 := by
  classical
  have hnot : ¬ LinearIndependent K v := by
    intro hv
    have hcard := LinearIndependent.fintype_card_le_finrank hv
    rw [Module.finrank_fintype_fun_eq_card] at hcard
    simp only [Fintype.card_fin] at hcard
    omega
  obtain ⟨c, hc, ⟨i, hi⟩⟩ := Fintype.not_linearIndependent_iff.mp hnot
  refine ⟨c, ?_, ?_⟩
  · intro hzero
    exact hi (congrFun hzero i)
  · intro k
    simpa using congrFun hc k

/-- Any `n + 1` vectors with `n` coordinates over a field have a nontrivial
linear relation. This is the finite-dimensional algebra step used in the
standard first-order-system to scalar-ODE construction. -/
theorem exists_nontrivial_relation_fin_fun
    (K : Type*) [Field K] (n : ℕ)
    (v : Fin (n + 1) → (Fin n → K)) :
    ∃ c : Fin (n + 1) → K,
      c ≠ 0 ∧ ∀ k : Fin n, ∑ j, c j * v j k = 0 := by
  classical
  have hnot : ¬ LinearIndependent K v := by
    intro hv
    have hcard := LinearIndependent.fintype_card_le_finrank hv
    rw [Module.finrank_fintype_fun_eq_card] at hcard
    simp only [Fintype.card_fin] at hcard
    omega
  obtain ⟨c, hc, ⟨i, hi⟩⟩ := Fintype.not_linearIndependent_iff.mp hnot
  refine ⟨c, ?_, ?_⟩
  · intro hzero
    exact hi (congrFun hzero i)
  · intro k
    have hcoord := congrFun hc k
    simpa using hcoord

#print axioms exists_nontrivial_relation_finite_coordinates
#print axioms exists_nontrivial_relation_fin_fun

end EitIa
