/-
From Prove2Me: mission "The Dubner Conjecture" (https://prove2.me/missions/df94ea73-57f8-4430-955a-53b2fa419ac3), main theorem `Dubner.conjecture_4a` (https://prove2.me/theorems/6879b238-9f19-4d7c-ad74-eb39a0e71bc9).
Source: H. Dubner, Twin Prime Conjectures, J. Recreational Math. 30(3) (1999-2000); scan https://oeis.org/A007534/a007534.pdf, p. 2, Section 2, Conjecture 4a
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Dubner_TwinPrimes

namespace Dubner
theorem conjecture_4a :
    ∀ n : ℕ, 4208 < n → Even n → ∃ p q : ℕ, IsTPrime p ∧ IsTPrime q ∧ n = p + q := by
  sorry
end Dubner
