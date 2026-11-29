/-
From Prove2Me: mission "Monochromatic Reachability in Three-Colored Tournaments (OPG-1808)" (https://prove2.me/missions/bf163718-91ae-4e3f-acc3-9ba3a12d58c7), main theorem `OPG1808.root_problem` (https://prove2.me/theorems/b62e5450-0c5c-407c-a2f3-9279f3dd4a41).
Source: Open Problem Garden, Monochromatic reachability versus rainbow triangles, https://www.openproblemgarden.org/op/monochromatic_reachability_vs_rainbow_triangles; attributed there to Sands--Sauer--Woodrow, JCTB 33 (1982), 271-275
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_opg1808_colored_tournaments

namespace OPG1808

universe u

/-- OPG-1808 for nonempty finite tournaments: either there is a rainbow
directed triangle or a monochromatic source. -/
theorem root_problem
    {V : Type u} [Fintype V] [Nonempty V]
    (D : Digraph V) (color : ArcColoring V)
    (htournament : IsTournament D) :
    HasRainbowDirectedTriangle D color ∨
      ∃ s : V, IsMonochromaticSource D color s := by sorry

end OPG1808
