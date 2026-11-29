/-
From Prove2Me, definition `NegativeEinsteinFour` (https://prove2.me/definitions/607e00ae-8fe9-4ed8-886d-87bf51df0210). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_EinsteinFour
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Algebra.Category.ModuleCat.Abelian
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup

set_option autoImplicit false

noncomputable section

open scoped Manifold ContDiff

namespace NegativeEinsteinFour

abbrev FourSpace := OAI.EinsteinFour.FourSpace
abbrev I4 := OAI.EinsteinFour.I4

variable (M : Type) [TopologicalSpace M] [ChartedSpace FourSpace M]
  [IsManifold I4 ∞ M]

abbrev SmoothMetric := OAI.EinsteinFour.SmoothMetric M

variable {M}

abbrev FrameOrientation (g : SmoothMetric M) :=
  OAI.PositiveEinsteinFour.Geometry.FrameOrientation g

/-- One spatially constant negative Einstein constant, with no sectional-curvature condition. -/
def IsNegativeEinstein (g : SmoothMetric M) : Prop :=
  ∃ lam : ℝ, lam < 0 ∧ ∀ (c : M) (i j : Fin 4),
    OAI.EinsteinFour.ricciInChart g c (chartAt FourSpace c c) i j =
      lam * OAI.EinsteinFour.metricInChart g c (chartAt FourSpace c c) i j

/-- Genuine singular homology in degree two, with real coefficients. -/
abbrev secondRealHomology (X : Type) [TopologicalSpace X] : ModuleCat ℝ :=
  (((AlgebraicTopology.singularHomologyFunctor (ModuleCat ℝ) 2).obj
    (ModuleCat.of ℝ ℝ)).obj (TopCat.of X))

/-- The second Betti number is zero, encoded without a finite-dimension default. -/
def HasZeroSecondBetti (X : Type) [TopologicalSpace X] : Prop :=
  CategoryTheory.Limits.IsZero (secondRealHomology X)

end NegativeEinsteinFour
