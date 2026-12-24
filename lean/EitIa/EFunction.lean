import Mathlib

/-!
# E-functions over a number field and the Beukers division input

The coefficients of an E-function are recorded in a fixed number field `K`.
The factorial-scaled coefficients satisfy the standard conjugate-growth and
common-denominator bounds, and the series satisfies a nonzero polynomial
coefficient linear differential equation. Convergence and analyticity of the
coefficientwise realization are recorded as separate clauses; this file does
not derive them from the growth bound.

The proposed fixed-field interface for Beukers division is left as an explicit
proposition. Its quotient is a formal power series `g` satisfying `(X - ξ) g = f`.
This file records the removable analytic value formula separately;
`BeukersQuotient` proves it from the formal factorization and the stated
analytic properties. At `z = ξ`, the formula uses the complex derivative of
`f`, with no division by zero.
-/

noncomputable section
namespace EitIa

universe u

/-- The ordinary coefficient `cₙ` of a power series, scaled by `n!` as in
the definition of an E-function. -/
def factorialScaledCoeff {K : Type u} [Field K] (f : PowerSeries K) (n : ℕ) : K :=
  (Nat.factorial n : K) * PowerSeries.coeff n f

/-- A formal power series is holonomic over `K` if it is annihilated by a
nonzero linear differential operator with polynomial coefficients in `K[X]`.
The finite family `p` lists the coefficients of the operator by derivative
order. -/
def IsHolonomicPowerSeries {K : Type u} [Field K] (f : PowerSeries K) : Prop :=
  ∃ r : ℕ, ∃ p : Fin (r + 1) → Polynomial K,
    (∃ j, p j ≠ 0) ∧
    ∑ j : Fin (r + 1),
      ((p j : PowerSeries K) *
        (PowerSeries.derivative.toFun)^[j.1] f) = 0

/-- The coefficientwise realization of a power series at a chosen complex
embedding of its coefficient field. `IsEFunction` separately requires
summability of this series; convergence is not inferred here from the growth
bound. -/
noncomputable def eFunctionValue {K : Type u} [Field K]
    (f : PowerSeries K) (σ : K →+* ℂ) (z : ℂ) : ℂ :=
  ∑' n : ℕ, σ (PowerSeries.coeff n f) * z ^ n

/-- E-function over a number field, in a fixed number-field model.

`factorialScaledCoeff f n = n! cₙ`.  The first bound is required at every
complex embedding of `K`.  The denominator condition says that one positive
integer clears all the scaled coefficients through index `N`, with
exponential growth in `N`. Summability and analyticity are explicitly included
so that `deriv` below is the derivative of an analytic function; this file
does not prove either clause from the arithmetic bounds. -/
def IsEFunction {K : Type u} [Field K] [NumberField K]
    (f : PowerSeries K) : Prop :=
  IsHolonomicPowerSeries f ∧
    ∃ C : ℕ, 1 < C ∧
      (∀ (σ : K →+* ℂ) (n : ℕ),
        ‖σ (factorialScaledCoeff f n)‖ ≤ (C : ℝ) ^ (n + 1)) ∧
      (∀ N : ℕ, ∃ D : ℕ, 0 < D ∧ D ≤ C ^ (N + 1) ∧
        ∀ n ≤ N, IsIntegral ℤ ((D : K) * factorialScaledCoeff f n)) ∧
      (∀ (σ : K →+* ℂ) (z : ℂ),
        Summable (fun n : ℕ => σ (PowerSeries.coeff n f) * z ^ n)) ∧
      (∀ (σ : K →+* ℂ) (z : ℂ),
        AnalyticAt ℂ (eFunctionValue f σ) z)

/-- A proposed fixed-field interface for Beukers's Proposition 4.1. If an E-function over a
number field has a nonzero algebraic zero `ξ` in that field, the formal
quotient by `X - ξ` is again an E-function. The proposition asserts E-function
closure; the cited formulation does not explicitly fix this coefficient field,
and the correspondence to the summability and analyticity clauses above is
not proved here. It does not state the removable-value identity encoded below. -/
def BeukersDivisionInput : Prop :=
  ∀ (K : Type u) [Field K] [NumberField K]
    (f : PowerSeries K) (ξ : K) (σ : K →+* ℂ),
    IsEFunction f → ξ ≠ 0 → eFunctionValue f σ (σ ξ) = 0 →
    ∃ g : PowerSeries K,
      (PowerSeries.X - PowerSeries.C ξ) * g = f ∧
      IsEFunction g

/-- The intended entire extension of `f(z)/(z-ξ)`. Its value at the root is
the analytic derivative, so no `0 / 0` term occurs. -/
noncomputable def removableQuotientValue {K : Type u} [Field K]
    (f : PowerSeries K) (σ : K →+* ℂ) (ξ : K) (z : ℂ) : ℂ :=
  if z = σ ξ then deriv (eFunctionValue f σ) (σ ξ)
  else eFunctionValue f σ z / (z - σ ξ)

/-- The analytic quotient property identifies evaluation of the Beukers formal
quotient with the entire removable extension. It is proved from the formal
factorization and analytic properties in `BeukersQuotient`, not in this module. -/
def BeukersQuotientValueObligation {K : Type u} [Field K]
    (f g : PowerSeries K) (ξ : K) (σ : K →+* ℂ) : Prop :=
  ∀ z : ℂ, eFunctionValue g σ z = removableQuotientValue f σ ξ z

end EitIa
