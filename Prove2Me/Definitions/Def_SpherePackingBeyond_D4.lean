/-
From Prove2Me, definition `SpherePackingBeyond_D4` (https://prove2.me/definitions/2cadadf8-fd3d-4e4d-a364-6d7b40264539). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_TenChallenges_SpherePacking

open scoped BigOperators

namespace SpherePackingBeyond

/-- The `D4` root lattice: integer vectors in `ℝ⁴` with even coordinate sum. -/
def D4 : Set (EuclideanSpace ℝ (Fin 4)) :=
  {x | ∃ z : Fin 4 → ℤ, (∀ i, x i = (z i : ℝ)) ∧ Even (∑ i, z i)}

/-- Centers of the unit-ball packing obtained from `D4`, scaled by `√2` so that
distinct centers are at distance at least `2`. -/
def D4centers : Set (EuclideanSpace ℝ (Fin 4)) :=
  {x | ∃ z : Fin 4 → ℤ, (∀ i, x i = Real.sqrt 2 * (z i : ℝ)) ∧ Even (∑ i, z i)}

end SpherePackingBeyond
