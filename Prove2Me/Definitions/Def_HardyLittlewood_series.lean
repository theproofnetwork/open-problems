/-
From Prove2Me, definition `HardyLittlewood_series` (https://prove2.me/definitions/5dc48820-e6da-435c-bd33-cc0784db55af). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_HardyLittlewood_constellation
import Prove2Me.Definitions.Def_HardyLittlewood_counting

namespace HardyLittlewood

/-- Asymptotic equivalence of two real sequences along the filter atTop:
f ~ g means the difference f n − g n is little-o of g n as n → ∞. When g is
eventually positive and unbounded this is the classical relation f/g → 1;
the formulation through little-o also degenerates correctly when the model
vanishes identically. -/
def AsymptoticTo (f g : ℕ → ℝ) : Prop :=
  Asymptotics.IsLittleO Filter.atTop (fun n => f n - g n) g

/-- The singular series constant C_P of the tuple m: 2^k times the product
over the primes q ≥ 3 of (1 − w(q; m)/q) / (1 − 1/q)^(k+1), where w(q; m)
is the number of residues occupied by the offsets modulo q. -/
noncomputable def singularSeriesConstant {k : ℕ} (m : Fin k.succ → ℕ) : ℝ :=
  2 ^ k * ∏' (q : {q : ℕ // q.Prime ∧ 3 ≤ q}),
    (1 - (numResidues (q : ℕ) m : ℝ) / ((q : ℕ) : ℝ)) /
      (1 - 1 / ((q : ℕ) : ℝ)) ^ k.succ

/-- The first Hardy–Littlewood conjecture for the tuple m: if m₀ = 0 and the
offsets are pairwise distinct, then π_P(n) is asymptotic to C_P times the
integral of 1 / (log t)^(k+1) from 2 to n. -/
def firstHardyLittlewoodFor {k : ℕ} (m : Fin k.succ → ℕ) : Prop :=
  m 0 = 0 → Function.Injective m →
    AsymptoticTo (fun n => (primeTupleCounting m n : ℝ))
      (fun n => singularSeriesConstant m *
        ∫ t in (2:ℝ)..(n:ℝ), 1 / (Real.log t) ^ k.succ)

end HardyLittlewood
