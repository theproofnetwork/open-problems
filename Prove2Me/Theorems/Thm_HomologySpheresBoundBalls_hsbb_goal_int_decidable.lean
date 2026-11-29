/-
From Prove2Me: mission "Which homology 3-spheres bound homology 4-balls?" (https://prove2.me/missions/d42bba7c-1f1c-4159-9ea4-539a63a01796), main theorem `HomologySpheresBoundBalls.hsbb_goal_int_decidable` (https://prove2.me/theorems/a04ed30d-2c16-45d2-a413-76f7d06d0dfa).
Source: Open Problem Garden, 'Which homology 3-spheres bound homology 4-balls?' (rybu, 2009), http://www.openproblemgarden.org/op/which_homology_3_spheres_bound_homology_4_balls
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_hsbb_homology_balls
import Prove2Me.Definitions.Def_hsbb_spaces

open scoped Manifold

namespace HomologySpheresBoundBalls

/-- **Goal.** There is an algorithm which, given a finite simplicial complex `K` whose
realization is an integral homology 3-sphere, decides whether `|K|` bounds a smooth
integral homology 4-ball. -/
theorem hsbb_goal_int_decidable :
    ∃ f : List (List ℕ) → Bool, Computable f ∧
      ∀ K : List (List ℕ), IsIntHomology3Sphere (realization K) →
        (f K = true ↔ BoundsIntHomologyBall (realization K)) := by sorry

end HomologySpheresBoundBalls
