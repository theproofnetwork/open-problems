/-
From Prove2Me: mission "Thomson problem: N = 9, 10 and 32" (https://prove2.me/missions/2e9d9532-42a3-4009-bb34-bd4a9e5dca7d), main theorem `ThomsonCampaign.thomson_thirty_two` (https://prove2.me/theorems/2b451df1-b71d-4cb7-b5fe-e6317f9d99b5).
Source: Numerically best-known minimiser for N = 32.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_ThomsonCampaign_Basic
import Prove2Me.Definitions.Def_ThomsonCampaign_Configurations

open Real

namespace ThomsonCampaign
/-- **N = 32 (challenge).** The icosahedron-plus-dodecahedron configuration (numerically
`E ≈ 412.261274651`) is a global minimiser among 32-point configurations. -/
theorem thomson_thirty_two :
    icoDodeca ∈ SphereConfig 32 ∧ ∀ x ∈ SphereConfig 32, coulombEnergy icoDodeca ≤ coulombEnergy x := by
  sorry
end ThomsonCampaign
