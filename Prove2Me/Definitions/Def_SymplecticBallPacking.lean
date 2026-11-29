/-
From Prove2Me, definition `SymplecticBallPacking` (https://prove2.me/definitions/33772ed8-67b3-4313-98b8-a4a75e6e4676). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_BallPacking

namespace SymplecticBallPacking
open OAI.HigherDimensionalBallPacking
open Set

def euclClosedBall {n : ℕ} (c : Phase n) (r : ℝ) : Set (Phase n) :=
  {z | ∑ j, Complex.normSq (z j - c j) ≤ r ^ 2}

def inputCenter {k : ℕ} (i : Fin k) : Phase 2 :=
  Pi.single 0 ((3 * i.val : ℕ) : ℂ)

noncomputable def hamiltonianVectorField {n : ℕ} (H : Phase n → ℝ) (z : Phase n) : Phase n :=
  fun j => (↑(fderiv ℝ H z (Pi.single j Complex.I)) : ℂ) -
    Complex.I * (↑(fderiv ℝ H z (Pi.single j (1 : ℂ))) : ℂ)

def IsHamiltonianFlow {n : ℕ} (H : Phase n → ℝ → ℝ) (Φ : ℝ → Phase n → Phase n) : Prop :=
  (∀ x, Φ 0 x = x) ∧
  ∀ t ∈ Icc (0 : ℝ) 1, ∀ x,
    HasDerivWithinAt (fun s => Φ s x)
      (hamiltonianVectorField (fun z => H z t) (Φ t x)) (Icc (0 : ℝ) 1) t

def IsSymplectomorphism {n : ℕ} (f : Phase n → Phase n) : Prop :=
  SymplecticOn (Set.univ : Set (Phase n)) f ∧ Function.Bijective f

end SymplecticBallPacking
