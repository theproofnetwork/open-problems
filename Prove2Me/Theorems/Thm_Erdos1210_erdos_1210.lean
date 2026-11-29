/-
From Prove2Me: mission "Erdős Problem 1210: reciprocal gaps of pairwise coprime sets" (https://prove2.me/missions/64b10f1b-6508-4c15-b397-2c949f03e987), main theorem `Erdos1210.erdos_1210` (https://prove2.me/theorems/a47005a0-c658-491f-bb31-71e2d8de8a77).
Source: Erdős Problem #1210, https://www.erdosproblems.com/1210 ; P. Erdős [Er77c] Problems and results on combinatorial number theory III, Number Theory Day (New York 1976), 1977, p.64 ; [Er80] A survey of problems in combinatorial number theory, Ann. Discrete Math. 1980, p.112. Lean encoding follows Formal Conjectures ErdosProblems/1210.lean, theorem erdos_1210 (affirmative direction of answer(sorry) ↔ ...).
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open Finset


namespace Erdos1210

theorem erdos_1210 :
    ∃ C : ℝ, ∀ n : ℕ, ∀ A : Finset ℕ,
      (∀ a ∈ A, 1 ≤ a ∧ a < n) →
      (∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b) →
      ∑ a ∈ A, (1 / ((n : ℝ) - a)) ≤
        (∑ p ∈ (range n).filter Nat.Prime, (1 / (p : ℝ))) + C := by sorry

end Erdos1210
