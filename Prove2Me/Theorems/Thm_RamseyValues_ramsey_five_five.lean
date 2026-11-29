/-
From Prove2Me: mission "The value of $R(5,5)$" (https://prove2.me/missions/4b02d2c2-9ecf-43fa-8543-0d6f89ff6f55), main theorem `RamseyValues.ramsey_five_five` (https://prove2.me/theorems/33071179-8851-48e2-a23d-0a110d777af4).
Source: Conjecture of B. D. McKay, S. P. Radziszowski and G. Exoo. B. D. McKay and S. P. Radziszowski, Subgraph Counting Identities and Ramsey Numbers, J. Combin. Theory Ser. B 69 (1997) 193–209, https://www.sciencedirect.com/science/article/pii/S0095895696917414 ; S. P. Radziszowski, Small Ramsey Numbers, Electron. J. Combin. DS1, https://www.combinatorics.org/ojs/index.php/eljc/article/view/DS1
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Erdos77_asymmetric_ramsey

namespace RamseyValues

theorem ramsey_five_five : Erdos77.asymmetricRamsey 5 5 = 43 := by sorry

end RamseyValues
