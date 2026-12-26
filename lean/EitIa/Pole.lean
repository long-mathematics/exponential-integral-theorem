import Mathlib

noncomputable section
namespace EitIa

/-- A sum cannot vanish if one summand has strictly smaller order than the
other two. This cancellation principle is derived from Mathlib's standard
`AddValuation` rather than assumed as a separate valuation axiom. -/
theorem no_zero_sum_of_unique_minimum {K : Type*} [Field K]
    (v : AddValuation K (WithTop ℤ)) (x y z : K)
    (hxy : v y < v x) (hyz : v y < v z) : x + y + z ≠ 0 := by
  intro hsum
  have hxy' : v (x + y) = v y := v.map_add_eq_of_lt_right hxy
  have hyz' : v ((x + y) + z) = v y := by
    rw [v.map_add_eq_of_lt_left (by rw [hxy']; exact hyz), hxy']
  have hzero : v ((x + y) + z) = ⊤ := by
    rw [hsum, v.map_zero]
  have hy_top : v y < (⊤ : WithTop ℤ) := lt_of_lt_of_le hyz le_top
  rw [hyz'] at hzero
  exact (ne_of_lt hy_top) hzero

/-- At a finite value of `t`, a pole of `h` is impossible when `dt` and
`dA` are regular. A pole order `k < 0` makes `dh` have order `k - 1`, while
the product term has order at least `k` and `dA` has order at least zero. -/
theorem finite_differential_equation_impossible {K : Type*} [Field K]
    (v : AddValuation K (WithTop ℤ)) (k : ℤ) (hk : k < 0)
    (dh hdt dA : K)
    (hdh : v dh = (k - 1 : ℤ))
    (hhdt : (k : ℤ) ≤ v hdt)
    (hdA : (0 : ℤ) ≤ v dA) : dh + hdt + dA ≠ 0 := by
  have h1 : k - 1 < k := by omega
  have h2 : k - 1 < 0 := by omega
  have h1' : (k - 1 : WithTop ℤ) < (k : WithTop ℤ) := by exact_mod_cast h1
  have h2' : (k - 1 : WithTop ℤ) < (0 : WithTop ℤ) := by exact_mod_cast h2
  have hlowHdt : v dh < v hdt := by
    rw [hdh]
    exact lt_of_lt_of_le h1' hhdt
  have hlowA : v dh < v dA := by
    rw [hdh]
    exact lt_of_lt_of_le h2' hdA
  intro hsum
  have h := no_zero_sum_of_unique_minimum v hdt dh dA hlowHdt hlowA
  apply h
  calc
    hdt + dh + dA = dh + hdt + dA := by ring
    _ = 0 := hsum

/-- The valuation comparison at a pole of `t` in Paper Ia. Here `k` is the
order of the putative jump `h` and `m > 0` is the pole order of `t`.

The bounds model
`ord(dh) ≥ k - 1`, `ord(ξ h dt) = k - m - 1`, and
`ord(dA) ≥ -m`. The equality `dh + ξ h dt + λ dA = 0` is impossible because
the middle term has strictly smallest order. The geometric facts that produce
these bounds must be established separately on the algebraic curve. -/
theorem pole_differential_equation_impossible {K : Type*} [Field K]
    (v : AddValuation K (WithTop ℤ)) (m k : ℤ) (hm : 0 < m) (hk : k ≤ 0)
    (dh hdt dA : K)
    (hdh : (k - 1 : ℤ) ≤ v dh)
    (hhdt : v hdt = (k - m - 1 : ℤ))
    (hdA : (-m : ℤ) ≤ v dA) : dh + hdt + dA ≠ 0 := by
  have h1 : k - m - 1 < k - 1 := by omega
  have h2 : k - m - 1 < -m := by omega
  have h1' : (k - m - 1 : WithTop ℤ) < (k - 1 : WithTop ℤ) := by
    exact_mod_cast h1
  have h2' : (k - m - 1 : WithTop ℤ) < (-m : WithTop ℤ) := by
    exact_mod_cast h2
  have hlowDh : v hdt < v dh := by
    rw [hhdt]
    exact lt_of_lt_of_le h1' hdh
  have hlowA : v hdt < v dA := by
    rw [hhdt]
    exact lt_of_lt_of_le h2' hdA
  exact no_zero_sum_of_unique_minimum v dh hdt dA hlowDh hlowA

#print axioms no_zero_sum_of_unique_minimum
#print axioms finite_differential_equation_impossible
#print axioms pole_differential_equation_impossible

end EitIa
