/-
From Prove2Me: mission "Uniform Obstacle Bounds for Planar Graphs (OPG-37357)" (https://prove2.me/missions/7846789f-d95c-4f48-884b-a15e75e12b4d), main theorem `OPG37357.universal_planar_bound` (https://prove2.me/theorems/6db86006-37fd-4beb-87f6-84a3162e8153).
Source: Open Problem Garden / UnsolvedMath OPG-37357, https://www.unsolvedmath.com/problems/OPG-37357; historical conjectural bound discussed in Gimbel--Ossona de Mendez--Valtr, arXiv:1706.06992v3
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_opg37357_obstacle_number

namespace OPG37357

/-- The still-open second part: a uniform finite obstacle bound for all finite
planar graphs. -/
theorem universal_planar_bound :
    ∃ k : ℕ, ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      IsPlanar G → ObstacleNumberAtMost G k := by sorry

end OPG37357
