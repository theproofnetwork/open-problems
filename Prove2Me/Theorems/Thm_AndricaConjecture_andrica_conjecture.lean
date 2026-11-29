/-
From Prove2Me: mission "Andrica's conjecture on $\sqrt{p_{n+1}}-\sqrt{p_n}$" (https://prove2.me/missions/907a8e0e-0ab8-485c-a9fb-92375e519a5d), main theorem `AndricaConjecture.andrica_conjecture` (https://prove2.me/theorems/8d4c82e1-a5fb-53af-acd7-f8d865613818).
Source: Dorin Andrica, Note on a conjecture in prime number theory, Studia Univ. Babeș-Bolyai Math. 31 (1986), no. 4, 44–48, https://zbmath.org/0623.10030
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace AndricaConjecture
theorem andrica_conjecture (n : Nat) :
    Real.sqrt (Nat.nth Nat.Prime (n + 1) : Real) -
      Real.sqrt (Nat.nth Nat.Prime n : Real) < 1 := by sorry
end AndricaConjecture
