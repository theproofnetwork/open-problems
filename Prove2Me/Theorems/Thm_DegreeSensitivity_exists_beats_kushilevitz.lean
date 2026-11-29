/-
From Prove2Me: mission "Degree vs. sensitivity: beating the exponent $\log 6/\log 3$" (https://prove2.me/missions/0d18f4be-579f-4700-8822-9998d566680a), main theorem `DegreeSensitivity.exists_beats_kushilevitz` (https://prove2.me/theorems/290cec13-4fa3-46bf-97a5-0bb135eb728a).
Source: Epoch AI, FrontierMath Open Problems, "Degree vs. Sensitivity for Boolean Functions", https://epoch.ai/files/open-problems/degree-sensitivity-boolean.pdf, Problem statement, equation (1). The web submission format additionally caps n <= 100; this statement does not.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_BoolFunc
import Prove2Me.Definitions.Def_sensitivity
import Prove2Me.Definitions.Def_polyDegree
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace DegreeSensitivity

theorem exists_beats_kushilevitz :
    ∃ (n : ℕ) (f : BoolFunc n), 1 < n ∧ 1 < polyDegree f ∧
      (polyDegree f : ℝ) ^ (Real.log 6 / Real.log 3) <
        (sensitivityAt f (fun _ => false) : ℝ) := by sorry

end DegreeSensitivity
