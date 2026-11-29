/-
From Prove2Me: mission "Negative Einstein four-manifolds with $b_2=0$ have nontrivial fundamental group" (https://prove2.me/missions/636713c9-e58a-4e03-9b67-20149730a192), main theorem `NegativeEinsteinFour.nontrivial_fundamental_group` (https://prove2.me/theorems/0c48b8b1-1b69-4281-93ac-a7f87e2913f9).
Source: https://github.com/liushuijixiang/siwei-einstein/blob/8c02be189f097080feca952347c9104bfb986242/四维Einstein/research/branches/113c_TARGET_THEOREM_LITERATURE_STATUS_2026.md, target (T), §§1–2; https://github.com/liushuijixiang/siwei-einstein/blob/8c02be189f097080feca952347c9104bfb986242/四维Einstein/PROJECT_STATUS.md, 2026-09-04 status.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_NegativeEinsteinFour

set_option autoImplicit false

open scoped Manifold ContDiff

namespace NegativeEinsteinFour

/-- Open conjecture: a closed connected orientable smooth four-manifold carrying a
negative Einstein metric and having zero second Betti number has nontrivial fundamental group. -/
theorem nontrivial_fundamental_group
    (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace FourSpace M] [IsManifold I4 ∞ M]
    [CompactSpace M] [ConnectedSpace M]
    (g : SmoothMetric M)
    (h_orientable : Nonempty (FrameOrientation g))
    (h_einstein : IsNegativeEinstein g)
    (h_betti : HasZeroSecondBetti M) :
    ∀ p : M, Nontrivial (FundamentalGroup M p) := by sorry

end NegativeEinsteinFour
