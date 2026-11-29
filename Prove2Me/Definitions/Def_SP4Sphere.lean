/-
From Prove2Me, definition `SP4Sphere` (https://prove2.me/definitions/dcd344e5-0dc2-4e16-a372-067b2b95942a). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

-- Derived from frozen local sources; exact source/hash provenance in items.json.

set_option autoImplicit false

namespace SP4Mission

open scoped Manifold ContDiff

noncomputable section

abbrev S4 : Type := Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1

def SPC4 : Prop :=
  ∀ (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M],
    Nonempty (M ≃ₜ S4) →
    Nonempty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ S4)

def SPC4Homotopy : Prop :=
  ∀ (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M],
    Nonempty (ContinuousMap.HomotopyEquiv M S4) →
    Nonempty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ S4)

section Transport

variable {N : Type} [TopologicalSpace N]

end Transport

section Bridge

open Set ChartedSpace

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {E : Type*} [NormedAddCommGroup E]
  [NormedSpace 𝕜 E] {H' : Type*} [TopologicalSpace H'] {I : ModelWithCorners 𝕜 E H'}
  {X : Type*} [TopologicalSpace X] [ChartedSpace H' X]
  {X' : Type*} [TopologicalSpace X'] [ChartedSpace H' X']
  {m : ℕ∞ω} [IsManifold I m X] [IsManifold I m X']

end Bridge

end

end SP4Mission
