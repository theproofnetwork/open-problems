/-
From Prove2Me: mission "Superlinear or exact bounds for planar distinct distances" (https://prove2.me/missions/5e2ef798-f443-4343-8d92-e597e053512f), main theorem `Esgk.general_position_distinct_distances_superlinear` (https://prove2.me/theorems/dfa50bdc-3d25-4f99-aa26-0cbbcbee7797).
Source: Erdős Problem 98, https://www.erdosproblems.com/98
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_Esgk_Foundation

/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Adam McKenna
-/

open EuclideanGeometry Filter



namespace Esgk

/-- Open problem target for Erdős Problem 98; no Lean proof is supplied. -/
theorem general_position_distinct_distances_superlinear :
    ∀ A : ℝ, 0 < A →
      ∀ᶠ n : ℕ in Filter.atTop,
        ∀ p : Config n,
          Function.Injective p →
          InGeneralPosition (Config.toFinset p) →
          A * (n : ℝ) < (distinctDistances (Config.toFinset p) : ℝ) := by
  sorry

end Esgk
