/-
From Prove2Me, definition `PughClosingLemma_nonwandering` (https://prove2.me/definitions/b36bd921-e528-44e4-a847-0ccf02171b24). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open scoped Topology

namespace PughClosingLemma

/-- A point `x` is *nonwandering* for a map `f : X → X` if for every neighbourhood `U` of `x`
there is an iterate `n ≥ 1` with `f^[n] '' U ∩ U ≠ ∅`. -/
def IsNonwandering {X : Type*} [TopologicalSpace X] (f : X → X) (x : X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ n : ℕ, 1 ≤ n ∧ (f^[n] '' U ∩ U).Nonempty

/-- The nonwandering set `Ω(f)` of a map `f : X → X`. -/
def nonwanderingSet {X : Type*} [TopologicalSpace X] (f : X → X) : Set X :=
  {x | IsNonwandering f x}

end PughClosingLemma
