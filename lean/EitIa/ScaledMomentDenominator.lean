import EitIa.ScaledPrimitive
import EitIa.ArithmeticBounds

open scoped Interval Polynomial

noncomputable section
namespace EitIa

/-- The common denominator obtained by applying the scaled primitive bound at
the maximal moment index `N`. -/
def polynomialSegmentMomentCommonDenominator
    (s q : Polynomial ℂ) (d N : ℕ) : ℕ :=
  d ^ ((N + 1) + (s.natDegree + N * q.natDegree) + 1) *
    Nat.lcmUpto (s.natDegree + N * q.natDegree + 1)

/-- The common denominator is positive whenever its coefficient-clearing
integer is positive. -/
theorem polynomialSegmentMomentCommonDenominator_pos
    (s q : Polynomial ℂ) (d N : ℕ) (hd : 1 ≤ d) :
    0 < polynomialSegmentMomentCommonDenominator s q d N := by
  unfold polynomialSegmentMomentCommonDenominator
  exact Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.lcmUpto_pos _)

/-- Multiplication by a natural multiple preserves algebraic integrality. -/
theorem integral_nat_multiple_of_dvd (u v : ℕ) (z : ℂ)
    (h : IsIntegral ℤ ((u : ℂ) * z)) (huv : u ∣ v) :
    IsIntegral ℤ ((v : ℂ) * z) := by
  obtain ⟨k, hk⟩ := huv
  have heq : (v : ℂ) * z = (u : ℂ) * z * (k : ℂ) := by
    rw [hk, Nat.cast_mul]
    ring
  rw [heq]
  exact h.mul (isIntegral_natCast k)

/-- One scaled denominator at the maximal index `N` clears every segment
moment of `s * q^m` for `m ≤ N`. -/
theorem integral_polynomial_segment_moments_with_common_denominator
    (s q : Polynomial ℂ) (A B : ℂ) (d N : ℕ)
    (hs : ∀ n, IsIntegral ℤ ((d : ℂ) * s.coeff n))
    (hq : ∀ n, IsIntegral ℤ ((d : ℂ) * q.coeff n))
    (hA : IsIntegral ℤ ((d : ℂ) * A))
    (hB : IsIntegral ℤ ((d : ℂ) * B)) :
    ∀ m ≤ N,
      IsIntegral ℤ
        ((polynomialSegmentMomentCommonDenominator s q d N : ℂ) *
          (∫ t : ℝ in (0 : ℝ)..1,
            (B - A) * (s * q ^ m).eval (A + (t : ℂ) * (B - A)))) := by
  intro m hm
  let rM := s.natDegree + m * q.natDegree
  let rN := s.natDegree + N * q.natDegree
  let eM := (m + 1) + rM + 1
  let eN := (N + 1) + rN + 1
  have hr : rM ≤ rN := by
    dsimp [rM, rN]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ hm) _
  have he : eM ≤ eN := by
    dsimp [eM, eN]
    omega
  have hidx : rM + 1 ≤ rN + 1 := by omega
  have hpow : d ^ eM ∣ d ^ eN := pow_dvd_pow d he
  have hlcm : Nat.lcmUpto (rM + 1) ∣ Nat.lcmUpto (rN + 1) :=
    Nat.lcmUpto_dvd_lcmUpto hidx
  have hdiv : d ^ eM * Nat.lcmUpto (rM + 1) ∣
      d ^ eN * Nat.lcmUpto (rN + 1) := Nat.mul_dvd_mul hpow hlcm
  have hbase := integral_scaled_lcm_mul_polynomial_segment_moment
    s q A B d m hs hq hA hB
  let Dm := d ^ eM * Nat.lcmUpto (rM + 1)
  have hmom : IsIntegral ℤ
      ((Dm : ℂ) *
        (∫ t : ℝ in (0 : ℝ)..1,
          (B - A) * (s * q ^ m).eval (A + (t : ℂ) * (B - A)))) := by
    simpa [Dm, eM, rM, Nat.cast_mul, Nat.cast_pow, mul_assoc] using hbase
  have hfinal := integral_nat_multiple_of_dvd Dm (d ^ eN * Nat.lcmUpto (rN + 1)) _
    hmom hdiv
  simpa [polynomialSegmentMomentCommonDenominator, eN, rN] using hfinal

/-- The maximal common denominator grows at most exponentially in the moment
cutoff. The degree-dependent constants are fixed by `s` and `q`. -/
theorem exists_natural_exponential_bound_polynomial_segment_common_denominator
    (s q : Polynomial ℂ) (d : ℕ) (hd : 1 ≤ d) :
    ∃ C : ℕ, 1 < C ∧
      ∀ N,
        (polynomialSegmentMomentCommonDenominator s q d N : ℝ) ≤
          (C : ℝ) ^ (N + 1) := by
  let K := q.natDegree + s.natDegree + 2
  let E : ℝ := Real.exp (Real.log 4 + 4)
  let B : ℝ := (d : ℝ) ^ K * E ^ K
  have hEpos : 0 < Real.log 4 + 4 := by
    have hlog : 0 ≤ Real.log 4 := Real.log_nonneg (by norm_num)
    linarith
  have hE : 1 < E := by
    dsimp [E]
    exact Real.one_lt_exp_iff.mpr hEpos
  have hdreal : (1 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have hKpos : 0 < K := by dsimp [K]; omega
  have hdK : (1 : ℝ) ≤ (d : ℝ) ^ K := one_le_pow₀ hdreal
  have hEK : 1 < E ^ K := one_lt_pow₀ hE (Nat.ne_of_gt hKpos)
  have hB : 1 < B := by
    dsimp [B]
    calc
      1 = 1 * 1 := by norm_num
      _ < 1 * E ^ K := by
        simpa using mul_lt_mul_of_pos_left hEK (by norm_num : 0 < (1 : ℝ))
      _ ≤ (d : ℝ) ^ K * E ^ K := mul_le_mul_of_nonneg_right hdK (by positivity)
  obtain ⟨C, hBC⟩ : ∃ C : ℕ, B < (C : ℝ) := exists_nat_gt B
  refine ⟨C, ?_, ?_⟩
  · exact_mod_cast lt_trans hB hBC
  · intro N
    let r := s.natDegree + N * q.natDegree
    let e := (N + 1) + r + 1
    have hq1K : q.natDegree + 1 ≤ K := by dsimp [K]; omega
    have hs1K : s.natDegree + 1 ≤ K := by dsimp [K]; omega
    have hs2K : s.natDegree + 2 ≤ K := by dsimp [K]; omega
    have hqK : q.natDegree ≤ K := by omega
    have hidx : r + 1 ≤ K * (N + 1) := by
      dsimp [r]
      calc
        s.natDegree + N * q.natDegree + 1 =
            N * q.natDegree + (s.natDegree + 1) := by omega
        _ ≤ N * K + K := Nat.add_le_add
          (Nat.mul_le_mul_left N hqK) hs1K
        _ = K * (N + 1) := by
          rw [Nat.mul_comm N K, Nat.mul_succ]
    have hexp : e ≤ K * (N + 1) := by
      dsimp [e, r]
      calc
        (N + 1) + (s.natDegree + N * q.natDegree) + 1 =
            N * (q.natDegree + 1) + (s.natDegree + 2) := by
              rw [Nat.mul_succ]
              omega
        _ ≤ N * K + K := Nat.add_le_add
          (Nat.mul_le_mul_left N hq1K) hs2K
        _ = K * (N + 1) := by
          rw [Nat.mul_comm N K, Nat.mul_succ]
    have hdPowNat : d ^ e ≤ d ^ (K * (N + 1)) := by
      have hdiv : d ^ e ∣ d ^ (K * (N + 1)) := pow_dvd_pow d hexp
      exact Nat.le_of_dvd (Nat.pow_pos (by omega : 0 < d)) hdiv
    have hLcmNat : Nat.lcmUpto (r + 1) ≤ Nat.lcmUpto (K * (N + 1)) :=
      Nat.le_of_dvd (Nat.lcmUpto_pos _) (Nat.lcmUpto_dvd_lcmUpto hidx)
    have hdPowReal : (d : ℝ) ^ e ≤ ((d : ℝ) ^ K) ^ (N + 1) := by
      rw [← pow_mul]
      exact_mod_cast hdPowNat
    have hLcmReal : (Nat.lcmUpto (r + 1) : ℝ) ≤ (E ^ K) ^ (N + 1) := by
      calc
        (Nat.lcmUpto (r + 1) : ℝ) ≤
            (Nat.lcmUpto (K * (N + 1)) : ℝ) := by exact_mod_cast hLcmNat
        _ ≤ (E ^ K) ^ (N + 1) := by
          simpa [E] using lcmUpto_linear_le_exponential K N
    have hcommonRaw :
        (d : ℝ) ^ e * (Nat.lcmUpto (r + 1) : ℝ) ≤ B ^ (N + 1) := by
      dsimp [B]
      calc
        (d : ℝ) ^ e * (Nat.lcmUpto (r + 1) : ℝ) ≤
            ((d : ℝ) ^ K) ^ (N + 1) * (E ^ K) ^ (N + 1) :=
          mul_le_mul hdPowReal hLcmReal (by positivity) (by positivity)
        _ = ((d : ℝ) ^ K * E ^ K) ^ (N + 1) := by rw [← mul_pow]
    have hcommon :
        (polynomialSegmentMomentCommonDenominator s q d N : ℝ) ≤ B ^ (N + 1) := by
      simpa [polynomialSegmentMomentCommonDenominator, Nat.cast_mul,
        Nat.cast_pow, e, r] using hcommonRaw
    have hBpow : B ^ (N + 1) ≤ (C : ℝ) ^ (N + 1) := by gcongr
    exact hcommon.trans hBpow

#print axioms integral_nat_multiple_of_dvd
#print axioms integral_polynomial_segment_moments_with_common_denominator
#print axioms polynomialSegmentMomentCommonDenominator_pos
#print axioms exists_natural_exponential_bound_polynomial_segment_common_denominator

end EitIa
