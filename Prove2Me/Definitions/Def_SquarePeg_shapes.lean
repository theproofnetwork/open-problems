/-
From Prove2Me, definition `SquarePeg_shapes` (https://prove2.me/definitions/c2bac18a-df63-41d5-b421-673c3f2d2323). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SchoenfliesPlaneCore

open Schoenflies

namespace SquarePeg

/-- Four points forming a non-degenerate rectangle, listed in cyclic order:
the diagonals bisect each other and have equal length, and adjacent vertices differ. -/
def IsRectangle (p1 p2 p3 p4 : Plane) : Prop :=
  p1 + p3 = p2 + p4 ∧ dist p1 p3 = dist p2 p4 ∧ p1 ≠ p2 ∧ p2 ≠ p3

/-- Four points forming a non-degenerate square, listed in cyclic order:
a rectangle with two adjacent sides of equal length. -/
def IsSquare (p1 p2 p3 p4 : Plane) : Prop :=
  IsRectangle p1 p2 p3 p4 ∧ dist p1 p2 = dist p2 p3

/-- Two quadrilaterals whose six pairwise distances are in one common positive ratio
(similar, possibly reflected). -/
def SameShape (p1 p2 p3 p4 q1 q2 q3 q4 : Plane) : Prop :=
  ∃ s : ℝ, 0 < s ∧
    dist p1 p2 = s * dist q1 q2 ∧ dist p2 p3 = s * dist q2 q3 ∧
    dist p3 p4 = s * dist q3 q4 ∧ dist p4 p1 = s * dist q4 q1 ∧
    dist p1 p3 = s * dist q1 q3 ∧ dist p2 p4 = s * dist q2 q4

/-- Two triangles whose corresponding side lengths are in one common positive ratio
(similar, possibly reflected). -/
def SimilarTriangle (p1 p2 p3 t1 t2 t3 : Plane) : Prop :=
  ∃ s : ℝ, 0 < s ∧
    dist p1 p2 = s * dist t1 t2 ∧ dist p2 p3 = s * dist t2 t3 ∧
    dist p3 p1 = s * dist t3 t1

end SquarePeg
