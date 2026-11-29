/-
From Prove2Me: mission "Schinzel's Hypothesis H" (https://prove2.me/missions/00adf94b-1fdb-403d-ad48-1a61cb26ec86), main theorem `SchinzelHypothesisH.hypothesis_H` (https://prove2.me/theorems/60d4882d-985f-497d-9a9c-92395307814b).
Source: A. Schinzel, W. Sierpinski, Sur certaines hypotheses concernant les nombres premiers, Acta Arithmetica 4 (1958), 185-208, Hypothesis H (p. 188); https://doi.org/10.4064/aa-4-3-185-208
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_SchinzelHypothesisH_core

namespace SchinzelHypothesisH

theorem hypothesis_H (fs : Finset (Polynomial ℤ))
    (hB : ∀ f ∈ fs, BunyakovskyCondition f) (hS : SchinzelCondition fs) :
    (PrimeValueSet fs).Infinite := by sorry

end SchinzelHypothesisH
