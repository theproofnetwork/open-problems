/-
From Prove2Me, definition `NConjecture_Defs` (https://prove2.me/definitions/2b1fb365-b1cf-4e4e-ad37-9c063971bcfd). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Brocard_Defs

namespace NConjecture

/-- An admissible `n`-tuple of integers for the Browkin–Brzeziński `n`-conjecture
(Browkin–Brzeziński 1994, §2, conditions (i)–(iii)): the entries sum to zero, their
greatest common divisor is `1`, and no nonempty proper subsum vanishes. -/
def admissible (n : ℕ) (a : Fin n → ℤ) : Prop :=
  (∑ i, a i = 0) ∧
  (Finset.univ.gcd (fun i => (a i).natAbs) = 1) ∧
  (∀ s : Finset (Fin n), s.Nonempty → s ≠ Finset.univ → ∑ i ∈ s, a i ≠ 0)

/-- The Browkin–Brzeziński `n`-conjecture for a fixed `n`, in `ε`-form: for every
`ε > 0` there is a constant `C > 0` such that every admissible `n`-tuple satisfies
`max |aᵢ| ≤ C · rad(a₁ ⋯ aₙ) ^ (2n − 5 + ε)`. For `n ≥ 3` this is equivalent to
`limsup Lₙ ≤ 2n − 5`; combined with the proved lower bound `limsup Lₙ ≥ 2n − 5`
(Browkin–Brzeziński Theorem 1) it gives the conjectured equality `limsup Lₙ = 2n − 5`. -/
def conjAt (n : ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ a : Fin n → ℤ, admissible n a →
      ((Finset.univ.sup (fun i => (a i).natAbs) : ℕ) : ℝ) ≤
        C * (Brocard.radical (∏ i, (a i).natAbs) : ℝ) ^ (2 * (n : ℝ) - 5 + ε)

end NConjecture
