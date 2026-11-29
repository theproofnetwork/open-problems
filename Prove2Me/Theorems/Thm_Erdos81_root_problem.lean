/-
From Prove2Me: mission "Clique Partitions of Chordal Graphs (Erdos Problem 81)" (https://prove2.me/missions/202c58ae-3ad1-485b-89ed-b3400c5853e2), main theorem `Erdos81.root_problem` (https://prove2.me/theorems/6eccadbb-8a22-4567-a34c-58e6ddd9840f).
Source: Erdos Problems, Problem 81, https://www.erdosproblems.com/81
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_erdos81_clique_partitions

namespace Erdos81

/-- Erdős Problem 81: a universal linear remainder above `n²/6`. -/
theorem root_problem :
    ∃ C : ℝ, 0 < C ∧ ∃ n₀ : ℕ, 1 ≤ n₀ ∧
      ∀ n : ℕ, n₀ ≤ n → ∀ G : SimpleGraph (Fin n),
        IsChordal G →
        HasCliquePartitionAtMost G ((n : ℝ) ^ 2 / 6 + C * n) := by sorry

end Erdos81
