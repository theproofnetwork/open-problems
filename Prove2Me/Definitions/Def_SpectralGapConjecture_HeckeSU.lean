/-
From Prove2Me, definition `SpectralGapConjecture_HeckeSU` (https://prove2.me/definitions/c93e8035-7b43-41ea-b142-dd3baee0ecea). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open MeasureTheory

namespace SpectralGapConjecture

/-- The special unitary group `SU(d)`: complex `d × d` matrices `U` with `U⋆ U = U U⋆ = 1`
and `det U = 1`, with the subspace topology inherited from `Matrix (Fin d) (Fin d) ℂ`. -/
abbrev SU (d : ℕ) := Matrix.specialUnitaryGroup (Fin d) ℂ

/-- `SU(d)` carries its Borel σ-algebra. -/
noncomputable instance (d : ℕ) : MeasurableSpace (SU d) := borel _

instance (d : ℕ) : BorelSpace (SU d) := ⟨rfl⟩

instance (d : ℕ) : IsTopologicalGroup (SU d) where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).matrix_mul
      (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.matrix_conjTranspose

theorem isClosed_SU (d : ℕ) : IsClosed (SU d : Set (Matrix (Fin d) (Fin d) ℂ)) := by
  have h1 : IsClosed {A : Matrix (Fin d) (Fin d) ℂ |
      (star A * A = 1 ∧ A * star A = 1) ∧ A.det = 1} := by
    refine ((isClosed_eq ?_ continuous_const).inter (isClosed_eq ?_ continuous_const)).inter
      (isClosed_eq ?_ continuous_const)
    · exact continuous_id.matrix_conjTranspose.matrix_mul continuous_id
    · exact continuous_id.matrix_mul continuous_id.matrix_conjTranspose
    · exact continuous_id.matrix_det
  have h2 : (SU d : Set (Matrix (Fin d) (Fin d) ℂ)) =
      {A : Matrix (Fin d) (Fin d) ℂ | (star A * A = 1 ∧ A * star A = 1) ∧ A.det = 1} :=
    Set.ext fun A => by
      rw [SetLike.mem_coe, Matrix.mem_specialUnitaryGroup_iff]
      exact Iff.rfl
  rw [h2]
  exact h1

instance (d : ℕ) : CompactSpace (SU d) := by
  refine isCompact_iff_compactSpace.mp ?_
  have hK : IsCompact (Set.univ.pi fun _ : Fin d => Set.univ.pi fun _ : Fin d =>
      Metric.closedBall (0 : ℂ) 1) :=
    isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_closedBall _ _
  refine hK.of_isClosed_subset (isClosed_SU d) ?_
  intro A hA
  simp only [Set.mem_pi, Set.mem_univ, Metric.mem_closedBall, dist_zero_right, forall_const]
  intro i j
  exact entry_norm_bound_of_unitary (Matrix.specialUnitaryGroup_le_unitaryGroup hA) i j

/-- The normalized Haar measure on `SU(d)`: the unique left-invariant regular Borel
probability measure. -/
noncomputable def haarSU (d : ℕ) : Measure (SU d) := Measure.haarMeasure ⊤

instance (d : ℕ) : (haarSU d).IsHaarMeasure := by
  unfold haarSU; infer_instance

instance (d : ℕ) : IsProbabilityMeasure (haarSU d) := ⟨by
  unfold haarSU
  simpa using Measure.haarMeasure_self (K₀ := (⊤ : TopologicalSpace.PositiveCompacts (SU d)))⟩

/-- The averaging (Hecke) operator attached to `g₁, …, gₙ` in a group `G`, acting on functions
`f : G → ℂ` by `(z f)(x) = ∑ⱼ (f (gⱼ x) + f (gⱼ⁻¹ x))`. -/
noncomputable def heckeOperator {G : Type*} [Group G] {n : ℕ} (g : Fin n → G) (f : G → ℂ) : G → ℂ :=
  fun x => ∑ j, (f (g j * x) + f ((g j)⁻¹ * x))

/-- The Hecke operator of `g₁, …, gₙ` has a spectral gap on `L²(G, μ)`: there is `ε > 0` such
that for every square-integrable `f` with `∫ f dμ = 0` (i.e. `f ⊥` constants),
`Re ⟨z f, f⟩ ≤ (2n - ε) ‖f‖²`. Equivalently, the supremum `λ₁` of the spectrum of the
self-adjoint operator `z` on `L²₀(G, μ)` satisfies `λ₁ < 2n`. -/
def HasSpectralGap {G : Type*} [Group G] [MeasurableSpace G] (μ : Measure G) {n : ℕ}
    (g : Fin n → G) : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ f : G → ℂ, MemLp f 2 μ → ∫ x, f x ∂μ = 0 →
    (∫ x, starRingEnd ℂ (f x) * heckeOperator g f x ∂μ).re ≤
      (2 * n - ε) * ∫ x, ‖f x‖ ^ 2 ∂μ

end SpectralGapConjecture
