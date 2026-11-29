/-
From Prove2Me, definition `Brocard_Defs` (https://prove2.me/definitions/3eaaa053-cf19-4e52-a47f-e7add00413e8). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Brocard

/-- The radical of a natural number `n`: the product of the distinct primes dividing `n`.
(With Mathlib's conventions `Nat.primeFactors 0 = ∅` and `Nat.primeFactors 1 = ∅`,
so `radical 0 = radical 1 = 1`.) -/
def radical (n : ℕ) : ℕ := ∏ p ∈ n.primeFactors, p

/-- The abc conjecture (Masser–Oesterlé), in its standard form: for every `ε > 0` there is a
constant `K > 0` such that every triple of positive integers `a, b, c` with `a` and `b`
coprime and `a + b = c` satisfies `c < K · rad(abc)^(1 + ε)`. -/
def ABCConjecture : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℝ, 0 < K ∧
    ∀ a b c : ℕ, 0 < a → 0 < b → Nat.Coprime a b → a + b = c →
      (c : ℝ) < K * (radical (a * b * c) : ℝ) ^ (1 + ε)

end Brocard
