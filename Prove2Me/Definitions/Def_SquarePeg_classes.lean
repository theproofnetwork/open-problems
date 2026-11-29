/-
From Prove2Me, definition `SquarePeg_classes` (https://prove2.me/definitions/0089778f-0e4d-4416-957f-2e9cc68cab6a). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SchoenfliesPlaneCore

open Schoenflies Set

namespace SquarePeg

/-- A convex curve: the boundary of a compact convex set with non-empty interior. -/
def IsConvexCurve (C : Set Plane) : Prop :=
  ∃ K : Set Plane, Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty ∧ C = frontier K

/-- A smooth Jordan curve: the image of a regular C^∞ 1-periodic parametrization
that is injective on [0,1). -/
def IsSmoothCurve (C : Set Plane) : Prop :=
  ∃ f : ℝ → Plane, ContDiff ℝ ⊤ f ∧ (∀ t, f (t + 1) = f t) ∧
    InjOn f (Ico 0 1) ∧ (∀ t, deriv f t ≠ 0) ∧ f '' Icc 0 1 = C

/-- Stromquist's locally monotone condition: near each of its points the curve is
injectively projected by some linear functional (locally a graph over a line). -/
def IsLocallyMonotone (C : Set Plane) : Prop :=
  ∀ p ∈ C, ∃ U : Set Plane, IsOpen U ∧ p ∈ U ∧
    ∃ ℓ : Plane →ₗ[ℝ] ℝ, InjOn ℓ (C ∩ U)

/-- Symmetric across some line (reflection invariance). -/
def IsLineSymmetric (C : Set Plane) : Prop :=
  ∃ a u : Plane, ‖u‖ = 1 ∧
    ∀ p ∈ C, a + ((2 * inner ℝ (p - a) u) • u - (p - a)) ∈ C

/-- Symmetric about some point (point-reflection invariance). -/
def IsPointSymmetric (C : Set Plane) : Prop :=
  ∃ z : Plane, ∀ p ∈ C, 2 • z - p ∈ C

end SquarePeg
