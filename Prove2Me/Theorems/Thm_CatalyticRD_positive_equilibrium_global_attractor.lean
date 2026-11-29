/-
From Prove2Me: mission "Catalytic Reaction–Diffusion: Global Attraction of the Positive Equilibrium (AIM 416)" (https://prove2.me/missions/16b635c9-2de7-4038-a0e7-b81fcf41d6b9), main theorem `CatalyticRD.positive_equilibrium_global_attractor` (https://prove2.me/theorems/e8cbb555-b256-4546-a7ae-31ec188264e3).
Source: T. L. Nguyen and B. Q. Tang, Stability analysis of irreversible chemical reaction-diffusion systems with boundary equilibria, Z. Angew. Math. Phys. 77 (2026), 199, https://doi.org/10.1007/s00033-026-02847-0, Conjecture after Table 1 (Section 1); AIM problem 416; AIM open problem 416 (github.com/MColbrook/AIM, problems/416-catalytic-reaction-diffusion-positive-attractor.md)
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_CatalyticRD_Setup

open MeasureTheory Set Filter Topology

namespace CatalyticRD

theorem positive_equilibrium_global_attractor {n : ℕ} (Ω : Set (EuclideanSpace ℝ (Fin n))) (φ : EuclideanSpace ℝ (Fin n) → ℝ)
    (hΩ : IsSmoothBoundedDomain Ω φ) (hvol : volume Ω = 1)
    (d₁ d₂ d₃ : ℝ) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) (hd₃ : 0 < d₃)
    (a₀ b₀ c₀ : EuclideanSpace ℝ (Fin n) → ℝ)
    (ha₀ : IsAdmissibleDatum Ω φ a₀) (hb₀ : IsAdmissibleDatum Ω φ b₀)
    (hc₀ : IsAdmissibleDatum Ω φ c₀)
    (M₁ M₂ : ℝ) (hM₁ : M₁ = ∫ x in Ω, (a₀ x + c₀ x)) (hM₂ : M₂ = ∫ x in Ω, (b₀ x + c₀ x))
    (hM : M₂ ≤ M₁ ∧ M₁ < 2 * M₂)
    (a b c : ℝ → EuclideanSpace ℝ (Fin n) → ℝ)
    (hsol : IsClassicalSolution Ω φ d₁ d₂ d₃ a₀ b₀ c₀ a b c) :
    TendstoUniformlyOn a (fun _ => M₁ / 2) atTop Ω ∧
      TendstoUniformlyOn b (fun _ => M₂ - M₁ / 2) atTop Ω ∧
      TendstoUniformlyOn c (fun _ => M₁ / 2) atTop Ω := by sorry

end CatalyticRD
