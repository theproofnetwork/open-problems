/-
From Prove2Me: mission "Slice–ribbon conjecture" (https://prove2.me/missions/395db5dc-0031-40b7-9409-ae4ee385e940), main theorem `SliceRibbon.slice_ribbon_conjecture` (https://prove2.me/theorems/48c67eea-e699-4d84-ab3e-6444ce8f0036).
Source: Open Problem Garden, 'Slice-ribbon problem' (posted by rybu, Nov 7 2009), http://www.openproblemgarden.org/op/slice_ribbon_problem; Conjecture (box at top of page): 'Given a knot in S^3 which is slice, is it a ribbon knot?'. Original appearance: [F] R. H. Fox, Some problems in knot theory, 1962, pp. 168-176.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SliceRibbon_basic

open Real Metric

namespace SliceRibbon

theorem slice_ribbon_conjecture (γ : ℝ → R4) (hγ : IsKnot γ) (hs : IsSlice γ) :
    IsRibbon γ := by sorry

end SliceRibbon
