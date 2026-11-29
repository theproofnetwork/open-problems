/-
From Prove2Me: mission "Irrationality and transcendence of Euler's constant" (https://prove2.me/missions/6790b278-59df-4c76-a117-0d7e6d3c1117), main theorem `EulerMascheroni.gamma_transcendental` (https://prove2.me/theorems/1f5d0eac-7c79-43aa-b5f9-0cd302f56ad9).
Source: Open problem. Background: J. Havil, Gamma: Exploring Euler's Constant, Princeton, 2003; R. P. Brent and P. Zimmermann, Modern Computer Arithmetic, and the survey J. Lagarias, Euler's constant: Euler's work and modern developments, Bull. Amer. Math. Soc. 50 (2013), https://arxiv.org/abs/1303.1856, Section 1.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_eulerMascheroni_gompertz

open Real

namespace EulerMascheroni
theorem gamma_transcendental : Transcendental ℚ Real.eulerMascheroniConstant := by sorry
end EulerMascheroni
