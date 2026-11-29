/-
From Prove2Me: mission "Six Colors for Star Edge-Coloring Subcubic Graphs (OPG-37271)" (https://prove2.me/missions/defefef8-fcd2-49f0-ad88-0f710fe455fc), main theorem `OPG37271.root_problem` (https://prove2.me/theorems/8862f36b-473e-4801-a015-eaf26b4fb1c7).
Source: Open Problem Garden, OPG-37271, https://www.openproblemgarden.org/comment/reply/37271; Conjecture 1.4 in Lei--Shi--Song, Star chromatic index of subcubic multigraphs, J. Graph Theory 88 (2018), 566--576, https://arxiv.org/abs/1701.04105v3
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_opg37271_star_edge_coloring

namespace OPG37271

universe u

/-- OPG-37271: every finite simple graph of maximum degree at most three has
a star edge coloring with six colors. -/
theorem root_problem
    {V : Type u} [Fintype V] (G : SimpleGraph V)
    (hsubcubic : IsSubcubic G) :
    HasStarEdgeColoring G 6 := by sorry

end OPG37271
