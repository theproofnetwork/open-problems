/-
From Prove2Me, definition `TenChallenges_Challenge_03` (https://prove2.me/definitions/eaaef2cd-5326-421d-9a7c-3206a2400799). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_CaccettaHaggkvist

namespace TenChallenges

/-- The Caccetta–Häggkvist conjecture at minimum out-degree `r`. -/
def statement_03 (r : ℕ) : Prop :=
  CaccettaHaggkvistFor r

end TenChallenges
