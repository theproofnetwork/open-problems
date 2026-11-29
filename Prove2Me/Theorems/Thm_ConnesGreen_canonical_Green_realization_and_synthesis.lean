/-
From Prove2Me, theorem `ConnesGreen.canonical_Green_realization_and_synthesis` (https://prove2.me/theorems/e3b8ee7b-5865-4eab-8e59-a05f24062323), imported by another one. Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_ConnesGreen_canonical_model

open scoped BigOperators InnerProductSpace lp ENNReal Classical


theorem ConnesGreen.canonical_Green_realization_and_synthesis (t : ℝ) (ht : 0 < t) : DenseRange (ConnesGreen.sourceLift t) ∧ ConnesGreen.ColumnRealization t ∧ ConnesGreen.TestPairing t ∧ ConnesGreen.RawSynthesis t := by sorry
