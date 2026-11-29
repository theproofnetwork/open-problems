/-
From Prove2Me: mission "Erdős Problem 77: the limit of R(k)^(1/k)" (https://prove2.me/missions/15236be9-d616-4ed3-87a9-663d7afbfe38), main theorem `Erdos77.erdos_77_limit_exists` (https://prove2.me/theorems/fe6a0db7-055a-420a-9f2b-1d3b20d29fb7).
Source: Erdős Problems #77, https://www.erdosproblems.com/77 ; P. Erdős, Problems and results in combinatorial analysis and graph theory, Discrete Math. 72 (1988) 81–92; P. Erdős, Some of my favorite solved and unsolved problems in graph theory, Quaestiones Math. 16 (1993) 333–350.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Erdos77_diagonal_ramsey

open Filter Topology

namespace Erdos77
theorem erdos_77_limit_exists :
    ∃ L : ℝ, Tendsto (fun k : ℕ ↦ (diagonalRamsey k : ℝ) ^ (1 / (k : ℝ))) atTop (𝓝 L) := by sorry
end Erdos77
