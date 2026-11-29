/-
From Prove2Me: mission "Ten Challenges 04: Sidorenko's conjecture for bipartite graphs with bounded sides" (https://prove2.me/missions/4e995017-d598-4a51-ae32-c1d1ef9e23c1), main theorem `TenChallenges.challenge_04` (https://prove2.me/theorems/f8264a69-87c1-4284-b155-be21a37d4bab).
Source: A. F. Sidorenko, A correlation inequality for bipartite graphs, Graphs Combin. 9 (1993), 201–204, https://doi.org/10.1007/BF02988307 (the conjecture); equivalent to the universal form of V. Bajpai, N. Bowler, J. Carmesin, U. Okur, 10 Scalable Challenges in Combinatorics, AI4Math @ CICM 2026, challenge 4
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_Challenge_04

open SimpleGraph

namespace TenChallenges
theorem challenge_04 {W V : Type} [Fintype W] [Fintype V] [Nonempty V]
    (H : SimpleGraph W) (G : SimpleGraph V)
    (hH : ∃ X Y : Set W, H.IsBipartiteWith X Y ∧ X ∪ Y = Set.univ) :
    SidorenkoFor H G := by sorry
end TenChallenges
