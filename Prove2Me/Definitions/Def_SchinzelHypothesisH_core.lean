/-
From Prove2Me, definition `SchinzelHypothesisH_core` (https://prove2.me/definitions/2a25baa6-353a-4eef-beb4-275f78b196e1). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace SchinzelHypothesisH

open Polynomial

/-- Bunyakovsky's admissibility condition on a single polynomial `f ∈ ℤ[X]`. -/
def BunyakovskyCondition (f : Polynomial ℤ) : Prop :=
  1 ≤ f.natDegree ∧ 0 < f.leadingCoeff ∧ Irreducible f

/-- Schinzel's condition: no prime is a fixed divisor of the product of the family. -/
def SchinzelCondition (fs : Finset (Polynomial ℤ)) : Prop :=
  ∀ p : ℕ, p.Prime → ∃ n : ℤ, ¬ ((p : ℤ) ∣ ∏ f ∈ fs, f.eval n)

/-- The set of natural numbers at which every member of `fs` takes a value of prime
absolute value. -/
def PrimeValueSet (fs : Finset (Polynomial ℤ)) : Set ℕ :=
  {n : ℕ | ∀ f ∈ fs, (f.eval (n : ℤ)).natAbs.Prime}

end SchinzelHypothesisH
