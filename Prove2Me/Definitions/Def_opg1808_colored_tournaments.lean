/-
From Prove2Me, definition `opg1808_colored_tournaments` (https://prove2.me/definitions/ade5ecba-e525-46e2-a90f-33719b82967d). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Relation

namespace OPG1808

universe u

abbrev Digraph (V : Type u) := V → V → Prop
abbrev ArcColoring (V : Type u) := V → V → Fin 3

/-- A loopless orientation of every pair of distinct vertices. -/
def IsTournament {V : Type u} (D : Digraph V) : Prop :=
  (∀ v : V, ¬ D v v) ∧
  ∀ ⦃u v : V⦄, u ≠ v →
    (D u v ∨ D v u) ∧ ¬ (D u v ∧ D v u)

/-- A rainbow directed triangle follows the displayed cyclic orientation and
uses three pairwise distinct arc colors. -/
def HasRainbowDirectedTriangle {V : Type u} (D : Digraph V)
    (color : ArcColoring V) : Prop :=
  ∃ a b c : V,
    a ≠ b ∧ b ≠ c ∧ c ≠ a ∧
    D a b ∧ D b c ∧ D c a ∧
    color a b ≠ color b c ∧
    color b c ≠ color c a ∧
    color c a ≠ color a b

/-- There is a directed path from `s` to `t` whose arcs all have one color.
The chosen color may depend on the ordered pair. -/
def MonochromaticallyReaches {V : Type u} (D : Digraph V)
    (color : ArcColoring V) (s t : V) : Prop :=
  ∃ k : Fin 3,
    Relation.ReflTransGen (fun x y => D x y ∧ color x y = k) s t

/-- A vertex reaches every vertex by a monochromatic directed path; different
targets may use different colors. -/
def IsMonochromaticSource {V : Type u} (D : Digraph V)
    (color : ArcColoring V) (s : V) : Prop :=
  ∀ t : V, MonochromaticallyReaches D color s t

end OPG1808
