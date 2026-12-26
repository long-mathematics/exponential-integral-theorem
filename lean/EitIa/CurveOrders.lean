import EitIa.PoleConsequences

noncomputable section
namespace EitIa

/-- Abstract projective-curve order data. The local coefficient of a differential
is taken with respect to the uniformizer at its place. The derivative laws
are the usual characteristic-zero local order laws. -/
structure CurveOrders (K : Type) [Field K] [Algebra ℂ K]
    (D : Derivation ℂ K K) (t : K) : Type 1 where
  Place : Type
  v : Place → AddValuation K (WithTop ℤ)
  infinity : Place → Prop
  u : Place → K
  u_order : ∀ p, v p (u p) = (1 : ℤ)
  du_ne : ∀ p, D (u p) ≠ 0
  dt : D t = 1
  constant_order : ∀ p (c : ℂ), c ≠ 0 → v p (algebraMap ℂ K c) = (0 : ℤ)
  local_lower : ∀ p f (k : ℤ), v p f = (k : WithTop ℤ) →
    ((k - 1 : ℤ) : WithTop ℤ) ≤ v p (D f / D (u p))
  local_exact : ∀ p f (k : ℤ), v p f = (k : WithTop ℤ) → k ≠ 0 →
    v p (D f / D (u p)) = ((k - 1 : ℤ) : WithTop ℤ)
  local_regular : ∀ p f, (0 : WithTop ℤ) ≤ v p f →
    (0 : WithTop ℤ) ≤ v p (D f / D (u p))
  m : Place → ℤ
  infinity_exists : ∃ p, infinity p
  m_pos : ∀ p, infinity p → 0 < m p
  t_infinity : ∀ p, infinity p → v p t = ((-m p : ℤ) : WithTop ℤ)
  t_regular : ∀ p, ¬ infinity p → (0 : WithTop ℤ) ≤ v p t
  rigidity : ∀ f : K, (∀ p, (0 : WithTop ℤ) ≤ v p f) →
    (∃ p, infinity p ∧ (0 : WithTop ℤ) < v p f) → f = 0

/-- A finite sum of branch monomials with the prescribed ramification
orders. The natural-number indices label branches and their exponents. -/
structure BranchPrimitive {K : Type} [Field K] [Algebra ℂ K]
    {D : Derivation ℂ K K} {t : K} (C : CurveOrders K D t) (A : K) : Prop where
  data : ∃ (S : Finset ℕ) (x : ℕ → K) (c : ℕ → ℂ) (k n : ℕ → ℕ),
    A = (∑ i ∈ S, algebraMap ℂ K (c i) * x i ^ k i) ∧
    (∀ i ∈ S, k i < n i) ∧
    (∀ p, ¬ C.infinity p → ∀ i ∈ S, (0 : WithTop ℤ) ≤ C.v p (x i)) ∧
    (∀ p, C.infinity p → ∀ i ∈ S, ∃ l : ℤ,
      C.v p (x i) = (l : WithTop ℤ) ∧ (n i : ℤ) * l = -C.m p)

namespace BranchPrimitive

variable {K : Type} [Field K] [Algebra ℂ K]
  {D : Derivation ℂ K K} {t A : K} {C : CurveOrders K D t}

/-- The finite branch sum is regular at finite places and has pole order
strictly less than that of (t) at infinity. -/
theorem bounds (br : BranchPrimitive C A) :
    (∀ p, ¬ C.infinity p → (0 : WithTop ℤ) ≤ C.v p A) ∧
    (∀ p, C.infinity p → ((-C.m p : ℤ) : WithTop ℤ) < C.v p A) := by
  classical
  obtain ⟨S, x, c, k, n, hA, hkn, hreg, hinf⟩ := br.data
  constructor
  · intro p hp
    rw [hA]
    apply Finset.sum_induction _ (fun y : K => (0 : WithTop ℤ) ≤ C.v p y)
    · intro a b ha hb
      exact le_trans (le_min ha hb) ((C.v p).map_add a b)
    · simp
    · intro i hi
      by_cases hc : c i = 0
      · simp [hc]
      · rw [AddValuation.map_mul, C.constant_order p _ hc, WithTop.coe_zero, zero_add,
          AddValuation.map_pow]
        exact nsmul_nonneg (hreg p hp i hi) _
  · intro p hp
    rw [hA]
    apply Finset.sum_induction _ (fun y : K => ((-C.m p : ℤ) : WithTop ℤ) < C.v p y)
    · intro a b ha hb
      exact lt_of_lt_of_le (lt_min ha hb) ((C.v p).map_add a b)
    · simp
      change ((-C.m p : ℤ) : WithTop ℤ) < ⊤
      exact WithTop.coe_lt_top _
    · intro i hi
      by_cases hc : c i = 0
      · simp [hc]
        change ((-C.m p : ℤ) : WithTop ℤ) < ⊤
        exact WithTop.coe_lt_top _
      · obtain ⟨l, hl, hnl⟩ := hinf p hp i hi
        have hn : 0 < (n i : ℤ) := by
          exact_mod_cast (lt_of_le_of_lt (Nat.zero_le (k i)) (hkn i hi))
        have hlneg : l < 0 := by
          by_contra hn'
          have hh := mul_nonneg (le_of_lt hn) (le_of_not_gt hn')
          have hm := C.m_pos p hp
          omega
        have hk : (k i : ℤ) < (n i : ℤ) := by exact_mod_cast hkn i hi
        have hkl : -C.m p < (k i : ℤ) * l := by
          have hh := mul_lt_mul_of_neg_right hk hlneg
          omega
        rw [AddValuation.map_mul, C.constant_order p _ hc, WithTop.coe_zero, zero_add,
          AddValuation.map_pow, hl, ← WithTop.coe_nsmul, nsmul_eq_mul]
        exact_mod_cast hkl

end BranchPrimitive

namespace CurveOrders

variable {K : Type} [Field K] [Algebra ℂ K]
  {D : Derivation ℂ K K} {t A : K} (C : CurveOrders K D t)

/-- Coefficient of the differential of a function in the local parameter. -/
def localD (p : C.Place) (f : K) : K := D f / D (C.u p)

/-- The local coefficient of the differential equation. -/
private theorem local_equation (ξ : ℂ) (h : K)
    (heq : D h + algebraMap ℂ K ξ * h = -(D A)) (p : C.Place) :
    C.localD p h + algebraMap ℂ K ξ * h * C.localD p t + C.localD p A = 0 := by
  unfold localD
  rw [C.dt]
  have heq' : D h + algebraMap ℂ K ξ * h + D A = 0 := by rw [heq]; ring
  calc
    D h / D (C.u p) + algebraMap ℂ K ξ * h * (1 / D (C.u p)) +
        D A / D (C.u p) = (D h + algebraMap ℂ K ξ * h + D A) / D (C.u p) := by
          ring
    _ = 0 := by rw [heq', zero_div]

private theorem A_differential_infinity
    (hAinf : ∀ p, C.infinity p → ((-C.m p : ℤ) : WithTop ℤ) < C.v p A)
    (p : C.Place) (hp : C.infinity p) :
    ((-C.m p : ℤ) : WithTop ℤ) ≤ C.v p (C.localD p A) := by
  by_cases hA : A = 0
  · simp [localD, hA]
  · obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.mp ((C.v p).ne_top_iff.mpr hA)
    have hmk : -C.m p < k := by
      have hx := hAinf p hp
      rw [← hk] at hx
      exact_mod_cast hx
    have hle : -C.m p ≤ k - 1 := by omega
    exact le_trans (by exact_mod_cast hle) (C.local_lower p A k hk.symm)

/-- The jump equation has no nonzero solution with the prescribed geometric
inputs. In particular the inhomogeneous differential must vanish. -/
theorem eliminate (C : CurveOrders K D t)
    (hAreg : ∀ p, ¬ C.infinity p → (0 : WithTop ℤ) ≤ C.v p A)
    (hAinf : ∀ p, C.infinity p → ((-C.m p : ℤ) : WithTop ℤ) < C.v p A)
    (ξ : ℂ) (hξ : ξ ≠ 0) (h : K)
    (heq : D h + algebraMap ℂ K ξ * h = -(D A)) : D A = 0 := by
  have hc : ∀ p, C.v p (algebraMap ℂ K ξ) = (0 : WithTop ℤ) := by
    intro p
    exact C.constant_order p ξ hξ
  have heql : ∀ p, C.localD p h + algebraMap ℂ K ξ * h * C.localD p t +
      C.localD p A = 0 := C.local_equation ξ h heq
  have hzero : h = 0 := by
    apply jump_zero_of_local_orders_and_projective_rigidity
      C.v C.infinity C.m h (fun p => C.localD p h)
      (fun p => algebraMap ℂ K ξ * h * C.localD p t)
      (fun p => C.localD p A) heql C.infinity_exists C.m_pos
    · intro p hp k hk hkneg
      have hd := C.local_exact p h k hk (ne_of_lt hkneg)
      have ht := C.local_regular p t (C.t_regular p hp)
      have ha := C.local_regular p A (hAreg p hp)
      refine ⟨hd, ?_, ha⟩
      rw [AddValuation.map_mul, AddValuation.map_mul, hc p, hk, zero_add]
      exact le_add_of_nonneg_right ht
    · intro p hp k hk hkneg
      have hd := C.local_lower p h k hk
      have ht := C.local_exact p t (-C.m p) (C.t_infinity p hp)
        (neg_ne_zero.mpr (ne_of_gt (C.m_pos p hp)))
      refine ⟨hd, ?_, C.A_differential_infinity hAinf p hp⟩
      rw [AddValuation.map_mul, AddValuation.map_mul, hc p, hk, zero_add]
      change C.v p (D t / D (C.u p)) = _ at ht
      change (k : WithTop ℤ) + C.v p (D t / D (C.u p)) = _
      rw [ht, ← WithTop.coe_add]
      congr 1
      omega
    · exact C.rigidity
  rw [hzero, map_zero, mul_zero, add_zero] at heq
  exact neg_eq_zero.mp heq.symm

/-- Eliminate a jump with a primitive given by finite branch monomials. -/
theorem eliminate_branch (C : CurveOrders K D t) {A : K}
    (br : BranchPrimitive C A) (ξ : ℂ) (hξ : ξ ≠ 0) (h : K)
    (heq : D h + algebraMap ℂ K ξ * h = -(D A)) : D A = 0 :=
  C.eliminate br.bounds.1 br.bounds.2 ξ hξ h heq

#print axioms eliminate
#print axioms eliminate_branch
#print axioms BranchPrimitive.bounds
end CurveOrders
end EitIa
