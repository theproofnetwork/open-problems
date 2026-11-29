/-
From Prove2Me, definition `TenChallenges_Challenge_06` (https://prove2.me/definitions/8dbebdac-5fbb-4387-9969-d9b856db229b). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_AlphaWQO

namespace TenChallenges

/-- `(r / 2)`-WQO under minors:
planar graphs when `r % 2 = 0`,
all finite graphs otherwise. -/
def statement_06 (r : Ordinal) : Prop :=
  if r % 2 = 0
  then IsAlphaWQO PlanarGraph.MinorLE (r / 2)
  else IsAlphaWQO FiniteGraph.MinorLE (r / 2)

end TenChallenges
