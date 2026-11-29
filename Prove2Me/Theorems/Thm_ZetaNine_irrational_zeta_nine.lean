/-
From Prove2Me: mission "Irrationality of ζ(9)" (https://prove2.me/missions/5eb457c6-bc3b-4f51-852a-c5d29fb77c53), main theorem `ZetaNine.irrational_zeta_nine` (https://prove2.me/theorems/523f37b8-ae98-406c-a3f7-43aa8e002dd7).
Source: Classical open single-value irrationality problem; see W. Zudilin, Arithmetic of linear forms involving odd zeta values, arXiv:math/0206176, and local ζ(9) roadmap/DAG.md §J to root.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace ZetaNine

theorem irrational_zeta_nine :
    Irrational ((riemannZeta (9 : ℂ)).re) := by sorry

end ZetaNine
