import EitIa.Pole

noncomputable section
namespace EitIa

/-- Given the local finite-point order estimates and the differential equation,
`h` has nonnegative order. The three differential terms are represented in a
common local one-form basis, so their coefficients lie in the same field. -/
theorem finite_equation_forces_regular {K : Type*} [Field K]
    (v : AddValuation K (WithTop ℤ)) (h dh hdt dA : K)
    (heq : dh + hdt + dA = 0)
    (hlocal : ∀ k : ℤ, v h = (k : WithTop ℤ) → k < 0 →
      v dh = (k - 1 : ℤ) ∧ (k : WithTop ℤ) ≤ v hdt ∧
        (0 : WithTop ℤ) ≤ v dA) :
    (0 : WithTop ℤ) ≤ v h := by
  by_contra hn
  have hn' : v h < 0 := lt_of_not_ge hn
  have htop : v h ≠ ⊤ := ne_of_lt (lt_of_lt_of_le hn' le_top)
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.mp htop
  have hkneg : k < 0 := by
    rw [← hk] at hn'
    exact_mod_cast hn'
  obtain ⟨hdh, hhdt, hdA⟩ := hlocal k hk.symm hkneg
  exact finite_differential_equation_impossible v k hkneg dh hdt dA hdh hhdt hdA heq

/-- Given the local order estimates above a pole of `t`, the differential
equation forces `h` to have strictly positive order there. -/
theorem infinity_equation_forces_vanishing {K : Type*} [Field K]
    (v : AddValuation K (WithTop ℤ)) (m : ℤ) (hm : 0 < m)
    (h dh hdt dA : K) (heq : dh + hdt + dA = 0)
    (hlocal : ∀ k : ℤ, v h = (k : WithTop ℤ) → k ≤ 0 →
      (k - 1 : WithTop ℤ) ≤ v dh ∧ v hdt = (k - m - 1 : ℤ) ∧
        (-m : WithTop ℤ) ≤ v dA) :
    (0 : WithTop ℤ) < v h := by
  by_contra hn
  have hn' : v h ≤ 0 := le_of_not_gt hn
  have htop : v h ≠ ⊤ := by
    intro htop
    rw [htop] at hn'
    simp at hn'
  obtain ⟨k, hk⟩ := WithTop.ne_top_iff_exists.mp htop
  have hkneg : k ≤ 0 := by
    rw [← hk] at hn'
    exact_mod_cast hn'
  obtain ⟨hdh, hhdt, hdA⟩ := hlocal k hk.symm hkneg
  exact pole_differential_equation_impossible v m k hm hkneg dh hdt dA hdh hhdt hdA heq

/-- Global no-jump deduction from local bounds and the usual projective
rigidity principle: a function regular at every place and vanishing at an
infinity place is zero. The hypotheses describe local order estimates and
express differential forms in a common local basis. No analytic jump or
curve construction is assumed to have been formalized here. -/
theorem jump_zero_of_local_orders_and_projective_rigidity
    {K P : Type*} [Field K]
    (v : P → AddValuation K (WithTop ℤ)) (infinity : P → Prop)
    (m : P → ℤ) (h : K) (dh hdt dA : P → K)
    (heq : ∀ p, dh p + hdt p + dA p = 0)
    (hinf : ∃ p, infinity p)
    (hm : ∀ p, infinity p → 0 < m p)
    (hfinite : ∀ p, ¬ infinity p → ∀ k : ℤ,
      v p h = (k : WithTop ℤ) → k < 0 →
      v p (dh p) = (k - 1 : ℤ) ∧ (k : WithTop ℤ) ≤ v p (hdt p) ∧
        (0 : WithTop ℤ) ≤ v p (dA p))
    (hinfinite : ∀ p, infinity p → ∀ k : ℤ,
      v p h = (k : WithTop ℤ) → k ≤ 0 →
      (k - 1 : WithTop ℤ) ≤ v p (dh p) ∧
        v p (hdt p) = (k - m p - 1 : ℤ) ∧
        (-m p : WithTop ℤ) ≤ v p (dA p))
    (hprojective : ∀ f : K, (∀ p, (0 : WithTop ℤ) ≤ v p f) →
      (∃ p, infinity p ∧ (0 : WithTop ℤ) < v p f) → f = 0) : h = 0 := by
  classical
  have hvanish : ∀ p, infinity p → (0 : WithTop ℤ) < v p h := by
    intro p hp
    exact infinity_equation_forces_vanishing (v p) (m p) (hm p hp)
      h (dh p) (hdt p) (dA p) (heq p) (hinfinite p hp)
  have hregular : ∀ p, (0 : WithTop ℤ) ≤ v p h := by
    intro p
    by_cases hp : infinity p
    · exact le_of_lt (hvanish p hp)
    · exact finite_equation_forces_regular (v p) h (dh p) (hdt p) (dA p)
        (heq p) (hfinite p hp)
  obtain ⟨p, hp⟩ := hinf
  exact hprojective h hregular ⟨p, hp, hvanish p hp⟩

#print axioms jump_zero_of_local_orders_and_projective_rigidity
#print axioms finite_equation_forces_regular
#print axioms infinity_equation_forces_vanishing
end EitIa
