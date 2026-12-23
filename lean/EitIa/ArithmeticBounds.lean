import Mathlib

noncomputable section
namespace EitIa

/-- A single least common multiple clears every positive integer denominator
up to `N`. -/
theorem denominator_dvd_lcmUpto {d N : ℕ} (hd : 1 ≤ d) (hN : d ≤ N) :
    d ∣ Nat.lcmUpto N := by
  unfold Nat.lcmUpto
  exact Finset.dvd_lcm (Finset.mem_Icc.mpr ⟨hd, hN⟩)

/-- Chebyshev's explicit upper bound supplies a uniform exponential bound on
the lcm of all denominators up to `N`. -/
theorem lcmUpto_le_exponential (N : ℕ) :
    (Nat.lcmUpto N : ℝ) ≤ (Real.exp (Real.log 4 + 4)) ^ N := by
  have hlog : Real.log (Nat.lcmUpto N : ℝ) ≤ (Real.log 4 + 4) * N := by
    rw [← Chebyshev.psi_eq_log_lcmUpto]
    exact Chebyshev.psi_le_const_mul_self (by positivity)
  have hexp := Real.exp_le_exp.mpr hlog
  rw [Real.exp_log (by exact_mod_cast Nat.lcmUpto_pos N)] at hexp
  simpa only [mul_comm (Real.log 4 + 4) (N : ℝ), Real.exp_nat_mul] using hexp

/-- If all primitive denominators through index `m` are at most
`C(m+1)`, their common lcm is bounded exponentially in `m+1`. -/
theorem lcmUpto_linear_le_exponential (C m : ℕ) :
    (Nat.lcmUpto (C * (m + 1)) : ℝ) ≤
      ((Real.exp (Real.log 4 + 4)) ^ C) ^ (m + 1) := by
  simpa only [← pow_mul] using lcmUpto_le_exponential (C * (m + 1))

#print axioms lcmUpto_linear_le_exponential
#print axioms denominator_dvd_lcmUpto
#print axioms lcmUpto_le_exponential
end EitIa
