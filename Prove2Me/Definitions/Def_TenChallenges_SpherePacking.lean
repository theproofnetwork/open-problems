/-
From Prove2Me, definition `TenChallenges_SpherePacking` (https://prove2.me/definitions/e70f1af6-4ca0-4472-8080-f435cfca1393). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Analysis.Normed.Lp.MeasurableSpace
import Mathlib.MeasureTheory.Measure.Haar.OfBasis

open MeasureTheory Metric Filter
open scoped ENNReal

/-- Sets of points in `ℝᵈ`. -/
abbrev PointSet (d : ℕ) := Set (EuclideanSpace ℝ (Fin d))

noncomputable section

variable {d : ℕ} (C : PointSet d)

/-- A set of centres `C ⊆ ℝ^d` is a *unit packing* if distinct centres are at
distance at least `2` (the open unit balls around the centres are disjoint). -/
def IsUnitPacking : Prop :=
  ∀ ⦃x⦄, x ∈ C → ∀ ⦃y⦄, y ∈ C → x ≠ y → 2 ≤ dist x y

/-- The (upper) density of a packing `C`: the `limsup` as `R → ∞` of the fraction
of the ball `B(0, R)` filled by the unit balls centred at the points of `C`. -/
def upperDensity : ℝ≥0∞ :=
  limsup (fun R : ℝ =>
    volume ((⋃ x ∈ C, ball x 1) ∩ ball 0 R)
      / volume (ball (0 : EuclideanSpace ℝ (Fin d)) R)) atTop

/-- The sphere-packing constant `Δ_d`: the supremum of densities over all unit
packings of `ℝᵈ`. -/
def spherePackingConstant (d : ℕ) : ℝ≥0∞ :=
  ⨆ (C : PointSet d) (_ : IsUnitPacking C), upperDensity C

/-- The lattice packing constant `Δᴸ_d`: the supremum of densities over unit
packing subgroups spanning `ℝᵈ`. The separation condition ensures discreteness. -/
def latticePackingConstant (d : ℕ) : ℝ≥0∞ :=
  ⨆ (L : AddSubgroup (EuclideanSpace ℝ (Fin d)))
    (_ : IsUnitPacking (L : PointSet d))
    (_ : Submodule.span ℝ (L : PointSet d) = ⊤),
      upperDensity (L : PointSet d)

end
