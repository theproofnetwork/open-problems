/-
From Prove2Me, definition `LamLitt_Defs` (https://prove2.me/definitions/9b6c38f9-ddda-49a6-be98-d6ec24e06fb5). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open MvPolynomial PowerSeries

namespace LamLitt

/-- The field of multivariate rational functions in variables indexed by `σ` over `K`:
the fraction field of `MvPolynomial σ K`. -/
abbrev MvRatFunc (σ K : Type*) [CommRing K] := FractionRing (MvPolynomial σ K)

/-- A power series `f` solves the algebraic ODE `f^{(n)} = g(z, f, f', …, f^{(n-1)})`, with `g`
defined at `(0, f(0), …, f^{(n-1)}(0))`: `g = p / q` with `q(0, f(0), …, f^{(n-1)}(0)) ≠ 0` and
`f^{(n)} · q(z, f, …, f^{(n-1)}) = p(z, f, …, f^{(n-1)})`. Variable `0` is `z`, variable
`i.succ` is `f^{(i)}`. -/
def IsSolutionOfAlgebraicODE (n : ℕ) (f : PowerSeries ℚ) (g : MvRatFunc (Fin (n + 1)) ℚ) : Prop :=
  let pt : Fin (n + 1) → PowerSeries ℚ := Fin.cases X (fun i : Fin n ↦ (derivative ℚ)^[i.val] f)
  ∃ p q : MvPolynomial (Fin (n + 1)) ℚ,
    g = (algebraMap _ _ p) / (algebraMap _ _ q) ∧
    q.eval (PowerSeries.constantCoeff ∘ pt) ≠ 0 ∧
    (derivative ℚ)^[n] f * MvPolynomial.aeval pt q = MvPolynomial.aeval pt p

/-- The subring `ℤ[1/N]` of `ℚ` (for `N = 0` this is `ℤ`, since `1/0 = 0` in Lean). -/
def ℤAdjoinInvNat (N : ℕ) : Subalgebra ℤ ℚ := Algebra.adjoin ℤ {(1 / N : ℚ)}

/-- Every coefficient of `f` lies in `ℤ[1/N]`. -/
def IsCoeffIntegralAdjointInvNat (f : PowerSeries ℚ) (N : ℕ) : Prop :=
  ∀ n : ℕ, coeff n f ∈ ℤAdjoinInvNat N

/-- `ω`-integrality: for each prime `p`, `a_0, …, a_{ω(p)}` have denominators prime to `p`
(no constraint at `p` when `ω(p) < 0`). -/
def omegaIntegral (ω : Nat.Primes → ℤ) (a : ℕ → ℚ) : Prop :=
  ∀ p : Nat.Primes, ∀ j : ℕ, (j : ℤ) ≤ ω p → Nat.Coprime (a j).den p

/-- `ω(p) / p → ∞` as the prime `p → ∞`. -/
def omegaSuperlinear (ω : Nat.Primes → ℤ) : Prop :=
  Filter.Tendsto (fun p : Nat.Primes ↦ (ω p : ℝ) / p)
    (Filter.comap (fun p : Nat.Primes ↦ (p : ℕ)) Filter.atTop) Filter.atTop

end LamLitt
