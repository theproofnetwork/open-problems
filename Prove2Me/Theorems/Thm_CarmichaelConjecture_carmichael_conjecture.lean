/-
From Prove2Me: mission "Carmichael's conjecture on $\varphi(n)$" (https://prove2.me/missions/c18f544c-2ea2-4571-bfc7-f6ef83e4d0cc), main theorem `CarmichaelConjecture.carmichael_conjecture` (https://prove2.me/theorems/24809f6e-c19e-46ed-aa2f-9d09cc280643).
Source: R. D. Carmichael, Note on Euler's φ-function, Bull. Amer. Math. Soc. 28 (1922), 109–110, https://doi.org/10.1090/S0002-9904-1922-03504-5 (conjecture stated after withdrawal of the 1907 argument; lower bound for a unique preimage on p. 110)
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace CarmichaelConjecture
theorem carmichael_conjecture {n : Nat} (hn : 0 < n) :
    ∃ m, m ≠ n ∧ Nat.totient m = Nat.totient n := by sorry
end CarmichaelConjecture
