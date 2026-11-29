/-
From Prove2Me: mission "Lam–Litt conjecture: algebraicity and integrality of solutions to algebraic ODEs" (https://prove2.me/missions/dcbf32aa-7706-4d52-b00e-0039a0a48399), main theorem `LamLitt.lam_litt_conjecture` (https://prove2.me/theorems/7f942e51-c7f7-4b1a-a63e-e4b8cb92c23e).
Source: Formal Conjectures, FormalConjectures/LittProblems/1.lean (Lam--Litt conjecture); Y. H. J. Lam, D. Litt, Algebraicity and integrality of solutions to differential equations, https://arxiv.org/abs/2501.13175; D. Litt, Problem 1, https://www.problemsilike.com/1
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_LamLitt_Defs
import Mathlib

open PowerSeries

namespace LamLitt

theorem lam_litt_conjecture {n : ℕ} (f : PowerSeries ℚ) (g : MvRatFunc (Fin (n + 1)) ℚ)
    (hODE : IsSolutionOfAlgebraicODE n f g) :
    List.TFAE
      [IsAlgebraic (Polynomial ℚ) f,
       ∃ N : ℕ, IsCoeffIntegralAdjointInvNat f N,
       ∃ ω : Nat.Primes → ℤ, omegaSuperlinear ω ∧ omegaIntegral ω (PowerSeries.coeff · f)] := by sorry

end LamLitt
