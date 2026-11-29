/-
From Prove2Me: mission "Formalize Navier-Stokes" (https://prove2.me/missions/953b89b7-01d2-4461-bffe-d17ee3110dec), main theorem `NavierStokes.existence_and_smoothness_R3` (https://prove2.me/theorems/62ce3fe8-0d4c-4269-880c-8dd8ff392b51).
Source: C. L. Fefferman, Existence and smoothness of the Navier–Stokes equation, Clay Mathematics Institute Millennium Prize Problem description (2000), https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf, p. 2, statement (A) 'Existence and smoothness of Navier–Stokes solutions on ℝ³'; the conditions (1), (2), (3), (4), (6), (7) it refers to are on p. 1
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_NavierStokes
import Mathlib

namespace NavierStokes
theorem existence_and_smoothness_R3 (ν : ℝ) (hν : 0 < ν) (u₀ : Vec 3 → Vec 3)
    (h₀ : IsInitialData u₀) :
    ∃ (u : ℝ → Vec 3 → Vec 3) (p : ℝ → Vec 3 → ℝ), IsSolution ν u₀ u p := by sorry
end NavierStokes
