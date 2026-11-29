/-
From Prove2Me: mission "Stabilizer Rank of Magic States" (https://prove2.me/missions/504bc2ed-6cbf-4465-8279-0866ff0d608e), main theorem `StabilizerRank.stabRank_hState_not_bigO` (https://prove2.me/theorems/3be57e80-1a09-4368-a6f1-ec383b4bb76a).
Source: S. Peleg, A. Shpilka, B. L. Volk, Lower Bounds on Stabilizer Rank, Quantum 6 (2022) 652; arXiv:2106.03214, p. 3: "it is a challenging open problem to prove super-polynomial lower bounds on the rank of |H^{ox n}> or for other explicit states". Magic state |H> = cos(pi/8)|0> + sin(pi/8)|1> as defined on p. 2.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_StabilizerRank

namespace StabilizerRank

theorem stabRank_hState_not_bigO :
    ∀ (d : ℕ) (C : ℝ) (N : ℕ), ∃ n : ℕ, N ≤ n ∧
      C * (n : ℝ) ^ d < (stabRank (hState n) : ℝ) := by sorry

end StabilizerRank
