/-
From Prove2Me: mission "Erdős Problem 68: Irrationality of sum 1/(n! - 1)" (https://prove2.me/missions/02056f9f-a2af-4cd1-b582-4646f12d4d98), main theorem `Erdos68.erdos_68` (https://prove2.me/theorems/1f906d57-1d25-438b-ae44-7d260bd5a2b0).
Source: not given
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open scoped BigOperators

namespace Erdos68

/-- Erdős Problem 68: Is sum_{n=2}^\infty 1/(n! - 1) irrational? -/
theorem erdos_68 : Irrational (∑' n : ℕ, (1 : ℝ) / ((n + 2).factorial - 1)) := by
  sorry

end Erdos68
