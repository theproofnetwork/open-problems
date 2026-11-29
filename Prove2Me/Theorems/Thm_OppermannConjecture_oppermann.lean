/-
From Prove2Me: mission "Opperman Conjecture" (https://prove2.me/missions/273c1cfb-49b8-4b12-96f0-18e6f5abcb49), main theorem `OppermannConjecture.oppermann` (https://prove2.me/theorems/b3b9b4d5-fab4-4838-8aa5-6bfdb269a3b5).
Source: not given
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Order.Interval.Set.Basic

open Set


namespace OppermannConjecture

theorem oppermann (n : ℕ) (h : n > 1) :
  (∃ p : ℕ, Nat.Prime p ∧ p ∈ Ioo (n^2 - n) (n^2)) ∧
  (∃ q : ℕ, Nat.Prime q ∧ q ∈ Ioo (n^2) (n^2 + n)) := by
  sorry

end OppermannConjecture
