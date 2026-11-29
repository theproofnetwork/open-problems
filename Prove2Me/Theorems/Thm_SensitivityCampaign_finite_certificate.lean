/-
From Prove2Me, theorem `SensitivityCampaign.finite_certificate` (https://prove2.me/theorems/06deb432-c715-4a68-b79d-3078b3bc9a09), imported by another one. Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SensitivityCampaign

open OAI.Paper320


theorem SensitivityCampaign.finite_certificate
    {n : ℕ} (f : (Fin n → Bool) → Bool) (x : Fin n → Bool)
    (A B : ℕ) (a : ℝ)
    (hA : 1 < A) (hB : 1 < B) (ha : 0 ≤ a)
    (hs : sensitivity f ≤ A) (hb : B ≤ blockSensitivityAt f x)
    (hpow : (A : ℝ) ^ a ≤ (B : ℝ)) :
    SensitivityCampaign.AchievesExponent a := by sorry
