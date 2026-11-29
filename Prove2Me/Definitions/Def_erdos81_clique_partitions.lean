/-
From Prove2Me, definition `erdos81_clique_partitions` (https://prove2.me/definitions/2e7d4362-3af7-49a3-b9a4-de8d47975b0d). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Data.Finset.Card
import Mathlib.Data.Real.Basic

namespace Erdos81

universe u

/-- A finite set of vertices spans a complete subgraph. -/
def IsClique {V : Type u} (G : SimpleGraph V) (C : Finset V) : Prop :=
  ∀ ⦃u v : V⦄, u ∈ C → v ∈ C → u ≠ v → G.Adj u v

/-- A perfect-elimination presentation of a chordal graph. Later neighbors of
each vertex must be pairwise adjacent. -/
def IsChordal {V : Type u} (G : SimpleGraph V) : Prop :=
  ∃ rank : V → ℕ,
    Function.Injective rank ∧
    ∀ ⦃v a b : V⦄,
      G.Adj v a → G.Adj v b → rank v < rank a → rank v < rank b →
      a ≠ b → G.Adj a b

/-- An exact edge partition into complete subgraphs. Each graph edge occurs in
exactly one listed clique. -/
def IsEdgeCliquePartition {V : Type u} (G : SimpleGraph V)
    (P : Finset (Finset V)) : Prop :=
  (∀ C ∈ P, IsClique G C) ∧
  ∀ ⦃u v : V⦄, G.Adj u v →
    ∃! C : Finset V, C ∈ P ∧ u ∈ C ∧ v ∈ C

/-- `G` has an exact edge-clique partition with at most the real-valued bound
`B` pieces. -/
def HasCliquePartitionAtMost {V : Type u} (G : SimpleGraph V) (B : ℝ) : Prop :=
  ∃ P : Finset (Finset V),
    IsEdgeCliquePartition G P ∧ (P.card : ℝ) ≤ B

end Erdos81
