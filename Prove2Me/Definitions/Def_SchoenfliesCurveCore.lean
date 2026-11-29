/-
From Prove2Me, definition `SchoenfliesCurveCore` (https://prove2.me/definitions/0e19b26b-7f0a-45a7-802d-1b1ddeeca843). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_SchoenfliesPlaneCore
import Mathlib.Topology.UnitInterval

/-
Derived from Schoenflies/Curve.lean by Álvaro Begué, Apache 2.0.
Source commit 05a43d29cde026618777db3d4e4316204ccca237.
-/

open Set unitInterval

namespace Schoenflies

/-- A simple arc: the image of a continuous injective parametrization on `[0,1]`. -/
def IsArc (A : Set Plane) : Prop :=
  ∃ f : ℝ → Plane, ContinuousOn f I ∧ InjOn f I ∧ f '' I = A

/-- An arc with specified endpoints. -/
def IsArcBetween (A : Set Plane) (p q : Plane) : Prop :=
  ∃ f : ℝ → Plane,
    ContinuousOn f I ∧ InjOn f I ∧ f '' I = A ∧ f 0 = p ∧ f 1 = q

/-- A parametrization of a simple closed curve. -/
structure IsLoop (f : ℝ → Plane) : Prop where
  continuousOn : ContinuousOn f I
  closes : f 0 = f 1
  injOn : InjOn f (Ico 0 1)

/-- A Jordan curve is the image of a loop. -/
def IsJordanCurve (C : Set Plane) : Prop :=
  ∃ f : ℝ → Plane, IsLoop f ∧ f '' I = C

end Schoenflies
