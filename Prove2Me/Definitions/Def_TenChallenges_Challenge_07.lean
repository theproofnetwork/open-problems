/-
From Prove2Me, definition `TenChallenges_Challenge_07` (https://prove2.me/definitions/5b087e40-5d63-45c8-ae7f-76a24fc1362e). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_SpherePacking

namespace TenChallenges

/-- In dimension `r`, the sphere-packing constant equals
the lattice packing constant. -/
def statement_07 (r : ℕ) : Prop :=
  spherePackingConstant r = latticePackingConstant r

end TenChallenges
