import EitIa.MomentDependence

open scoped BigOperators

noncomputable section
namespace EitIa

/-- Repeated application of an additive derivation. -/
def iterDeriv {K : Type*} [AddMonoid K] (D : K →+ K) : ℕ → K → K
  | 0, x => x
  | n + 1, x => D (iterDeriv D n x)

/-- The coefficient row expressing the `m`th derivative of one coordinate of
a solution of `y' = A y` in terms of the coordinates of `y`. -/
def differentialRow {n : ℕ} {K : Type*} [Field K]
    (D : K →+ K) (A : Fin n → Fin n → K) (seed : Fin n) :
    ℕ → Fin n → K
  | 0 => fun j => if j = seed then 1 else 0
  | m + 1 => fun j => D (differentialRow D A seed m j) +
      ∑ i, differentialRow D A seed m i * A i j

private theorem differential_sum_mul
    {n : ℕ} {K L : Type*} [Field K] [Field L]
    (Dₖ : K →+ K) (Dₗ : L →+ L) (φ : K →+* L)
    (hDmul : ∀ a b, Dₗ (a * b) = Dₗ a * b + a * Dₗ b)
    (hcompat : ∀ a, Dₗ (φ a) = φ (Dₖ a))
    (A : Fin n → Fin n → K) (y : Fin n → L)
    (hsys : ∀ i, Dₗ (y i) = ∑ j, φ (A i j) * y j)
    (r : Fin n → K) :
    Dₗ (∑ i, φ (r i) * y i) =
      ∑ j, φ (Dₖ (r j) + ∑ i, r i * A i j) * y j := by
  classical
  calc
    Dₗ (∑ i, φ (r i) * y i) =
        ∑ i, Dₗ (φ (r i) * y i) := map_sum Dₗ _ _
    _ = ∑ i, (φ (Dₖ (r i)) * y i +
          φ (r i) * ∑ j, φ (A i j) * y j) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [hDmul, hcompat, hsys]
    _ = (∑ i, φ (Dₖ (r i)) * y i) +
          ∑ i, φ (r i) * ∑ j, φ (A i j) * y j := Finset.sum_add_distrib
    _ = (∑ i, φ (Dₖ (r i)) * y i) +
          ∑ j, (∑ i, φ (r i * A i j)) * y j := by
      congr 1
      calc
        (∑ i, φ (r i) * ∑ j, φ (A i j) * y j) =
            ∑ i, ∑ j, φ (r i) * (φ (A i j) * y j) := by
          apply Finset.sum_congr rfl
          intro i hi
          rw [Finset.mul_sum]
        _ = ∑ j, ∑ i, φ (r i) * (φ (A i j) * y j) := Finset.sum_comm
        _ = ∑ j, (∑ i, φ (r i * A i j)) * y j := by
          apply Finset.sum_congr rfl
          intro j hj
          calc
            (∑ i, φ (r i) * (φ (A i j) * y j)) =
                ∑ i, (φ (r i) * φ (A i j)) * y j := by
              apply Finset.sum_congr rfl
              intro i hi
              ring_nf
            _ = ∑ i, φ (r i * A i j) * y j := by simp only [map_mul]
            _ = (∑ i, φ (r i * A i j)) * y j := by rw [Finset.sum_mul]
    _ = ∑ j, (φ (Dₖ (r j)) +
          φ (∑ i, r i * A i j)) * y j := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro j hj
      rw [← map_sum φ (fun i : Fin n => r i * A i j) Finset.univ]
      ring
    _ = ∑ j, φ (Dₖ (r j) + ∑ i, r i * A i j) * y j := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [map_add]

/-- A solution over a differential field extension is represented by the
recursively generated coefficient rows. The coefficient field derivation is
transported to the solution field by `φ`. -/
theorem iterDeriv_eq_differentialRow
    {n : ℕ} {K L : Type*} [Field K] [Field L]
    (Dₖ : K →+ K) (Dₗ : L →+ L) (φ : K →+* L)
    (hDmul : ∀ a b, Dₗ (a * b) = Dₗ a * b + a * Dₗ b)
    (hcompat : ∀ a, Dₗ (φ a) = φ (Dₖ a))
    (A : Fin n → Fin n → K) (y : Fin n → L)
    (hsys : ∀ i, Dₗ (y i) = ∑ j, φ (A i j) * y j)
    (seed : Fin n) (m : ℕ) :
    iterDeriv Dₗ m (y seed) =
      ∑ j, φ (differentialRow Dₖ A seed m j) * y j := by
  induction m with
  | zero =>
      simp [iterDeriv, differentialRow]
  | succ m ih =>
      rw [iterDeriv, ih]
      calc
        Dₗ (∑ j, φ (differentialRow Dₖ A seed m j) * y j) =
            ∑ j, φ (Dₖ (differentialRow Dₖ A seed m j) +
              ∑ i, differentialRow Dₖ A seed m i * A i j) * y j :=
          differential_sum_mul Dₖ Dₗ φ hDmul hcompat A y hsys _
        _ = ∑ j, φ (differentialRow Dₖ A seed (m + 1) j) * y j := by
          simp [differentialRow]

/-- Every coordinate of a finite first-order differential system satisfies a
nonzero scalar linear differential equation with coefficients in the system's
coefficient field. Its order is at most the number of coordinates. This is a
formal differential-field statement; it does not by itself clear rational
function denominators into polynomial coefficients. -/
theorem exists_nontrivial_scalar_ode_of_system
    {n : ℕ} {K L : Type*} [Field K] [Field L]
    (Dₖ : K →+ K) (Dₗ : L →+ L) (φ : K →+* L)
    (hDmul : ∀ a b, Dₗ (a * b) = Dₗ a * b + a * Dₗ b)
    (hcompat : ∀ a, Dₗ (φ a) = φ (Dₖ a))
    (A : Fin n → Fin n → K) (y : Fin n → L)
    (hsys : ∀ i, Dₗ (y i) = ∑ j, φ (A i j) * y j) :
    ∀ seed : Fin n, ∃ c : Fin (n + 1) → K,
      c ≠ 0 ∧ ∑ m, φ (c m) * iterDeriv Dₗ m (y seed) = 0 := by
  classical
  intro seed
  obtain ⟨c, hc, hrows⟩ := exists_nontrivial_relation_fin_fun K n
    (fun m => differentialRow Dₖ A seed m)
  refine ⟨c, hc, ?_⟩
  calc
    (∑ m, φ (c m) * iterDeriv Dₗ m (y seed)) =
        ∑ m, φ (c m) *
          ∑ j, φ (differentialRow Dₖ A seed m j) * y j := by
      apply Finset.sum_congr rfl
      intro m hm
      rw [iterDeriv_eq_differentialRow Dₖ Dₗ φ hDmul hcompat A y
        hsys seed m]
    _ = ∑ j, φ (∑ m, c m * differentialRow Dₖ A seed m j) * y j := by
      calc
        (∑ m, φ (c m) *
            ∑ j, φ (differentialRow Dₖ A seed m j) * y j) =
            ∑ m, ∑ j, φ (c m) *
              (φ (differentialRow Dₖ A seed m j) * y j) := by
          apply Finset.sum_congr rfl
          intro m hm
          rw [Finset.mul_sum]
        _ = ∑ j, ∑ m, φ (c m) *
              (φ (differentialRow Dₖ A seed m j) * y j) := Finset.sum_comm
        _ = ∑ j, φ (∑ m, c m * differentialRow Dₖ A seed m j) * y j := by
          apply Finset.sum_congr rfl
          intro j hj
          calc
            (∑ m, φ (c m) *
                (φ (differentialRow Dₖ A seed m j) * y j)) =
                ∑ m, (φ (c m) *
                  φ (differentialRow Dₖ A seed m j)) * y j := by
              apply Finset.sum_congr rfl
              intro m hm
              ring
            _ = ∑ m, φ (c m * differentialRow Dₖ A seed m j) * y j := by
              simp only [map_mul]
            _ = (∑ m, φ (c m * differentialRow Dₖ A seed m j)) * y j := by
              rw [Finset.sum_mul]
            _ = φ (∑ m, c m * differentialRow Dₖ A seed m j) * y j := by
              rw [map_sum]
    _ = 0 := by
      apply Finset.sum_eq_zero
      intro j hj
      rw [hrows j, map_zero, zero_mul]

#print axioms iterDeriv_eq_differentialRow
#print axioms exists_nontrivial_scalar_ode_of_system

end EitIa
