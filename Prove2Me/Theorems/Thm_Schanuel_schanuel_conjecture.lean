/-
From Prove2Me: mission "Schanuel's Conjecture" (https://prove2.me/missions/19b501a4-d9b5-4ec7-b988-b6c5737df06e), main theorem `Schanuel.schanuel_conjecture` (https://prove2.me/theorems/604f4a66-9bc5-4f30-8d7f-89c744b5d1b1).
Source: S. Lang, Introduction to Transcendental Numbers, Addison-Wesley, 1966, Chapter III; see also https://en.wikipedia.org/wiki/Schanuel%27s_conjecture
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Schanuel
theorem schanuel_conjecture (n : ℕ) (z : Fin n → ℂ) (hz : LinearIndependent ℚ z) :
    (n : Cardinal) ≤ Algebra.trdeg ℚ
      (IntermediateField.adjoin ℚ (Set.range z ∪ Set.range (Complex.exp ∘ z))) := by sorry
end Schanuel
