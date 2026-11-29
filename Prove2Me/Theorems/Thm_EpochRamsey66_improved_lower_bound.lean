/-
From Prove2Me: mission "Improving the lower bound for $R(6,6)$" (https://prove2.me/missions/1d916d12-217c-45ff-bd79-8dbdb2e568ca), main theorem `EpochRamsey66.improved_lower_bound` (https://prove2.me/theorems/3e8102cf-1517-4613-a4d4-929f03b3fd9a).
Source: Epoch AI, The Ramsey Number R(6,6), FrontierMath open problem, https://epoch.ai/frontiermath/open-problems/ramsey-66; task: give n ≥ 102 and a red-blue edge-colouring of K_n with no monochromatic K_6.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Ramsey55Types

namespace EpochRamsey66
theorem improved_lower_bound :
    ∃ n : ℕ, 102 ≤ n ∧
      ∃ χ : Ramsey55.Coloring n,
        ∀ S : Finset (Fin n), S.card = 6 → ¬ Ramsey55.isMonochromatic χ S := by sorry
end EpochRamsey66
