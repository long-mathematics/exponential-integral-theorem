import EitIa.ArithmeticBounds

noncomputable section
namespace EitIa

/-- Clearing a single rational denominator by `lcmUpto` preserves integrality
after multiplication by an algebraic integer. This is the term-level step
needed for the finite sum defining an evaluated polynomial primitive. -/
theorem integral_lcm_mul_division
    (c x : ℂ) (d N : ℕ) (hd : 1 ≤ d) (hdN : d ≤ N)
    (hc : IsIntegral ℤ c) (hx : IsIntegral ℤ x) :
    IsIntegral ℤ ((Nat.lcmUpto N : ℂ) * (c / (d : ℂ)) * x) := by
  have hdiv : d ∣ Nat.lcmUpto N := denominator_dvd_lcmUpto hd hdN
  obtain ⟨k, hk⟩ := hdiv
  have hEq :
      (Nat.lcmUpto N : ℂ) * (c / (d : ℂ)) * x = (k : ℂ) * c * x := by
    rw [hk, Nat.cast_mul]
    have hdC : (d : ℂ) ≠ 0 := by
      exact_mod_cast (Nat.ne_of_gt (lt_of_lt_of_le Nat.zero_lt_one hd))
    field_simp
  rw [hEq]
  exact (isIntegral_natCast k).mul hc |>.mul hx

#print axioms integral_lcm_mul_division

end EitIa
