/-
From Prove2Me: mission "Does the sharp diagonal Hlawka constant work for all complex matrices when p ≥ 256?" (https://prove2.me/missions/49b70bc2-47db-4a02-9c0e-09cb693faab8), main theorem `HlawkaSchatten.SchattenSharpness.cyclic_bound256` (https://prove2.me/theorems/d897cb43-a38c-4a3b-b9cd-211dab9660a0).
Source: Conjecture motivated by Audenaert–Kittaneh, Problem 7, https://arxiv.org/abs/1201.5232; proved diagonal case: https://github.com/savarin/hlawka-schatten/blob/79aa498bfcf7b22bd91d771fb32ec278e2d4704b/HlawkaSchatten/DiagonalConstruction/ComplexTransfer.lean#L83
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HlawkaSchatten_SchattenNorm
import Prove2Me.Definitions.Def_HlawkaSchatten_DiagonalConstruction_Cyclic
import Prove2Me.Definitions.Def_HlawkaSchatten_GapComparison

open HlawkaSchatten HlawkaSchatten.DiagonalConstruction


theorem HlawkaSchatten.SchattenSharpness.cyclic_bound256
    (p : ℝ) (hp : 256 ≤ p)
    (E F : Type*)
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F] [FiniteDimensional ℂ F] :
    HasHlawkaConstant (schattenPNorm p : (E →ₗ[ℂ] F) → ℝ)
      (cyclicConstant p) := by sorry
