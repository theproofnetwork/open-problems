/-
From Prove2Me, definition `CollapsibleCubics_basic` (https://prove2.me/definitions/9c3f289c-104f-4021-887c-065748a93a72). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace CollapsibleCubics

open Polynomial

/-- A polynomial over `ℚ` is *split* if it has degree at least `1` and factors into rational
linear factors: `f = C a * ∏ (X - rᵢ)` with `a ≠ 0` and all `rᵢ ∈ ℚ`. -/
def IsSplit (f : ℚ[X]) : Prop :=
  0 < f.natDegree ∧ ∃ (a : ℚ) (rs : Multiset ℚ), a ≠ 0 ∧
    f = C a * (rs.map fun r => X - C r).prod

set_option linter.dupNamespace false in
/-- An element `α` of a field `K` containing `ℚ` is *collapsible* if some split rational
polynomial `f` sends it into `ℚ`, i.e. `f α ∈ ℚ`. -/
def Collapsible {K : Type*} [Field K] [Algebra ℚ K] (α : K) : Prop :=
  ∃ f : ℚ[X], IsSplit f ∧ ∃ c : ℚ, aeval α f = algebraMap ℚ K c

end CollapsibleCubics
