/-
From Prove2Me, definition `opg37271_star_edge_coloring` (https://prove2.me/definitions/58b54da8-840b-4a6e-90f7-8445a354ef58). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
import Mathlib.Data.Set.Card

namespace OPG37271

universe u

/-- An edge coloring of a simple graph by colors in `K`. -/
abbrev EdgeColoring {V : Type u} (G : SimpleGraph V) (K : Type*) :=
  G.EdgeLabeling K

/-- A proper edge coloring: two distinct edges incident with one vertex
receive different colors. -/
def IsProperEdgeColoring {V : Type u} {G : SimpleGraph V} {K : Type*}
    (c : EdgeColoring G K) : Prop :=
  ∀ (v u w : V) (hvu : G.Adj v u) (hvw : G.Adj v w),
    u ≠ w → c.get v u hvu ≠ c.get v w hvw

/-- A simple path of four edges whose edge colors alternate between two colors. -/
def HasBicoloredPathFour {V : Type u} {G : SimpleGraph V} {K : Type*}
    (c : EdgeColoring G K) : Prop :=
  ∃ v₀ v₁ v₂ v₃ v₄ : V,
    [v₀, v₁, v₂, v₃, v₄].Nodup ∧
    ∃ (h₀₁ : G.Adj v₀ v₁) (h₁₂ : G.Adj v₁ v₂)
      (h₂₃ : G.Adj v₂ v₃) (h₃₄ : G.Adj v₃ v₄),
      c.get v₀ v₁ h₀₁ = c.get v₂ v₃ h₂₃ ∧
      c.get v₁ v₂ h₁₂ = c.get v₃ v₄ h₃₄

/-- A cycle of four edges whose edge colors alternate between two colors. -/
def HasBicoloredCycleFour {V : Type u} {G : SimpleGraph V} {K : Type*}
    (c : EdgeColoring G K) : Prop :=
  ∃ v₀ v₁ v₂ v₃ : V,
    [v₀, v₁, v₂, v₃].Nodup ∧
    ∃ (h₀₁ : G.Adj v₀ v₁) (h₁₂ : G.Adj v₁ v₂)
      (h₂₃ : G.Adj v₂ v₃) (h₃₀ : G.Adj v₃ v₀),
      c.get v₀ v₁ h₀₁ = c.get v₂ v₃ h₂₃ ∧
      c.get v₁ v₂ h₁₂ = c.get v₃ v₀ h₃₀

/-- A star edge coloring is proper and has no bichromatic simple path or cycle
of four edges. Paths need not be induced. -/
def IsStarEdgeColoring {V : Type u} {G : SimpleGraph V} {K : Type*}
    (c : EdgeColoring G K) : Prop :=
  IsProperEdgeColoring c ∧
    ¬ HasBicoloredPathFour c ∧
    ¬ HasBicoloredCycleFour c

/-- Existence of a star edge coloring using a palette of `k` labeled colors. -/
def HasStarEdgeColoring {V : Type u} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∃ c : EdgeColoring G (Fin k), IsStarEdgeColoring c

/-- A simple graph is subcubic when every vertex has at most three neighbors. -/
def IsSubcubic {V : Type u} (G : SimpleGraph V) : Prop :=
  ∀ v : V, (G.neighborSet v).encard ≤ 3

end OPG37271
