/-
From Prove2Me: mission "Erdős Problem 61: the Erdős–Hajnal conjecture" (https://prove2.me/missions/738ecb7b-ff67-4d47-addf-836ca6f0c61c), main theorem `ErdosHajnal.conjecture` (https://prove2.me/theorems/e2b3f747-8f1a-51b9-941d-bad8afb5f2e6).
Source: Erdős Problem 61, https://www.erdosproblems.com/61. P. Erdős and A. Hajnal, Ramsey-type theorems, Discrete Appl. Math. 25 (1989), 37–52, https://doi.org/10.1016/0166-218X(89)90045-0. The problem asks: for every graph $H$, is there $c=c(H)>0$ such that every graph on $n$ vertices with no induced copy of $H$ contains a complete subgraph or an independent set on at least $n^c$ vertices?
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_ErdosHajnal

set_option autoImplicit false

open SimpleGraph


namespace ErdosHajnal

theorem conjecture {W : Type} [Fintype W] (H : SimpleGraph W) :
    ErdosHajnalConjectureFor H := by
  sorry

end ErdosHajnal
