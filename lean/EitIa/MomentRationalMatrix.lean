import EitIa.MomentMatrixField
import Mathlib.FieldTheory.RatFunc.AsPolynomial

open scoped Polynomial BigOperators

noncomputable section
namespace EitIa

universe u

/-- The normalized denominator of a constant divided by X cannot vanish at a
nonzero evaluation point: it divides X, so any root would also be a root of
X. -/
theorem eval₂_denom_const_div_X_ne_zero
    {K L : Type u} [Field K] [Field L]
    (f : K →+* L) (z : L) (hz : z ≠ 0) (c : K) :
    Polynomial.eval₂ f z (RatFunc.denom (RatFunc.C c / RatFunc.X)) ≠ 0 := by
  have hdiv : RatFunc.denom (RatFunc.C c / RatFunc.X) ∣ Polynomial.X := by
    simpa only [RatFunc.algebraMap_C, RatFunc.algebraMap_X] using
      (RatFunc.denom_div_dvd (Polynomial.C c) Polynomial.X)
  intro hzero
  have hXzero := Polynomial.eval₂_eq_zero_of_dvd_of_eval₂_eq_zero f z hdiv hzero
  have hz0 : z = 0 := by simpa using hXzero
  exact hz hz0

/-- Evaluation of the elementary rational function c / X away from its pole. -/
theorem ratFunc_eval_const_div_X
    {K L : Type u} [Field K] [Field L]
    (f : K →+* L) (z : L) (hz : z ≠ 0) (c : K) :
    RatFunc.eval f z (RatFunc.C c / RatFunc.X) = f c / z := by
  let x : RatFunc K := RatFunc.C c / RatFunc.X
  have hden : Polynomial.eval₂ f z x.denom ≠ 0 := by
    simpa [x] using eval₂_denom_const_div_X_ne_zero f z hz c
  have hnum : x.num * Polynomial.X = Polynomial.C c * x.denom := by
    apply (RatFunc.num_mul_eq_mul_denom_iff Polynomial.X_ne_zero).2
    dsimp [x]
  have hnumEval := congrArg (fun p : Polynomial K => p.eval₂ f z) hnum
  simp only [Polynomial.eval₂_mul, Polynomial.eval₂_X, Polynomial.eval₂_C] at hnumEval
  change (x.num.eval₂ f z) / (x.denom.eval₂ f z) = f c / z
  rw [div_eq_div_iff hden hz]
  exact hnumEval

/-- The rational-function coefficient matrix corresponding to the moment
matrix. Its moment rows use constant terms plus a constant divided by X; the
endpoint rows are constant diagonal entries. -/
def momentRationalMatrix {K : Type u} [Field K] (n : ℕ)
    (r g : Fin n → Fin n → K) (gA gB : Fin n → K) (qA qB : K) :
    Matrix (MomentIndex n) (MomentIndex n) (RatFunc K)
  | Sum.inl k, Sum.inl j =>
      RatFunc.C (r k j) + RatFunc.C (-g k j) / RatFunc.X
  | Sum.inl k, Sum.inr true => RatFunc.C (gB k) / RatFunc.X
  | Sum.inl k, Sum.inr false => RatFunc.C (-gA k) / RatFunc.X
  | Sum.inr true, Sum.inl _ => 0
  | Sum.inr false, Sum.inl _ => 0
  | Sum.inr true, Sum.inr true => RatFunc.C qB
  | Sum.inr false, Sum.inr false => RatFunc.C qA
  | Sum.inr _, Sum.inr _ => 0

/-- Pointwise evaluation of the rational matrix recovers `momentMatrix` when
the endpoint parameter is nonzero. -/
theorem momentRationalMatrix_eval
    {K : Type} [Field K] (n : ℕ)
    (q : Polynomial ℂ) (A B : ℂ) (G R : Fin n → Polynomial ℂ)
    (r g : Fin n → Fin n → K) (gA gB : Fin n → K) (qA qB : K)
    (f : K →+* ℂ)
    (hr : ∀ k j, f (r k j) = (R k).coeff j)
    (hg : ∀ k j, f (g k j) = (G k).derivative.coeff j)
    (hga : ∀ k, f (gA k) = (G k).eval A)
    (hgb : ∀ k, f (gB k) = (G k).eval B)
    (hqA : f qA = q.eval A) (hqB : f qB = q.eval B)
    (z : ℂ) (hz : z ≠ 0) (i j : MomentIndex n) :
    RatFunc.eval f z (momentRationalMatrix n r g gA gB qA qB i j) =
      momentMatrix n q A B z G R i j := by
  cases i with
  | inl k =>
      cases j with
      | inl j =>
          change RatFunc.eval f z
              (RatFunc.C (r k j) + RatFunc.C (-g k j) / RatFunc.X) = _
          rw [RatFunc.eval_add f z (by simp)
            (eval₂_denom_const_div_X_ne_zero f z hz (-g k j))]
          rw [RatFunc.eval_C, ratFunc_eval_const_div_X f z hz]
          simp [hr, hg]
          simp [momentMatrix]
          ring_nf
      | inr b =>
          cases b with
          | true =>
              change RatFunc.eval f z (RatFunc.C (gB k) / RatFunc.X) = _
              rw [ratFunc_eval_const_div_X f z hz, hgb]
              simp [momentMatrix]
          | false =>
              change RatFunc.eval f z (RatFunc.C (-gA k) / RatFunc.X) = _
              rw [ratFunc_eval_const_div_X f z hz, map_neg, hga]
              simp [momentMatrix]
  | inr b =>
      cases b with
      | true =>
          cases j with
          | inl j => simp [momentRationalMatrix, momentMatrix]
          | inr b' =>
              cases b' with
              | true => simpa [momentRationalMatrix, momentMatrix] using hqB
              | false => simp [momentRationalMatrix, momentMatrix]
      | false =>
          cases j with
          | inl j => simp [momentRationalMatrix, momentMatrix]
          | inr b' =>
              cases b' with
              | true => simp [momentRationalMatrix, momentMatrix]
              | false => simpa [momentRationalMatrix, momentMatrix] using hqA

/-- The common number field from `MomentMatrixField` supplies a rational
function matrix whose evaluation is exactly the pointwise moment matrix. -/
theorem exists_moment_rational_matrix
    (q : Polynomial ℂ) (hq : 2 ≤ q.natDegree)
    (hqalg : ∀ n, IsAlgebraic ℚ (q.coeff n))
    (s : Polynomial ℂ) (hsalg : ∀ n, IsAlgebraic ℚ (s.coeff n))
    (A B : ℂ) (hA : IsAlgebraic ℚ A) (hB : IsAlgebraic ℚ B) :
    ∃ G R : Fin (q.natDegree - 1) → Polynomial ℂ,
    ∃ K : IntermediateField ℚ ℂ, FiniteDimensional ℚ K ∧
      (∀ n, q.coeff n ∈ K) ∧ (∀ n, s.coeff n ∈ K) ∧
      (∀ k n, (R k).coeff n ∈ K) ∧
      (∀ k n, (G k).derivative.coeff n ∈ K) ∧
      (∀ k, (G k).eval A ∈ K ∧ (G k).eval B ∈ K) ∧
      q.eval A ∈ K ∧ q.eval B ∈ K ∧ A ∈ K ∧ B ∈ K ∧
      ∃ r g : Fin (q.natDegree - 1) → Fin (q.natDegree - 1) → K,
      ∃ gA gB : Fin (q.natDegree - 1) → K,
      ∃ qA qB : K,
        (∀ k j, K.val.toRingHom (r k j) = (R k).coeff j) ∧
        (∀ k j, K.val.toRingHom (g k j) = (G k).derivative.coeff j) ∧
        (∀ k, K.val.toRingHom (gA k) = (G k).eval A) ∧
        (∀ k, K.val.toRingHom (gB k) = (G k).eval B) ∧
        K.val.toRingHom qA = q.eval A ∧
        K.val.toRingHom qB = q.eval B ∧
        ∃ M : Matrix (MomentIndex (q.natDegree - 1))
            (MomentIndex (q.natDegree - 1)) (RatFunc K),
          M = momentRationalMatrix (q.natDegree - 1) r g gA gB qA qB ∧
          (∀ (z : ℂ), z ≠ 0 → ∀ i j,
            RatFunc.eval K.val.toRingHom z (M i j) =
              momentMatrix (q.natDegree - 1) q A B z G R i j) ∧
          (∀ (z : ℂ), z ≠ 0 → ∀ i : MomentIndex (q.natDegree - 1),
            deriv (fun w => momentVector (q.natDegree - 1) q A B w i) z =
              ∑ j, RatFunc.eval K.val.toRingHom z (M i j) *
                momentVector (q.natDegree - 1) q A B z j) := by
  obtain ⟨G, R, K, hK, hqK, hsK, hR, hGderiv, hGval, hqA, hqB, hAK, hBK,
      hsystem⟩ := exists_moment_matrix_system_in_common_number_field
        q hq hqalg s hsalg A B hA hB
  let r : Fin (q.natDegree - 1) → Fin (q.natDegree - 1) → K := fun k j =>
    ⟨(R k).coeff j, hR k j⟩
  let g : Fin (q.natDegree - 1) → Fin (q.natDegree - 1) → K := fun k j =>
    ⟨(G k).derivative.coeff j, hGderiv k j⟩
  let gA : Fin (q.natDegree - 1) → K := fun k => ⟨(G k).eval A, (hGval k).1⟩
  let gB : Fin (q.natDegree - 1) → K := fun k => ⟨(G k).eval B, (hGval k).2⟩
  let qA : K := ⟨q.eval A, hqA⟩
  let qB : K := ⟨q.eval B, hqB⟩
  let M := momentRationalMatrix (q.natDegree - 1) r g gA gB qA qB
  have hr : ∀ k j, K.val.toRingHom (r k j) = (R k).coeff j := by
    intro k j
    simp [r]
  have hg : ∀ k j, K.val.toRingHom (g k j) = (G k).derivative.coeff j := by
    intro k j
    simp [g]
  have hga : ∀ k, K.val.toRingHom (gA k) = (G k).eval A := by
    intro k
    simp [gA]
  have hgb : ∀ k, K.val.toRingHom (gB k) = (G k).eval B := by
    intro k
    simp [gB]
  have hqA_val : K.val.toRingHom qA = q.eval A := by simp [qA]
  have hqB_val : K.val.toRingHom qB = q.eval B := by simp [qB]
  have heval : ∀ (z : ℂ), z ≠ 0 → ∀ i j,
      RatFunc.eval K.val.toRingHom z (M i j) =
        momentMatrix (q.natDegree - 1) q A B z G R i j := by
    intro z hz i j
    simpa [M] using momentRationalMatrix_eval (q.natDegree - 1) q A B G R
      r g gA gB qA qB K.val.toRingHom hr hg hga hgb hqA_val hqB_val z hz i j
  refine ⟨G, R, K, hK, hqK, hsK, hR, hGderiv, hGval, hqA, hqB, hAK, hBK,
    r, g, gA, gB, qA, qB, hr, hg, hga, hgb, hqA_val, hqB_val,
    M, rfl, heval, ?_⟩
  intro z hz i
  calc
    deriv (fun w => momentVector (q.natDegree - 1) q A B w i) z =
        ∑ j, momentMatrix (q.natDegree - 1) q A B z G R i j *
          momentVector (q.natDegree - 1) q A B z j := hsystem z hz i
    _ = ∑ j, RatFunc.eval K.val.toRingHom z (M i j) *
          momentVector (q.natDegree - 1) q A B z j := by
      apply Finset.sum_congr rfl
      intro j hj
      rw [← heval z hz i j]

#print axioms eval₂_denom_const_div_X_ne_zero
#print axioms ratFunc_eval_const_div_X
#print axioms momentRationalMatrix_eval
#print axioms exists_moment_rational_matrix

end EitIa
