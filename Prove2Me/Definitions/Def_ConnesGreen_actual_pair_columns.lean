/-
From Prove2Me, definition `ConnesGreen_actual_pair_columns` (https://prove2.me/definitions/39a79531-ade9-43c9-9ef8-81d2c609e9df). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_ConnesGreen_canonical_model
import Prove2Me.Definitions.Def_Zeta23_ZetaReflect

set_option autoImplicit false
open Complex ConnesRZ ConnesRZFrontier
open scoped BigOperators InnerProductSpace lp ENNReal Classical
noncomputable section
namespace ConnesRZFrontier
/-- The same actual zeta-zero reflection, with its analytic proof supplied by the existing seam. -/
def reflectedZero (ρ : CriticalZeros) : CriticalZeros :=
  ⟨mirror ρ.1, Zeta23.zeta_reflect_zero ρ.1 ρ.2⟩
@[simp] theorem reflectedZero_val (ρ : CriticalZeros) :
    (reflectedZero ρ).1 = mirror ρ.1 := rfl
@[simp] theorem reflectedZero_involutive (ρ : CriticalZeros) :
    reflectedZero (reflectedZero ρ) = ρ := by
  apply Subtype.ext
  simp [reflectedZero, mirror]
end ConnesRZFrontier
namespace WeilDefect.ConnesNative
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
def weightedGreenColumn (v : CriticalZeros → H) (ρ : CriticalZeros) : H :=
  (Real.sqrt (zeroMult ρ.1 : ℝ) : ℂ) • v ρ
def positiveGreenColumn (v : CriticalZeros → H) (ρ : CriticalZeros) : H :=
  (1 / 2 : ℂ) • (weightedGreenColumn v ρ + weightedGreenColumn v (reflectedZero ρ))
def negativeGreenColumn (v : CriticalZeros → H) (ρ : CriticalZeros) : H :=
  (1 / 2 : ℂ) • (weightedGreenColumn v ρ - weightedGreenColumn v (reflectedZero ρ))
end WeilDefect.ConnesNative
