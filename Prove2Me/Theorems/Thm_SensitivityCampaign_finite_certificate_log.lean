/-
From Prove2Me, theorem `SensitivityCampaign.finite_certificate_log` (https://prove2.me/theorems/45eec854-e3ac-4dd5-b7a4-e2da1e426b5c), imported by another one. Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SensitivityCampaign

open OAI.Paper320


theorem SensitivityCampaign.finite_certificate_log
    {n : ℕ} (f : (Fin n → Bool) → Bool) (x : Fin n → Bool)
    (A B : ℕ) (hA : 1 < A) (hB : 1 < B)
    (hs : sensitivity f ≤ A) (hb : B ≤ blockSensitivityAt f x) :
    SensitivityCampaign.AchievesExponent
      (Real.log (B : ℝ) / Real.log (A : ℝ)) := by sorry
