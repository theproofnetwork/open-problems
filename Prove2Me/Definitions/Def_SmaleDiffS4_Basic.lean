/-
From Prove2Me, definition `SmaleDiffS4_Basic` (https://prove2.me/definitions/84d01d36-7eac-4927-8f7d-9902f19b3884). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

/-!
# Diffeomorphism groups of the disc and the sphere, with the C^∞ topology

Basic objects for the question "What is the homotopy type of the group of diffeomorphisms
of the 4-sphere?" (S. Smale; Open Problem Garden).

* `SmaleDiffS4.DiffDisk n` : diffeomorphisms of `ℝⁿ` that are the identity outside the open
  unit ball, i.e. diffeomorphisms of the closed unit disc `Dⁿ` agreeing with the identity
  (to infinite order) on the boundary sphere. This is the standard model of `Diff(Dⁿ rel ∂)`.
* `SmaleDiffS4.DiffSphere n` : all smooth (`C^∞`) diffeomorphisms of the round unit sphere
  `Sⁿ ⊆ ℝⁿ⁺¹` (orientation-preserving and orientation-reversing).
* `SmaleDiffS4.OrthGroup n` : the orthogonal group `O(n)` with its usual (matrix) topology.

Both diffeomorphism groups carry the (weak = strong, here) `C^∞` topology: uniform
convergence of all derivatives. For the sphere, derivatives are taken of the degree-one
homogeneous (radial) extension `x ↦ ‖x‖ • f (x / ‖x‖)` to `ℝⁿ⁺¹ \ {0}` and evaluated on the
sphere itself.
-/

open scoped ContDiff Manifold
open Metric

namespace SmaleDiffS4

/-- Euclidean space `ℝⁿ`. -/
abbrev E (n : ℕ) : Type := EuclideanSpace ℝ (Fin n)

/-- The group `Diff(Dⁿ rel ∂)`: smooth diffeomorphisms of `ℝⁿ` equal to the identity at
every point of norm `≥ 1`. -/
def DiffDisk (n : ℕ) : Type :=
  {f : Diffeomorph 𝓘(ℝ, E n) 𝓘(ℝ, E n) (E n) (E n) ∞ // ∀ x : E n, 1 ≤ ‖x‖ → f x = x}

/-- The `C^∞` jet map of a disc diffeomorphism: its `k`-th iterated derivative, for each `k`,
viewed as an element of the space of functions with the topology of uniform convergence. -/
noncomputable def diskJet (n : ℕ) (f : DiffDisk n) :
    (k : ℕ) → UniformFun (E n) (ContinuousMultilinearMap ℝ (fun _ : Fin k => E n) (E n)) :=
  fun k => UniformFun.ofFun (iteratedFDeriv ℝ k (f.1 : E n → E n))

/-- The `C^∞` topology on `Diff(Dⁿ rel ∂)`: uniform convergence of all derivatives. -/
noncomputable instance (n : ℕ) : TopologicalSpace (DiffDisk n) :=
  TopologicalSpace.induced (diskJet n) inferInstance

/-- The identity diffeomorphism, the base point of `Diff(Dⁿ rel ∂)`. -/
noncomputable instance (n : ℕ) : One (DiffDisk n) :=
  ⟨⟨Diffeomorph.refl 𝓘(ℝ, E n) (E n) ∞, fun _ _ => rfl⟩⟩

/-- The round unit sphere `Sⁿ ⊆ ℝⁿ⁺¹`, with Mathlib's standard smooth manifold structure. -/
abbrev Sph (n : ℕ) : Type := sphere (0 : E (n + 1)) 1

/-- The group `Diff(Sⁿ)` of all smooth diffeomorphisms of the round unit sphere. -/
def DiffSphere (n : ℕ) : Type :=
  Diffeomorph (𝓡 n) (𝓡 n) (Sph n) (Sph n) ∞

lemma smul_inv_norm_mem_sph {n : ℕ} {x : E (n + 1)} (hx : x ≠ 0) :
    ‖x‖⁻¹ • x ∈ sphere (0 : E (n + 1)) 1 := by
  rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
    inv_mul_cancel₀ (norm_ne_zero_iff.mpr hx)]

/-- The degree-one homogeneous extension `x ↦ ‖x‖ • f (x / ‖x‖)` of a self-map of `Sⁿ` to
`ℝⁿ⁺¹` (with value `0` at the origin). -/
noncomputable def radialExt {n : ℕ} (f : Sph n → Sph n) : E (n + 1) → E (n + 1) :=
  fun x => if hx : x = 0 then 0 else ‖x‖ • (f ⟨‖x‖⁻¹ • x, smul_inv_norm_mem_sph hx⟩ : E (n + 1))

/-- The `C^∞` jet map of a sphere diffeomorphism: for each `k`, the `k`-th iterated derivative
of its radial extension, restricted to the sphere, with the topology of uniform convergence. -/
noncomputable def sphereJet (n : ℕ) (f : DiffSphere n) :
    (k : ℕ) → UniformFun (Sph n)
      (ContinuousMultilinearMap ℝ (fun _ : Fin k => E (n + 1)) (E (n + 1))) :=
  fun k => UniformFun.ofFun fun x : Sph n =>
    iteratedFDeriv ℝ k
      (radialExt ⇑(show Diffeomorph (𝓡 n) (𝓡 n) (Sph n) (Sph n) ∞ from f))
      (x : E (n + 1))

/-- The `C^∞` topology on `Diff(Sⁿ)`. -/
noncomputable instance (n : ℕ) : TopologicalSpace (DiffSphere n) :=
  TopologicalSpace.induced (sphereJet n) inferInstance

/-- The identity diffeomorphism, the base point of `Diff(Sⁿ)`. -/
noncomputable instance (n : ℕ) : One (DiffSphere n) :=
  ⟨Diffeomorph.refl (𝓡 n) (Sph n) ∞⟩

/-- The orthogonal group `O(n)` of real `n × n` matrices, with the subspace topology. -/
abbrev OrthGroup (n : ℕ) : Type := Matrix.orthogonalGroup (Fin n) ℝ

end SmaleDiffS4
