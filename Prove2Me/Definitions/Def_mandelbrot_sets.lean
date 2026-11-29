/-
From Prove2Me, definition `mandelbrot_sets` (https://prove2.me/definitions/8f17f9ed-9c1e-4203-a9bc-493d235497ae). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open Topology Set Function Filter Bornology Metric MeasureTheory

namespace Mandelbrot

/-- The Multibrot set of power `n` is the set of all parameters `c : ℂ` for which `0` does not
escape to infinity under repeated application of `z ↦ z ^ n + c`. -/
def multibrotSet (n : ℕ) : Set ℂ :=
  {c | ¬ Tendsto (fun k ↦ (fun z ↦ z ^ n + c)^[k] 0) atTop (cobounded ℂ)}

/-- The Mandelbrot set is the special case of the Multibrot set for `n = 2`: the set of all
parameters `c : ℂ` for which `0` does not escape to infinity under repeated application of
`z ↦ z ^ 2 + c`. -/
abbrev mandelbrotSet : Set ℂ := multibrotSet 2

/-- We say that `z : ℂ` is part of an attracting cycle of period `n` of `f : ℂ → ℂ` if `n > 0`,
`z` is an `n`-periodic point (i.e. `f^[n] z = z`), `f^[n]` is differentiable at `z`, and the
multiplier `‖deriv f^[n] z‖` is strictly less than one. -/
def IsAttractingCycle (f : ℂ → ℂ) (n : ℕ) (z : ℂ) : Prop :=
  (0 < n) ∧ f.IsPeriodicPt n z ∧ DifferentiableAt ℂ f^[n] z ∧ ‖deriv f^[n] z‖ < 1

end Mandelbrot
