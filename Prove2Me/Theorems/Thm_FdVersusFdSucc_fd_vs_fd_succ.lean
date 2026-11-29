/-
From Prove2Me: mission "F_d versus F_{d+1}: fixed-depth separation of bounded-depth Frege" (https://prove2.me/missions/12769198-327a-4fcb-8c02-8ca1206c91b2), main theorem `FdVersusFdSucc.fd_vs_fd_succ` (https://prove2.me/theorems/04b35ab1-4dc5-40c1-931a-b70cbfdae146).
Source: Open Problem Garden, 'F_d versus F_{d+1}' (J. Krajíček), http://www.openproblemgarden.org/op/f_d_versus_f_d_1 (problem statement); J. Krajíček, Bounded arithmetic, propositional logic, and complexity theory, CUP 1995, p. 243.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_FdVersusFdSucc_defs

open Filter

namespace FdVersusFdSucc

/-- **Goal** (Krajíček; Open Problem Garden "F_d versus F_{d+1}"). There is a constant `k`
such that for every `d ≥ k` there is a sequence of depth-`k` tautologies with
quasi-polynomial-size proofs in `F_{d+1}` that require exponential-size proofs in `F_d`. -/
theorem fd_vs_fd_succ :
    ∃ k : ℕ, ∀ d : ℕ, k ≤ d → ∃ τ : ℕ → Formula, QuasiPolySeparates k d τ := by sorry

end FdVersusFdSucc
