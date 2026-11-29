/-
From Prove2Me, definition `Garrido_Amenability` (https://prove2.me/definitions/66ed88ff-6df9-4c35-af46-fb50c2a87c1f). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Garrido

open scoped ENNReal Pointwise

universe u v

def IsFinitelyAdditiveMeasure {X : Type*} (m : Set X → ℝ≥0∞) : Prop :=
  m ∅ = 0 ∧ ∀ s t : Set X, Disjoint s t → m (s ∪ t) = m s + m t

def IsInvariant (G : Type*) {X : Type*} [SMul G X] (m : Set X → ℝ≥0∞) : Prop :=
  ∀ (g : G) (s : Set X), m (g • s) = m s

def IsAmenable (G : Type*) [Group G] : Prop :=
  ∃ m : Set G → ℝ≥0∞,
    IsFinitelyAdditiveMeasure m ∧
    m Set.univ = 1 ∧
    IsInvariant G m

noncomputable def lshift {G : Type*} [Group G] (g : G) (f : lp (fun _ : G => ℝ) ∞) :
    lp (fun _ : G => ℝ) ∞ :=
  ⟨fun h => (f : G → ℝ) (g⁻¹ * h), by
    have hf : BddAbove (Set.range fun i => ‖(f : G → ℝ) i‖) := memℓp_infty_iff.1 f.2
    refine memℓp_infty_iff.2 ?_
    have hrange : (Set.range fun h => ‖(f : G → ℝ) (g⁻¹ * h)‖)
        = Set.range fun h => ‖(f : G → ℝ) h‖ :=
      (Equiv.mulLeft g⁻¹).surjective.range_comp (fun h => ‖(f : G → ℝ) h‖)
    rw [hrange]
    exact hf⟩

def IsInvariantMean (G : Type*) [Group G] (m : lp (fun _ : G => ℝ) ∞ →ₗ[ℝ] ℝ) : Prop :=
  (∀ f : lp (fun _ : G => ℝ) ∞, (∀ g : G, 0 ≤ (f : G → ℝ) g) → 0 ≤ m f) ∧
  (∀ f : lp (fun _ : G => ℝ) ∞, (∀ g : G, (f : G → ℝ) g = 1) → m f = 1) ∧
  (∀ (g : G) (f : lp (fun _ : G => ℝ) ∞), m (lshift g f) = m f)

def HasInvariantMean (G : Type*) [Group G] : Prop :=
  ∃ m : lp (fun _ : G => ℝ) ∞ →ₗ[ℝ] ℝ, IsInvariantMean G m

def HasInvariantExtensionProperty (G : Type u) [Group G] : Prop :=
  ∀ (X : Type (max u v)) [MulAction G X] (R : Set (Set X)) (μ ν : Set X → ℝ≥0∞),
    (∀ (g : G) (s : Set X), s ∈ R → g • s ∈ R) →
    (∀ (g : G) (s : Set X), s ∈ R → μ (g • s) = μ s) →
    (∀ s ∈ R, ν s = μ s) →
    IsFinitelyAdditiveMeasure ν →
    ∃ μbar : Set X → ℝ≥0∞,
      IsFinitelyAdditiveMeasure μbar ∧
      (∀ s ∈ R, μbar s = μ s) ∧
      IsInvariant G μbar

def IsSupramenable (G : Type*) [Group G] : Prop :=
  ∀ A : Set G, A.Nonempty →
    ∃ m : Set G → ℝ≥0∞,
      IsFinitelyAdditiveMeasure m ∧
      m A = 1 ∧
      IsInvariant G m

end Garrido
