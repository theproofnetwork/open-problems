/-
From Prove2Me: mission "The first Hardy-Littlewood conjecture: the asymptotic density of prime constellations" (https://prove2.me/missions/87cd78f3-f8c0-4927-ae11-d4a4360f59b7), main theorem `HardyLittlewood.first_hardy_littlewood` (https://prove2.me/theorems/207bff75-ab7c-4d48-b7da-b72e45ce4724).
Source: Hardy and Littlewood (1923), Some problems of 'Partitio numerorum'; III, Acta Math. 44, pp. 1-70, the prime k-tuple conjecture; Formal Conjectures (2025), HardyLittlewood.lean, theorem first_hardy_littlewood_conjecture
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_HardyLittlewood_constellation
import Prove2Me.Definitions.Def_HardyLittlewood_counting
import Prove2Me.Definitions.Def_HardyLittlewood_series

namespace HardyLittlewood

/-- The first Hardy–Littlewood conjecture: for every tuple m with m 0 = 0 and
pairwise distinct offsets, the counting function π_P(n) of admissible prime
constellations with offsets m and base point at most n is asymptotic to the
singular series constant C_P times the (k+1)-fold logarithmic integral from 2
to n. -/
theorem first_hardy_littlewood {k : ℕ} (m : Fin k.succ → ℕ) :
    firstHardyLittlewoodFor m := by
  sorry

end HardyLittlewood
