/-
From Prove2Me, definition `TenChallenges_Challenge_08` (https://prove2.me/definitions/3d5e202b-21c9-48f2-8522-8d4fe6066ed8). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_Hypergraph

namespace TenChallenges

/-- Ryser's inequality `τ(H) ≤ (r - 1)ν(H)` for `r`-partite `r`-uniform hypergraphs, `r ≥ 2`. -/
def statement_08 (r : ℕ) : Prop :=
  ∀ {V : Type*} [DecidableEq V] (H : FinHypergraph V),
    2 ≤ r → FinHypergraph.RyserConjectureFor H r

end TenChallenges
