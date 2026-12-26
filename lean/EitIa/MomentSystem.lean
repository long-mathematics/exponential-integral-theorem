import EitIa.AlgebraicMoment

open scoped Polynomial BigOperators Interval

noncomputable section
namespace EitIa

/-- Finite sums in the polynomial amplitude commute with the weighted
segment integral. -/
theorem weightedExpSegment_sum {ι : Type*} (J : Finset ι)
    (q : Polynomial ℂ) (s : ι → Polynomial ℂ) (A B z : ℂ) :
    weightedExpSegment q (∑ i ∈ J, s i) A B z =
      ∑ i ∈ J, weightedExpSegment q (s i) A B z := by
  classical
  induction J using Finset.induction_on with
  | empty => simp [weightedExpSegment]
  | @insert i J hi ih =>
      simp only [Finset.sum_insert hi]
      rw [weightedExpSegment_add, ih]

/-- A polynomial of degree below `n` gives a linear combination of the
first `n` monomial moments. -/
theorem weightedExpSegment_as_moments (q p : Polynomial ℂ) (n : ℕ)
    (hn : p.natDegree < n) (A B z : ℂ) :
    weightedExpSegment q p A B z =
      ∑ i ∈ Finset.range n, p.coeff i *
        weightedExpSegment q (Polynomial.X ^ i) A B z := by
  conv_lhs => rw [p.as_sum_range_C_mul_X_pow' hn]
  rw [weightedExpSegment_sum]
  apply Finset.sum_congr rfl
  intro i hi
  exact weightedExpSegment_C_mul q (Polynomial.X ^ i) (p.coeff i) A B z

/-- Each of the `deg(q)-1` basic moments satisfies the finite differential
relation used in the paper. The polynomial coefficients are algebraic and
are chosen uniformly for all endpoints and parameters. -/
theorem finite_moment_differential_relation
    (q : Polynomial ℂ) (k : ℕ) (hq : 2 ≤ q.natDegree)
    (hk : k < q.natDegree - 1)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∃ g r : Polynomial ℂ,
      (∀ n, IsAlgebraic ℚ (g.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (r.coeff n)) ∧
      (∀ n, IsAlgebraic ℚ (g.derivative.coeff n)) ∧
      ∀ A B z : ℂ,
        (∑ i ∈ Finset.range (q.natDegree - 1), g.derivative.coeff i *
          weightedExpSegment q (Polynomial.X ^ i) A B z) +
        z * (deriv (fun w => weightedExpSegment q (Polynomial.X ^ k) A B w) z -
          ∑ i ∈ Finset.range (q.natDegree - 1), r.coeff i *
            weightedExpSegment q (Polynomial.X ^ i) A B z) =
          g.eval B * Complex.exp (z * q.eval B) -
            g.eval A * Complex.exp (z * q.eval A) := by
  obtain ⟨g, r, hdiv, hg, hgd, hr, hgalg, hralg, hrelation⟩ :=
    algebraic_segment_moment_differential_reduction q k hq hqalg
  have hgdlt : g.derivative.natDegree < q.natDegree - 1 := lt_of_le_of_lt hgd hk
  have hrlt : r.natDegree < q.natDegree - 1 := by
    by_cases hr0 : r = 0
    · simp [hr0]
      omega
    · exact (Polynomial.natDegree_lt_iff_degree_lt hr0).mpr hr
  have hgalgderiv : ∀ n, IsAlgebraic ℚ (g.derivative.coeff n) := by
    intro n
    rw [Polynomial.coeff_derivative]
    apply (hgalg (n + 1)).mul
    simpa only [Nat.cast_add, Nat.cast_one] using (isAlgebraic_natCast (R := ℚ) (A := ℂ) (n + 1))
  refine ⟨g, r, hgalg, hralg, hgalgderiv, ?_⟩
  intro A B z
  have h := hrelation A B z
  rw [weightedExpSegment_as_moments q g.derivative _ hgdlt,
    weightedExpSegment_as_moments q r _ hrlt] at h
  exact h

#print axioms finite_moment_differential_relation
end EitIa
