/-
From Prove2Me: mission "Bound L4: 33,070,982 <= R Reversible Binary 2D Moore Rules" (https://prove2.me/missions/8c448dad-cd52-428c-9c07-0d4c1b8e7403), main theorem `ReversibleCA.R_ge_33070982` (https://prove2.me/theorems/7b07d71c-9e7b-443d-aaab-72c88bb5e13b).
Source: R. G. Mir, How many reversible binary cellular automata have the Moore neighbourhood?
Apache-2.0 per Prove2Me's terms.
-/
import Lean

namespace ReversibleCA

def Coord : Type := Int × Int
def Config : Type := Coord → Bool
def Bijective {α β : Type} (f : α → β) : Prop := (∀ x y, f x = f y → x = y) ∧ (∀ y, ∃ x, f x = y)
def Nbhd : Type := Fin 3 × Fin 3
deriving BEq, DecidableEq
def LocalRule : Type := (Nbhd → Bool) → Bool
instance : Inhabited LocalRule := ⟨fun _ => false⟩

def globalMap (f : LocalRule) (c : Config) : Config :=
  fun z => f (fun ⟨i, j⟩ => c (z.1 + (i.val - 1 : Int), z.2 + (j.val - 1 : Int)))
def IsReversible (f : LocalRule) : Prop := Bijective (globalMap f)

opaque G4 (i : Nat) : LocalRule

theorem R_ge_33070982 :
    (∀ i, i < 33070982 → IsReversible (G4 i)) ∧
    (∀ i j, i < 33070982 → j < 33070982 → G4 i = G4 j → i = j) := by sorry

end ReversibleCA
