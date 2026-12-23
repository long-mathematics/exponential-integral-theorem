import EitIa.AlgebraicEval

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- Finite sums of algebraic complex numbers remain algebraic. -/
theorem algebraic_finset_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ)
    (hf : ∀ i ∈ s, IsAlgebraic ℚ (f i)) :
    IsAlgebraic ℚ (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp; exact isAlgebraic_zero
  | @insert i s hi ih =>
      rw [Finset.sum_insert hi]
      exact (hf i (Finset.mem_insert_self i s)).add
        (ih (fun j hj => hf j (Finset.mem_insert_of_mem hj)))

/-- Coefficientwise algebraicity is preserved by polynomial multiplication. -/
theorem polynomial_coefficients_algebraic_mul
    (p q : Polynomial ℂ)
    (hp : ∀ n, IsAlgebraic ℚ (p.coeff n))
    (hq : ∀ n, IsAlgebraic ℚ (q.coeff n)) :
    ∀ n, IsAlgebraic ℚ ((p * q).coeff n) := by
  intro n
  rw [Polynomial.coeff_mul]
  induction Finset.HasAntidiagonal.antidiagonal n using Finset.induction_on with
  | empty => exact isAlgebraic_zero
  | @insert ij s hij ih =>
      rw [Finset.sum_insert hij]
      exact (hp ij.1).mul (hq ij.2) |>.add ih

/-- Coefficientwise algebraicity is preserved by polynomial powers. -/
theorem polynomial_coefficients_algebraic_pow
    (p : Polynomial ℂ) (hp : ∀ n, IsAlgebraic ℚ (p.coeff n)) :
    ∀ m n, IsAlgebraic ℚ ((p ^ m).coeff n) := by
  intro m
  induction m with
  | zero =>
      intro n
      by_cases hn : n = 0
      · subst n
        simpa using (isAlgebraic_one : IsAlgebraic ℚ (1 : ℂ))
      · simpa [Polynomial.coeff_one, hn] using (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))
  | succ m ih =>
      intro n
      rw [pow_succ]
      exact polynomial_coefficients_algebraic_mul (p ^ m) p ih hp n

/-- An algebraic polynomial primitive of a polynomial: termwise integration
with the constant of integration fixed to zero. -/
def polynomialPrimitive (p : Polynomial ℂ) : Polynomial ℂ :=
  p.sum fun n a => Polynomial.monomial (n + 1) (a / (n + 1 : ℂ))

theorem derivative_polynomialPrimitive (p : Polynomial ℂ) :
    (polynomialPrimitive p).derivative = p := by
  classical
  unfold polynomialPrimitive
  rw [Polynomial.sum_def, Polynomial.derivative_sum]
  simp_rw [Polynomial.derivative_monomial_succ]
  have hcoef (n : ℕ) :
      p.coeff n / (n + 1 : ℂ) * (n + 1 : ℂ) = p.coeff n := by
    exact div_mul_cancel₀ _ (by exact_mod_cast Nat.succ_ne_zero n)
  simp_rw [hcoef]
  exact p.as_sum_support.symm

/-- If the coefficients of a complex polynomial are algebraic, then the
coefficients of its chosen primitive are algebraic as well. -/
theorem polynomialPrimitive_coefficients_algebraic
    (p : Polynomial ℂ) (hp : ∀ n, IsAlgebraic ℚ (p.coeff n)) :
    ∀ n, IsAlgebraic ℚ ((polynomialPrimitive p).coeff n) := by
  classical
  intro k
  unfold polynomialPrimitive
  rw [Polynomial.coeff_sum, Polynomial.sum_def]
  refine algebraic_finset_sum p.support
    (fun i => (Polynomial.monomial (i + 1) (p.coeff i / (i + 1 : ℂ))).coeff k) ?_
  intro i hi
  by_cases hk : k = i + 1
  · subst k
    have hdenInv : IsAlgebraic ℚ ((i + 1 : ℂ)⁻¹) := by
      have h := isAlgebraic_algebraMap (R := ℚ) (A := ℂ) ((i + 1 : ℚ)⁻¹)
      simpa using h
    simp only [Polynomial.coeff_monomial]
    simpa [div_eq_mul_inv] using (hp i).mul hdenInv
  · have hk' : i + 1 ≠ k := Ne.symm hk
    simpa [Polynomial.coeff_monomial, hk'] using
      (isAlgebraic_zero : IsAlgebraic ℚ (0 : ℂ))

/-- The polynomial line integral is the endpoint difference of its algebraic
primitive. -/
theorem polynomial_segment_integral_eq_primitive
    (p : Polynomial ℂ) (A B : ℂ) :
    (∫ t : ℝ in (0 : ℝ)..1,
      (B - A) * p.eval (A + (t : ℂ) * (B - A))) =
      (polynomialPrimitive p).eval B - (polynomialPrimitive p).eval A := by
  let path : ℝ → ℂ := fun t => A + (t : ℂ) * (B - A)
  let F : ℝ → ℂ := fun t => (polynomialPrimitive p).eval (path t)
  have hpath (t : ℝ) : HasDerivAt path (B - A) t := by
    dsimp [path]
    simpa [mul_comm, mul_one] using
      (((hasDerivAt_id (t : ℂ)).comp_ofReal).const_mul (B - A)).const_add A
  have hderiv (t : ℝ) :
      HasDerivAt F ((B - A) * p.eval (path t)) t := by
    dsimp [F]
    have h := (polynomialPrimitive p).hasDerivAt (path t) |>.scomp t (hpath t)
    convert h using 1
    · rfl
    · rw [derivative_polynomialPrimitive]
      ring
  have hint : IntervalIntegrable
      (fun t : ℝ => (B - A) * p.eval (path t)) MeasureTheory.volume 0 1 := by
    apply Continuous.intervalIntegrable
    change Continuous (fun t : ℝ => (B - A) * p.eval (A + (t : ℂ) * (B - A)))
    fun_prop
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => hderiv t) hint]
  simp [F, path]

/-- Algebraic-coefficient polynomials have algebraic segment integrals between
algebraic complex endpoints. -/
theorem algebraic_polynomial_segment_integral
    (p : Polynomial ℂ) (A B : ℂ)
    (hp : ∀ n, IsAlgebraic ℚ (p.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    IsAlgebraic ℚ
      (∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * p.eval (A + (t : ℂ) * (B - A))) := by
  rw [polynomial_segment_integral_eq_primitive]
  have hprim := polynomialPrimitive_coefficients_algebraic p hp
  exact (isAlgebraic_eval_of_coeff (polynomialPrimitive p) B hprim hB).sub
    (isAlgebraic_eval_of_coeff (polynomialPrimitive p) A hprim hA)

/-- Every polynomial segment moment has an algebraic value when the phase,
amplitude, and endpoints are algebraic. -/
theorem algebraic_polynomial_segment_moment
    (q s : Polynomial ℂ) (A B : ℂ) (m : ℕ)
    (hq : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (hs : ∀ n, IsAlgebraic ℚ (s.coeff n))
    (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    IsAlgebraic ℚ
      (∫ t : ℝ in (0 : ℝ)..1,
        (B - A) * s.eval (A + (t : ℂ) * (B - A)) *
          q.eval (A + (t : ℂ) * (B - A)) ^ m) := by
  let p := s * q ^ m
  have hp : ∀ n, IsAlgebraic ℚ (p.coeff n) := by
    intro n
    dsimp [p]
    exact polynomial_coefficients_algebraic_mul s (q ^ m) hs
      (polynomial_coefficients_algebraic_pow q hq m) n
  simpa [p, Polynomial.eval_mul, Polynomial.eval_pow, mul_assoc] using
    algebraic_polynomial_segment_integral p A B hp hA hB

#print axioms algebraic_polynomial_segment_moment
end EitIa
