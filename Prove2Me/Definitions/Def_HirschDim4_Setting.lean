/-
From Prove2Me, definition `HirschDim4_Setting` (https://prove2.me/definitions/2ea8faac-41c3-4282-933b-923f9cba3743). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open scoped RealInnerProductSpace

namespace HirschDim4

noncomputable section

/-- The rows of an integer matrix `A`, viewed as normal vectors in `ℝ⁴`. Together with
`intRhs` this turns an exact integer H-representation into the platform's real `Hpoly` data. -/
def intRows {n : ℕ} (A : Matrix (Fin n) (Fin 4) ℤ) :
    Fin n → EuclideanSpace ℝ (Fin 4) :=
  fun i => WithLp.toLp 2 (fun j => (A i j : ℝ))

/-- An integer right-hand side, viewed in `ℝ`. -/
def intRhs {n : ℕ} (b : Fin n → ℤ) : Fin n → ℝ := fun i => (b i : ℝ)

end

end HirschDim4
