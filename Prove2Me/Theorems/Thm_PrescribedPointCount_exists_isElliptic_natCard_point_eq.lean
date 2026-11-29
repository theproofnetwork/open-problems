/-
From Prove2Me: mission "Elliptic Curves with a Prescribed Point Count" (https://prove2.me/missions/f8b3f3d7-706f-41b6-a4d6-0100c70b8e0f), main theorem `PrescribedPointCount.exists_isElliptic_natCard_point_eq` (https://prove2.me/theorems/844678d7-9986-4515-8a1b-8bd27605923d).
Source: Epoch AI, FrontierMath: Open Problems, 'Elliptic Curves with Prescribed Number of Points', https://epoch.ai/frontiermath/open-problems/elliptic-curve-point-count (Prompt: given prime p and N with |N-(p+1)|<2*sqrt(p), construct E/F_p with #E(F_p)=N). Mathematical content: M. Deuring, Die Typen der Multiplikatorenringe elliptischer Funktionenkörper, Abh. Math. Sem. Hansischen Univ. 14 (1941), 197-272, https://doi.org/10.1007/BF02940746; W. C. Waterhouse, Abelian varieties over finite fields, Ann. Sci. ÉNS (4) 2 (1969), 521-560, Theorem 4.1, https://www.numdam.org/item/ASENS_1969_4_2_4_521_0/
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace PrescribedPointCount

theorem exists_isElliptic_natCard_point_eq (p : ℕ) [Fact p.Prime] (N : ℕ)
    (hN : |(N : ℝ) - ((p : ℝ) + 1)| < 2 * Real.sqrt (p : ℝ)) :
    ∃ E : WeierstrassCurve (ZMod p), E.IsElliptic ∧ Nat.card E.toAffine.Point = N := by sorry

end PrescribedPointCount
