import EitIa.AlgebraicMoments
import EitIa.NumberFieldData

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- Polynomial coefficients in an intermediate field remain in it after
multiplication. -/
theorem polynomial_coefficients_mem_mul
    (K : IntermediateField ℚ ℂ) (p q : Polynomial ℂ)
    (hp : ∀ n, p.coeff n ∈ K) (hq : ∀ n, q.coeff n ∈ K) :
    ∀ n, (p * q).coeff n ∈ K := by
  intro n
  rw [Polynomial.coeff_mul]
  exact K.sum_mem fun ij _ => K.mul_mem (hp ij.1) (hq ij.2)

/-- Polynomial coefficients in an intermediate field remain in it after
raising the polynomial to any natural power. -/
theorem polynomial_coefficients_mem_pow
    (K : IntermediateField ℚ ℂ) (p : Polynomial ℂ)
    (hp : ∀ n, p.coeff n ∈ K) :
    ∀ m n, (p ^ m).coeff n ∈ K := by
  intro m
  induction m with
  | zero =>
      intro n
      by_cases hn : n = 0
      · subst n
        simp
      · simp [Polynomial.coeff_one, hn]
  | succ m ih =>
      intro n
      rw [pow_succ, Polynomial.coeff_mul]
      exact K.sum_mem fun ij _ => K.mul_mem (ih ij.1) (hp ij.2)

/-- The coefficients of `polynomialPrimitive` remain in a fixed intermediate
field whenever the original polynomial's coefficients do. The only divisions
are by positive natural casts, which lie in every intermediate field over ℚ. -/
theorem polynomialPrimitive_coefficients_mem
    (K : IntermediateField ℚ ℂ) (p : Polynomial ℂ)
    (hp : ∀ n, p.coeff n ∈ K) :
    ∀ n, (polynomialPrimitive p).coeff n ∈ K := by
  classical
  intro k
  unfold polynomialPrimitive
  rw [Polynomial.coeff_sum, Polynomial.sum_def]
  refine K.sum_mem ?_
  intro i hi
  by_cases hk : k = i + 1
  · subst k
    simp only [Polynomial.coeff_monomial, Finsupp.single_eq_same]
    have hden : (i + 1 : ℂ) ∈ K := by
      simpa using K.natCast_mem (i + 1)
    exact K.div_mem (hp i) hden
  · have hk' : i + 1 ≠ k := Ne.symm hk
    simp [Polynomial.coeff_monomial, hk']

/-- Evaluation of a polynomial with coefficients in an intermediate field at
a point of that field remains in the same field. -/
theorem polynomial_eval_mem_intermediateField
    (K : IntermediateField ℚ ℂ) (p : Polynomial ℂ) (x : ℂ)
    (hp : ∀ n, p.coeff n ∈ K) (hx : x ∈ K) :
    p.eval x ∈ K := by
  classical
  rw [Polynomial.eval_eq_sum, Polynomial.sum_def]
  exact K.sum_mem fun n _ =>
    K.mul_mem (hp n) (by simpa using K.pow_mem hx (n : ℤ))

/-- If the phase and amplitude coefficients and both endpoints lie in a fixed
intermediate field over ℚ, then every polynomial segment moment lies in that
same field. The primitive and its evaluation use only field operations and
division by natural casts. -/
theorem polynomial_segment_moment_mem_intermediateField
    (K : IntermediateField ℚ ℂ) (q s : Polynomial ℂ) (A B : ℂ)
    (hq : ∀ n, q.coeff n ∈ K)
    (hs : ∀ n, s.coeff n ∈ K)
    (hA : A ∈ K) (hB : B ∈ K) :
    ∀ m : ℕ,
      (∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
          q.eval (A + (t : ℂ) * (B - A)) ^ m) ∈ K := by
  intro m
  let p := s * q ^ m
  have hp : ∀ n, p.coeff n ∈ K := by
    intro n
    dsimp [p]
    exact polynomial_coefficients_mem_mul K s (q ^ m) hs
      (polynomial_coefficients_mem_pow K q hq m) n
  have hprim := polynomialPrimitive_coefficients_mem K p hp
  have hI :
      (∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * p.eval (A + (t : ℂ) * (B - A))) ∈ K := by
    rw [polynomial_segment_integral_eq_primitive]
    exact K.sub_mem
      (polynomial_eval_mem_intermediateField K (polynomialPrimitive p) B
        hprim hB)
      (polynomial_eval_mem_intermediateField K (polynomialPrimitive p) A
        hprim hA)
  simpa [p, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc] using hI

/-- The common finite number field from `polynomial_data_in_number_field`
contains every moment of the corresponding phase and amplitude. -/
theorem polynomial_segment_moments_in_common_number_field
    (q s : Polynomial ℂ) (A B : ℂ)
    (hq : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hs : ∀ n, IsAlgebraic ℚ (s.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
      (∀ n, q.coeff n ∈ K) ∧ (∀ n, s.coeff n ∈ K) ∧ A ∈ K ∧ B ∈ K ∧
      ∀ m : ℕ,
        (∫ t : ℝ in (0 : ℝ)..1,
          (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
            q.eval (A + (t : ℂ) * (B - A)) ^ m) ∈ K := by
  obtain ⟨K, hK, hqK, hsK, hAK, hBK⟩ :=
    polynomial_data_in_number_field q s A B hq hs hA hB
  exact ⟨K, hK, hqK, hsK, hAK, hBK,
    polynomial_segment_moment_mem_intermediateField K q s A B hqK hsK hAK hBK⟩

end EitIa

#print axioms EitIa.polynomial_segment_moment_mem_intermediateField
#print axioms EitIa.polynomial_segment_moments_in_common_number_field
