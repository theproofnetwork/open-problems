/-
From Prove2Me: mission "Smooth 4-dimensional Schoenflies problem" (https://prove2.me/missions/41622fce-d0c0-4ec1-a75e-d7b170f7febc), main theorem `SmoothSchoenflies.smooth_schoenflies_dim_four` (https://prove2.me/theorems/21d8c33d-be20-44b5-8e2f-4e4b1fe81192).
Source: Open Problem Garden, 'Smooth 4-dimensional Schoenflies problem' (posted by rybu, Nov 6 2009), https://www.openproblemgarden.org/op/smooth_4_dimensional_schoenflies_problem; Problem statement (box at top of page). Original appearance: [A] Alexander, PNAS 10 (1924) 6-8.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SmoothSchoenflies_basic

open Manifold Metric

namespace SmoothSchoenflies

theorem smooth_schoenflies_dim_four (f : Sph 3 → Sph 4) (hf : IsSmoothEmbeddingSph 3 f)
    (x : Sph 4) (hx : x ∉ Set.range f) :
    IsSmoothClosedBallIn 3 (closure (connectedComponentIn (Set.range f)ᶜ x)) := by sorry

end SmoothSchoenflies
