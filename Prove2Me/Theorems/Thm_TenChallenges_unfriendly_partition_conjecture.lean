/-
From Prove2Me: mission "Ten Challenges 10: Unfriendly partition conjecture" (https://prove2.me/missions/14ed7f6d-fb9f-428b-ba50-14772ca81508), main theorem `TenChallenges.unfriendly_partition_conjecture` (https://prove2.me/theorems/bc6dbb59-13db-4b08-b20f-07609d387aa1).
Source: Unfriendly partition conjecture (Cowan and Emerson), as stated in R. Aharoni, E. C. Milner, K. Prikry, Unfriendly partitions of a graph, JCTB 50 (1990), 1–10, https://doi.org/10.1016/0095-8956(90)90092-E, introduction (the countable case); unfriendliness as in the Ten Challenges repository, Defs_and_Lems/UnfriendlyPartition.lean
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_Challenge_10

universe u

namespace TenChallenges
theorem unfriendly_partition_conjecture {V : Type u} [Countable V] (G : SimpleGraph V) :
    ∃ f : V → Option Bool, ∀ v, UnfriendlyAt G f v := by sorry
end TenChallenges
