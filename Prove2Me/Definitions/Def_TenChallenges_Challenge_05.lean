/-
From Prove2Me, definition `TenChallenges_Challenge_05` (https://prove2.me/definitions/2d00a697-618e-47a7-9647-277ddd715bbc). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_ErdosHajnal

open SimpleGraph

namespace TenChallenges

/-- The Erdős–Hajnal conjecture for the path graph `Pᵣ`, at parameter `r`. -/
def statement_05 (r : ℕ) : Prop :=
  ErdosHajnalConjectureFor (pathGraph r)

end TenChallenges
