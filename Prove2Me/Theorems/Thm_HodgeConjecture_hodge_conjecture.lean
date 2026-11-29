/-
From Prove2Me: mission "Formalize Hodge conjecture" (https://prove2.me/missions/59212dac-34bc-46df-a323-a24379c87fe4), main theorem `HodgeConjecture.hodge_conjecture` (https://prove2.me/theorems/a30cf18b-e3db-4dee-9857-fa77da0a9c7e).
Source: P. Deligne, The Hodge Conjecture, Clay Mathematics Institute Millennium Prize Problem description (2000), https://www.claymath.org/wp-content/uploads/2022/06/hodge.pdf, p. 2, 'Hodge Conjecture. On a projective non-singular algebraic variety over ℂ, any Hodge class is a rational linear combination of classes cl(Z) of algebraic cycles', with the definitions of §1 (pp. 1–2)
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeConjecture
import Mathlib

namespace HodgeConjecture
theorem hodge_conjecture (N n p : ℕ) (hp : p ≤ n) (X : ProjVariety N) (hX : X.IsNonsingular n)
    (c : X.Cohomology (2 * p)) (hc : X.IsHodgeClass p c) :
    ∃ (m : ℕ) (Z : Fin m → ProjVariety N) (a : Fin m → ℚ) (cl : Fin m → X.Cohomology (2 * p)),
      (∀ i, (Z i).cone ⊆ X.cone ∧ (Z i).IsIrreducible ∧ (Z i).dim = n - p ∧
        X.IsCycleClass (Z i) n p (cl i)) ∧
      c = ∑ i, ((a i : ℚ) : ℂ) • cl i := by sorry
end HodgeConjecture
