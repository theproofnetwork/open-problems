/-
From Prove2Me: mission "Erdős Problem 52: the Erdős–Szemerédi sum–product conjecture" (https://prove2.me/missions/86f4a16b-e300-47a2-852f-09b5425cd9f2), main theorem `Erdos52.erdos_52` (https://prove2.me/theorems/587ac0e3-e774-4fc8-901f-9649291e53fa).
Source: https://www.erdosproblems.com/52 (conjecture as stated there)
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open scoped Pointwise

namespace Erdos52
theorem erdos_52 : ∀ (ε : ℝ), 0 < ε → ε < 1 → ∃ (C : ℝ), 0 < C ∧ ∀ (A : Finset ℤ),
    (max (A + A).card (A * A).card : ℝ) ≥ C * (A.card : ℝ) ^ (2 - ε) := by sorry
end Erdos52
