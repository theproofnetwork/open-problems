/-
From Prove2Me: mission "Existence of a Hadamard Matrix of Order 2396" (https://prove2.me/missions/113d6a94-ebcc-40f5-97e5-0caaa990405e), main theorem `Hadamard2396.exists_matrix` (https://prove2.me/theorems/a322b709-e0af-518e-8fde-9a167ff74084).
Source: Egan, Kotsireas, London and Ó Catháin, Recent progress in the construction of Hadamard matrices (2026), Table 5, row 4p with p = 599. https://arxiv.org/abs/2610.27175
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Data.Matrix.Mul

namespace Hadamard2396

theorem exists_matrix :
    ∃ H : Matrix (Fin 2396) (Fin 2396) ℤ,
      (∀ i j, H i j = 1 ∨ H i j = -1) ∧
      H * H.transpose = (2396 : ℤ) • (1 : Matrix (Fin 2396) (Fin 2396) ℤ) := by sorry

end Hadamard2396
