/-
From Prove2Me: mission "Circular (20,7)-Coloring of Triangle-Free Subcubic Planar Graphs (OPG-401)" (https://prove2.me/missions/0dee9fa8-adb5-42e6-81a4-58b74a5684e1), main theorem `OPG401.root_problem` (https://prove2.me/theorems/50f0bfcf-b84f-4f7e-952f-2e2ed50c6fd8).
Source: Open Problem Garden / UnsolvedMath OPG-401, https://www.unsolvedmath.com/problems/OPG-401
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_opg401_circular_coloring

namespace OPG401

universe u

/-- OPG-401: every finite simple triangle-free planar subcubic graph has a
`(20,7)`-coloring. -/
theorem root_problem
    {V : Type u} [Fintype V] (G : SimpleGraph V)
    (hplanar : IsPlanar G) (htriangle : IsTriangleFree G)
    (hsubcubic : IsSubcubic G) :
    ∃ color : V → Fin 20, IsPQColoring G 20 7 color := by sorry

end OPG401
