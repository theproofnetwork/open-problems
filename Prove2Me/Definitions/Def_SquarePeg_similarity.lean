/-
From Prove2Me, definition `SquarePeg_similarity` (https://prove2.me/definitions/137e1364-a4f9-44a9-8226-3667d1d6364a). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SchoenfliesPlaneCore

open Schoenflies

namespace SquarePeg

/-- Counterclockwise rotation of the plane through angle θ. -/
noncomputable def rot (θ : ℝ) (x : Plane) : Plane :=
  Plane.mk (Real.cos θ * x 0 - Real.sin θ * x 1) (Real.sin θ * x 0 + Real.cos θ * x 1)

/-- An orientation-preserving similarity: positive scale s, rotation θ, translation t. -/
noncomputable def opSim (s : ℝ) (θ : ℝ) (t : Plane) (x : Plane) : Plane :=
  t + s • rot θ x

/-- A cyclic quadrilateral: four distinct points lying on a common circle. -/
def IsCyclicQuadrilateral (q1 q2 q3 q4 : Plane) : Prop :=
  q1 ≠ q2 ∧ q1 ≠ q3 ∧ q1 ≠ q4 ∧ q2 ≠ q3 ∧ q2 ≠ q4 ∧ q3 ≠ q4 ∧
  ∃ (c : Plane) (r : ℝ), 0 < r ∧
    ‖q1 - c‖ = r ∧ ‖q2 - c‖ = r ∧ ‖q3 - c‖ = r ∧ ‖q4 - c‖ = r

end SquarePeg
