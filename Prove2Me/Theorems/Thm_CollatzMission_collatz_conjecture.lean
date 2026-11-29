/-
From Prove2Me: mission "Collatz Conjecture" (https://prove2.me/missions/2f34a49f-2016-4de2-9662-fcd1cc96cc67), main theorem `CollatzMission.collatz_conjecture` (https://prove2.me/theorems/661c9a38-220b-49a9-918a-6e837e45a7cd).
Source: https://en.wikipedia.org/wiki/Collatz_conjecture
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_collatzStepMap

namespace CollatzMission

theorem collatz_conjecture (n : ℕ) (hn : 0 < n) :
    ∃ m : ℕ, collatzStep^[m] n = 1 := by
  sorry

end CollatzMission
