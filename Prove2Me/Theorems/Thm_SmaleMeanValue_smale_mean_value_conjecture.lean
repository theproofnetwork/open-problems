/-
From Prove2Me: mission "Smale's Mean Value Conjecture" (https://prove2.me/missions/f4bef4fb-a52d-4711-a83b-6d867aa72e56), main theorem `SmaleMeanValue.smale_mean_value_conjecture` (https://prove2.me/theorems/7b7350de-159e-4e2f-adc1-debf5a9cfaf5).
Source: Wikipedia, "Mean value problem", revision oldid=1374678764, https://en.wikipedia.org/w/index.php?title=Mean_value_problem&oldid=1374678764, lead section (statement of the problem, K = 1); originally Smale (1981), Bull. AMS 4(1), 1–36, https://doi.org/10.1090/S0273-0979-1981-14858-8
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open Polynomial

namespace SmaleMeanValue

theorem smale_mean_value_conjecture (P : ℂ[X]) (hP : 2 ≤ P.natDegree) (z : ℂ)
    (hz : P.derivative.eval z ≠ 0) :
    ∃ c : ℂ, P.derivative.eval c = 0 ∧
      ‖(P.eval z - P.eval c) / (z - c)‖ ≤ ‖P.derivative.eval z‖ := by sorry

end SmaleMeanValue
