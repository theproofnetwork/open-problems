/-
From Prove2Me: mission "Brocard's Conjecture: Four Primes Between Consecutive Prime Squares" (https://prove2.me/missions/61b47d17-662b-4fc4-9cdb-4bac25a97ada), main theorem `Brocard.brocard_conjecture` (https://prove2.me/theorems/d18dc170-ed22-41d9-934b-d199f8ebaa03).
Source: Brocard's conjecture, https://en.wikipedia.org/wiki/Brocard%27s_conjecture ; statement as in Formal Conjectures, BrocardConjecture.lean, `brocard_conjecture`
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open Finset Filter

namespace Brocard

theorem brocard_conjecture (n : ℕ) (hn : 1 ≤ n) :
    letI prev := n.nth Nat.Prime;
    letI next := (n+1).nth Nat.Prime;
    4 ≤ ((Ioo (prev^2) (next^2)).filter Nat.Prime).card := by sorry

end Brocard
