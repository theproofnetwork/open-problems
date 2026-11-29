/-
From Prove2Me: mission "KPZ Universality Conjecture: Ballistic Deposition Height Fluctuations of Order t^{1/3}" (https://prove2.me/missions/033e9122-f607-4eba-a7a3-8dbc5641fbb4), main theorem `KPZBallistic.kpz_variance_exponent` (https://prove2.me/theorems/c45bfcf3-63c8-4f33-a430-65efd153a000).
Source: Open Problem Garden, 'KPZ Universality Conjecture' (posted by T. Kojar, 2020), http://www.openproblemgarden.org/op/kpz_universality_conjecture; I. Corwin, The Kardar-Parisi-Zhang equation and universality class, Random Matrices Theory Appl. 1 (2012), https://arxiv.org/abs/1106.1596, Section 1.1.1, p. 3 ('in time t the column height will fluctuate around its mean like t^{1/3} ... This prediction has not been proved'); T. Sudijono, A Linear Variance Bound for Ballistic Deposition (2026), https://arxiv.org/abs/2609.24056, Section 1, p. 2 ('Var f(t,0) is expected to scale as t^{2/3} when d = 1')
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_KPZBallistic_Defs

open MeasureTheory ProbabilityTheory Filter Topology

namespace KPZBallistic

theorem kpz_variance_exponent {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (τ : ℤ → ℕ → Ω → ℝ) (hτ : IsPoissonClocks P τ) :
    ∃ c C T : ℝ, 0 < c ∧ 0 < C ∧ ∀ t ≥ T,
      c * t ^ ((2 : ℝ) / 3) ≤ variance (bdHeightReal τ t 0) P ∧
      variance (bdHeightReal τ t 0) P ≤ C * t ^ ((2 : ℝ) / 3) := by sorry

end KPZBallistic
