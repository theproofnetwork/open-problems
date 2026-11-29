/-
From Prove2Me, definition `Ramsey55Types` (https://prove2.me/definitions/85c8b3d8-b89f-4394-9ea6-8655dd56ef4b). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Data.Finset.Card

namespace Ramsey55

/-- A 2-coloring of K_n edges (Red=true, Blue=false) -/
def Coloring (n : ℕ) := Fin n → Fin n → Bool

/-- Check if all edges in a set have the same color -/
def isMonochromatic {n : ℕ} (χ : Coloring n) (S : Finset (Fin n)) : Prop :=
  (∀ i ∈ S, ∀ j ∈ S, i < j → χ i j = true) ∨
  (∀ i ∈ S, ∀ j ∈ S, i < j → χ i j = false)

end Ramsey55
