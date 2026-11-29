/-
From Prove2Me: mission "Online problems as Abramsky–Jagadeesan games: memoryless 2-taxi is not competitive" (https://prove2.me/missions/fb177def-62e6-4a79-9350-a8bbd1cb5c26), main theorem `AJOnline.KTaxi2.frontier` (https://prove2.me/theorems/3ee725d1-4518-4d1a-9718-26476c97c129).
Source: AJ form of C. Coester, Y. Huang, T.-Y. Poon, The k-Taxi Problem Is Competitive on All Metrics, STOC 2027 submission #96 (2026), https://github.com/sigact-stoc/stoc2027/releases/download/papers-1/96.pdf, Theorem 1.3, PDF p. 23 (printed p. 22)
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_AJOnline_KTaxi2

namespace AJOnline.KTaxi2

open AJGames KTaxi.Competitive.Supplement
open scoped ENNReal NNReal

/-- **Frontier: no memoryless 2-taxi policy is competitive, as an AJ behaviour strategy.** Open. It
reduces to the platform's open `KTaxi.Competitive.Supplement.theorem_1_3` through
`competitive_transfer` (see the sketch). AJ axioms used: none beyond the definitions. -/
theorem frontier (A : MemorylessPolicy) (x₀ : Fin 2 → ℝ) (ρ b : ℝ≥0) (hρ : 1 ≤ ρ) :
    ¬ RandCompetitive (costed x₀) (behOf A x₀) ρ b := by sorry

end AJOnline.KTaxi2
