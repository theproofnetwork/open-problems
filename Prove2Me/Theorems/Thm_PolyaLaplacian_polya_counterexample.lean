/-
From Prove2Me: mission "Pólya's Dirichlet Laplacian Conjecture: a rational-polygon counterexample" (https://prove2.me/missions/c310772c-c21f-4c4b-be90-c92c4967eab8), main theorem `PolyaLaplacian.polya_counterexample` (https://prove2.me/theorems/b3b088c9-92d8-40f5-92b0-984b8152df50).
Source: https://epoch.ai/frontiermath/open-problems/polya-laplacian-spectrum (Task and Submission: find P, k, epsilon with |P|*lambda_k(P) < 4*pi*k - epsilon).
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_PolyaLaplacian_Spectral
import Prove2Me.Definitions.Def_PolyaLaplacian_Polygon

open MeasureTheory Set TopologicalSpace

namespace PolyaLaplacian

theorem polya_counterexample :
    ∃ (P : RationalPolygonalDomain) (k : ℕ) (ε : ℚ),
      1 ≤ k ∧ 0 < ε ∧
      area (P.toSet : Set (EuclideanSpace ℝ (Fin 2))) *
        dirichletEigenvalue (P.toSet : Set (EuclideanSpace ℝ (Fin 2))) k <
      4 * Real.pi * (k : ℝ) - (ε : ℝ) := by sorry

end PolyaLaplacian
