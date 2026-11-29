/-
From Prove2Me, definition `almostComplexToComplexStructure` (https://prove2.me/definitions/1ef43a74-4708-41e1-876a-438f8e23b0a3). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Geometry.Manifold.Instances.Real

open scoped Manifold ContDiff

set_option autoImplicit false

universe u

namespace AlmostComplexToComplex

/-- A smooth almost complex structure on a real `2 * n`-manifold.

The field `J` is a smoothly varying real-linear endomorphism of the tangent
bundle and `square_eq_neg` is the pointwise identity `J² = -id`.
-/
structure AlmostComplexStructure (n : ℕ) (M : Type u)
    [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin (2 * n))) M]
    [IsManifold (𝓡 (2 * n)) ∞ M] where
  J : (x : M) →
    TangentSpace (𝓡 (2 * n)) x →L[ℝ] TangentSpace (𝓡 (2 * n)) x
  square_eq_neg : ∀ (x : M) (v : TangentSpace (𝓡 (2 * n)) x),
    J x (J x v) = -v
  smooth : ContMDiff (𝓡 (2 * n)).tangent (𝓡 (2 * n)).tangent ∞
    (fun p : TangentBundle (𝓡 (2 * n)) M ↦
      (⟨p.1, J p.1 p.2⟩ : TangentBundle (𝓡 (2 * n)) M))

end AlmostComplexToComplex
