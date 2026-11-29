/-
From Prove2Me: mission "Yang-Mills & the Mass Gap" (https://prove2.me/missions/1795b790-bf24-4b4c-976d-1e23bc84254b), main theorem `YangMills.existence_and_mass_gap` (https://prove2.me/theorems/e57b4d1f-73fa-4204-acb9-e911fd365cd4).
Source: A. Jaffe, E. Witten, Quantum Yang–Mills theory, Clay Mathematics Institute Millennium Prize Problem description (2000), https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf, p. 6, §4, boxed statement 'Yang–Mills Existence and Mass Gap' and the preceding definition of the mass gap; p. 11, §6.5 for the lattice formulation ('limits of appropriate expectations of gauge-invariant observables as the lattice spacing tends to zero and as the volume tends to infinity'); p. 12, footnote 2 (weak existence excluded unless the properties of the limit are established). Probabilistic formulation: S. Chatterjee, Yang–Mills for probabilists (2019), Problems 5.1 and 5.2, https://doi.org/10.1007/978-3-030-15338-0_1; E. Seiler, Gauge Theories as a Problem of Constructive QFT and Statistical Mechanics, LNP 159 (1982), Ch. 8
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_YangMills
import Mathlib

namespace YangMills
theorem existence_and_mass_gap {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] [MeasurableSpace G] [BorelSpace G]
    (hG : IsCompactSimpleGaugeGroup G) {N : ℕ} (ρ : G →* Matrix.unitaryGroup (Fin N) ℂ)
    (hρ : Continuous ρ) (hρ' : Function.Injective ρ) :
    ∃ (β : ℕ → ℝ) (L : ℕ → ℕ) (Z : ℕ → Loop 4 → ℝ) (W : List (Loop 4) → ℂ),
      IsContinuumLimit ρ β L Z W ∧ IsLatticeInvariant W ∧ IsReflectionPositive W ∧
      (∃ Δ : ℝ, 0 < Δ ∧ HasMassGap W Δ) ∧ HasFiniteMass W := by sorry
end YangMills
