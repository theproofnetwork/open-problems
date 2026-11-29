/-
From Prove2Me, definition `SensitivityCampaign` (https://prove2.me/definitions/03e4f991-3dbc-4939-9604-12c013d52e73). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SensitivitySeparation

namespace SensitivityCampaign

def AchievesExponent (a : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ S : ℕ, 2 ≤ S →
    ∃ (n : ℕ) (f : (Fin n → Bool) → Bool),
      S ≤ OAI.Paper320.sensitivity f ∧
      (OAI.Paper320.sensitivity f : ℝ) ^ (a - ε) ≤
        (OAI.Paper320.blockSensitivity f : ℝ)

end SensitivityCampaign
