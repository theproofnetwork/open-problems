/-
From Prove2Me, definition `SchoenfliesPlaneCore` (https://prove2.me/definitions/516c4124-0811-452d-bc54-1a2aa474eaf2). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Analysis.InnerProductSpace.PiL2

/-
Derived from Schoenflies/Plane.lean by Álvaro Begué, Apache 2.0.
Source commit 05a43d29cde026618777db3d4e4316204ccca237.
-/

namespace Schoenflies

/-- The Euclidean plane used throughout the source proof. -/
abbrev Plane := EuclideanSpace ℝ (Fin 2)

namespace Plane

/-- A point of the plane from its two coordinates. -/
abbrev mk (x y : ℝ) : Plane := !₂[x, y]

@[simp] theorem mk_zero (x y : ℝ) : mk x y 0 = x := rfl
@[simp] theorem mk_one (x y : ℝ) : mk x y 1 = y := rfl

/-- Oriented area form on the plane. -/
def det (a b : Plane) : ℝ := a 0 * b 1 - a 1 * b 0

/-- Counterclockwise rotation through a right angle. -/
def perp (u : Plane) : Plane := mk (-u 1) (u 0)

@[simp] theorem perp_zero (u : Plane) : perp u 0 = -u 1 := rfl
@[simp] theorem perp_one (u : Plane) : perp u 1 = u 0 := rfl

end Plane
end Schoenflies
