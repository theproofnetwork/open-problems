/-
From Prove2Me: mission "Two Acyclic Colors for Planar Orientations (OPG-169)" (https://prove2.me/missions/ea4df411-cbbe-4e89-8d3b-c94973354192), main theorem `OPG169.root_problem` (https://prove2.me/theorems/9b1ff3fb-ebe6-43b3-8176-9e1e593b5204).
Source: Open Problem Garden / UnsolvedMath OPG-169, https://www.unsolvedmath.com/problems/OPG-169
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_opg169_planar_dichromatic

namespace OPG169

universe u

/-- OPG-169: every orientation of a finite simple planar graph admits a
vertex two-coloring whose two induced color classes are acyclic. -/
theorem root_problem
    {V : Type u} [Fintype V] (G : SimpleGraph V) (D : Digraph V)
    (hplanar : IsPlanar G) (horientation : IsOrientationOf D G) :
    HasAcyclicTwoColoring D := by sorry

end OPG169
