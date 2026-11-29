/-
From Prove2Me: mission "The Hirsch Conjecture in Dimension $4$" (https://prove2.me/missions/49c19a86-3a99-448b-8d76-814156d429ac), main theorem `HirschDim4.counterexample_dim4` (https://prove2.me/theorems/e20210a9-5f06-4782-b7e4-9cb2d4396e1e).
Source: Epoch AI, FrontierMath: Open Problems, The Hirsch Conjecture in Dimension 4, https://epoch.ai/frontiermath/open-problems/hirsch-conjecture (Prompt: explicit rational polytope in R^4 with diameter > n-4). Context: F. Santos, Annals of Math. 176 (2012), 383-412, https://doi.org/10.4007/annals.2012.176.1.7.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Hirsch_model
import Prove2Me.Definitions.Def_Hirsch_walk
import Prove2Me.Definitions.Def_SantosHirsch_Counter_Setting
import Prove2Me.Definitions.Def_HirschDim4_Setting

open scoped RealInnerProductSpace


namespace HirschDim4

theorem counterexample_dim4 :
    ∃ (n : ℕ) (A : Matrix (Fin n) (Fin 4) ℤ) (b : Fin n → ℤ),
      (Hirsch.Hpoly (intRows A) (intRhs b)).Nonempty ∧
      Bornology.IsBounded (Hirsch.Hpoly (intRows A) (intRhs b)) ∧
      SantosHirsch.Counter.IsFacetPresentation (intRows A) (intRhs b) ∧
      SantosHirsch.Counter.IsNonHirsch (intRows A) (intRhs b) := by sorry

end HirschDim4
