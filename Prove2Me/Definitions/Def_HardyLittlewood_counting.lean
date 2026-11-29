/-
From Prove2Me, definition `HardyLittlewood_counting` (https://prove2.me/definitions/c946fa5a-267e-4631-a5fe-470d5f31cb0b). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_HardyLittlewood_constellation

namespace HardyLittlewood

/-- π_P(n): the number of admissible prime constellations
(p, p + 2·m₁, ..., p + 2·m_k) whose base point p is at most n. -/
noncomputable def primeTupleCounting {k : ℕ} (m : Fin k.succ → ℕ) (n : ℕ) : ℕ :=
  {p : ℕ | p ≤ n ∧ IsAdmissiblePrimeConstellation m p}.ncard

/-- π(n): the prime-counting function — the number of primes at most n. -/
noncomputable def primeCounting (n : ℕ) : ℕ :=
  {p : ℕ | p ≤ n ∧ p.Prime}.ncard

/-- The second Hardy–Littlewood conjecture for the pair (x, y):
π(x + y) ≤ π(x) + π(y). -/
def secondHardyLittlewoodFor (x y : ℕ) : Prop :=
  primeCounting (x + y) ≤ primeCounting x + primeCounting y

end HardyLittlewood
