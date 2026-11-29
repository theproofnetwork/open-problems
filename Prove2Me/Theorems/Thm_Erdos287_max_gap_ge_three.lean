/-
From Prove2Me: mission "Erdős Problem 287: Gaps Between Unit-Fraction Denominators" (https://prove2.me/missions/a74d190d-e14c-49ca-9730-bfcc70fc8958), main theorem `Erdos287.max_gap_ge_three` (https://prove2.me/theorems/afce10ba-24fd-4274-b01d-bc964cc292f0).
Source: Erdős Problem 287, https://www.erdosproblems.com/287; P. Erdős and R. L. Graham, Old and new problems and results in combinatorial number theory, Monographies de L'Enseignement Mathématique (1980), p. 33; Various, Some of Paul's favorite problems (Budapest, July 1999), item 1.15.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Erdos287
theorem max_gap_ge_three (k : ℕ) (hk : 2 ≤ k) (f : ℕ → ℕ)
    (hf1 : ∀ i, i < k → 1 < f i)
    (hmono : ∀ i j, i < j → j < k → f i < f j)
    (hsum : ∑ i ∈ Finset.range k, (1 : ℚ) / f i = 1) :
    ∃ i, i + 1 < k ∧ 3 ≤ f (i + 1) - f i := by sorry
end Erdos287
