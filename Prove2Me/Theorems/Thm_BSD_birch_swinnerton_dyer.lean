/-
From Prove2Me: mission "Birch and Swinnerton-Dyer Conjecture" (https://prove2.me/missions/8f292930-cea8-4b30-83e9-082b496196a9), main theorem `BSD.birch_swinnerton_dyer` (https://prove2.me/theorems/73464db5-c75e-4c5c-a42c-f95379c89992).
Source: A. Wiles, The Birch and Swinnerton-Dyer Conjecture, Clay Mathematics Institute Millennium Prize Problem description (2000), https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf, p. 2, 'Conjecture (Birch and Swinnerton-Dyer)': L(C,s) = c(s-1)^r + higher order terms with c ≠ 0 and r = rank(C(Q)); the analytic continuation used in the statement is Hasse's conjecture, proved in [25] Wiles 1995, [24] Taylor–Wiles 1995, [1] Breuil–Conrad–Diamond–Taylor 2001 (p. 2)
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_BSD
import Mathlib

namespace BSD
theorem birch_swinnerton_dyer (W : WeierstrassCurve ℚ) [W.IsElliptic] :
    ∃ Λ : ℂ → ℂ, IsLFunction W Λ ∧ analyticOrderAt Λ 1 = rank W := by sorry
end BSD
