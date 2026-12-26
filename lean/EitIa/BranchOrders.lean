import EitIa.CurveOrders

noncomputable section
namespace EitIa

variable {K : Type} [Field K] [Algebra ℂ K]
  {D : Derivation ℂ K K} {t : K} (C : CurveOrders K D t)

private theorem monomial_order (p : C.Place) (a : ℂ) (ha : a ≠ 0)
    (x : K) (l : ℤ) (hl : C.v p x = (l : WithTop ℤ)) (i : ℕ) :
    C.v p (a • x ^ i) = (((i : ℤ) * l : ℤ) : WithTop ℤ) := by
  rw [Algebra.smul_def, AddValuation.map_mul, C.constant_order p a ha,
    WithTop.coe_zero, zero_add, AddValuation.map_pow, hl,
    ← WithTop.coe_nsmul, nsmul_eq_mul]

private theorem polynomial_regular (p : C.Place) (x : K)
    (hx : (0 : WithTop ℤ) ≤ C.v p x) (q : Polynomial ℂ) :
    (0 : WithTop ℤ) ≤ C.v p (Polynomial.aeval x q) := by
  classical
  rw [Polynomial.aeval_eq_sum_range]
  apply (C.v p).map_le_sum
  intro i hi
  by_cases hc : q.coeff i = 0
  · simp [hc]
  · rw [Algebra.smul_def, AddValuation.map_mul, C.constant_order p _ hc,
      WithTop.coe_zero, zero_add, AddValuation.map_pow]
    exact nsmul_nonneg hx _

private theorem polynomial_pole (p : C.Place) (x : K) (l : ℤ)
    (hl : C.v p x = (l : WithTop ℤ)) (hlneg : l < 0)
    (q : Polynomial ℂ) (hq : q ≠ 0) :
    C.v p (Polynomial.aeval x q) = ((((q.natDegree : ℤ) * l) : ℤ) : WithTop ℤ) := by
  classical
  have hc : q.coeff q.natDegree ≠ 0 := by
    rw [Polynomial.coeff_natDegree]
    exact Polynomial.leadingCoeff_ne_zero.mpr hq
  have hlast := monomial_order C p _ hc x l hl q.natDegree
  rw [Polynomial.aeval_eq_sum_range, Finset.sum_range_succ]
  have hsum : ((((q.natDegree : ℤ) * l) : ℤ) : WithTop ℤ) <
      C.v p (∑ i ∈ Finset.range q.natDegree, q.coeff i • x ^ i) := by
    apply (C.v p).map_lt_sum (WithTop.coe_ne_top)
    intro i hi
    by_cases hc' : q.coeff i = 0
    · simp [hc']
      change (((q.natDegree : ℤ) * l : ℤ) : WithTop ℤ) < ⊤
      exact WithTop.coe_lt_top _
    · rw [monomial_order C p _ hc' x l hl i]
      have hi' : (i : ℤ) < (q.natDegree : ℤ) := by
        exact_mod_cast (Finset.mem_range.mp hi)
      exact_mod_cast (mul_lt_mul_of_neg_right hi' hlneg)
  rw [(C.v p).map_add_eq_of_lt_right (by rw [hlast]; exact hsum), hlast]

/-- A polynomial branch over the (t)-line supplies the order hypotheses
of a finite branch primitive. -/
theorem branchPrimitive_of_polynomial (S : Finset ℕ) (x : ℕ → K)
    (c : ℕ → ℂ) (k : ℕ → ℕ) (q : ℕ → Polynomial ℂ)
    (hq : ∀ i ∈ S, Polynomial.aeval (x i) (q i) = t)
    (hk : ∀ i ∈ S, k i < (q i).natDegree) :
    BranchPrimitive C (∑ i ∈ S, algebraMap ℂ K (c i) * x i ^ k i) := by
  classical
  have hq0 : ∀ i ∈ S, q i ≠ 0 := by
    intro i hi he
    have := hk i hi
    simp [he] at this
  refine ⟨⟨S, x, c, k, fun i => (q i).natDegree, rfl, hk, ?_, ?_⟩⟩
  · intro p hp i hi
    by_contra hn
    have hneg : C.v p (x i) < 0 := lt_of_not_ge hn
    have htop : C.v p (x i) ≠ ⊤ := ne_of_lt (lt_of_lt_of_le hneg le_top)
    obtain ⟨l, hl⟩ := WithTop.ne_top_iff_exists.mp htop
    have hlneg : l < 0 := by
      rw [← hl] at hneg
      exact_mod_cast hneg
    have he := polynomial_pole C p (x i) l hl.symm hlneg (q i) (hq0 i hi)
    rw [hq i hi] at he
    have hm : 0 < ((q i).natDegree : ℤ) := by
      exact_mod_cast (lt_of_le_of_lt (Nat.zero_le _) (hk i hi))
    have hlt : (((((q i).natDegree : ℤ) * l) : ℤ) : WithTop ℤ) < 0 := by
      exact_mod_cast (mul_neg_of_pos_of_neg hm hlneg)
    have hr := C.t_regular p hp
    rw [he] at hr
    exact (not_lt_of_ge hr) hlt
  · intro p hp i hi
    have hneg : C.v p (x i) < 0 := by
      by_contra hn
      have hr := polynomial_regular C p (x i) (le_of_not_gt hn) (q i)
      rw [hq i hi, C.t_infinity p hp] at hr
      have hm := C.m_pos p hp
      have : ¬ (0 : WithTop ℤ) ≤ ((-C.m p : ℤ) : WithTop ℤ) := by
        exact_mod_cast (not_le_of_gt (neg_lt_zero.mpr hm))
      exact this hr
    have htop : C.v p (x i) ≠ ⊤ := ne_of_lt (lt_of_lt_of_le hneg le_top)
    obtain ⟨l, hl⟩ := WithTop.ne_top_iff_exists.mp htop
    have hlneg : l < 0 := by
      rw [← hl] at hneg
      exact_mod_cast hneg
    have he := polynomial_pole C p (x i) l hl.symm hlneg (q i) (hq0 i hi)
    rw [hq i hi, C.t_infinity p hp] at he
    refine ⟨l, hl.symm, ?_⟩
    exact_mod_cast he.symm

#print axioms branchPrimitive_of_polynomial
end EitIa
