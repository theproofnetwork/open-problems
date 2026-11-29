/-
From Prove2Me, definition `SmoothSchoenflies_basic` (https://prove2.me/definitions/13b00304-8e0e-47cd-9e3c-9e77cef65f38). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

/-!
# Smooth Schoenflies problem: basic definitions

Spheres, smooth embeddings of `Sⁿ` into `Sⁿ⁺¹`, and smoothly / topologically embedded
closed balls inside `Sⁿ⁺¹`.
-/

open Manifold Metric
open scoped ContDiff

namespace SmoothSchoenflies

/-- The unit sphere `Sⁿ ⊆ ℝⁿ⁺¹`, with its standard smooth manifold structure modelled on `ℝⁿ`. -/
abbrev Sph (n : ℕ) : Type := Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1

/-- `f : Sⁿ → Sⁿ⁺¹` is a smooth embedding: a `C^∞` injective immersion (since `Sⁿ` is
compact, this is the same as a smooth embedding). Its image is a smooth `n`-dimensional
submanifold of `Sⁿ⁺¹` diffeomorphic to `Sⁿ`. -/
def IsSmoothEmbeddingSph (n : ℕ) (f : Sph n → Sph (n + 1)) : Prop :=
  ContMDiff (𝓡 n) (𝓡 (n + 1)) ∞ f ∧ Function.Injective f ∧
    ∀ x, Function.Injective (mfderiv (𝓡 n) (𝓡 (n + 1)) f x)

/-- `K ⊆ Sⁿ⁺¹` is a smoothly embedded closed `(n+1)`-ball, i.e. `K` (with the smooth structure
inherited from `Sⁿ⁺¹`) is diffeomorphic to the closed unit ball `Dⁿ⁺¹ ⊆ ℝⁿ⁺¹`: `K` is the
image of `Dⁿ⁺¹` under a `C^∞` map `ℝⁿ⁺¹ → Sⁿ⁺¹` that is injective on `Dⁿ⁺¹` and has
injective differential at every point of `Dⁿ⁺¹` (boundary points included). -/
def IsSmoothClosedBallIn (n : ℕ) (K : Set (Sph (n + 1))) : Prop :=
  ∃ e : EuclideanSpace ℝ (Fin (n + 1)) → Sph (n + 1),
    ContMDiff 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) (𝓡 (n + 1)) ∞ e ∧
    Set.InjOn e (closedBall 0 1) ∧
    (∀ x ∈ closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
      Function.Injective (mfderiv 𝓘(ℝ, EuclideanSpace ℝ (Fin (n + 1))) (𝓡 (n + 1)) e x)) ∧
    e '' closedBall 0 1 = K

/-- `K ⊆ Sⁿ⁺¹` is homeomorphic to the closed unit ball `Dⁿ⁺¹ ⊆ ℝⁿ⁺¹`. -/
def IsTopClosedBallIn (n : ℕ) (K : Set (Sph (n + 1))) : Prop :=
  Nonempty (closedBall (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 ≃ₜ K)

end SmoothSchoenflies
