/-
From Prove2Me, definition `HardyLittlewood_constellation` (https://prove2.me/definitions/cc9a3805-fe84-496e-99e9-56ff3a50a0b2). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace HardyLittlewood

/-- A prime constellation with offset tuple m at the base point p: the entries
(p, p + 2·m₀, ..., p + 2·m_k) satisfy m₀ = 0, every other offset is positive,
and every entry is prime. The gaps between constellation points are the even
numbers 2·m i (the source's convention). -/
def IsPrimeConstellation {k : ℕ} (m : Fin k.succ → ℕ) (p : ℕ) : Prop :=
  m 0 = 0 ∧ (∀ i : Fin k.succ, i ≠ 0 → 0 < m i) ∧
    ∀ i : Fin k.succ, (p + 2 * m i).Prime

/-- The constellation is admissible: its entries do not form a complete set
of residue classes with respect to any prime — for every prime q, the
residues of p + 2·m i modulo q do not cover all of ZMod q. -/
def IsAdmissiblePrimeConstellation {k : ℕ} (m : Fin k.succ → ℕ) (p : ℕ) : Prop :=
  IsPrimeConstellation m p ∧
    ∀ q : ℕ, q.Prime → ¬ Function.Surjective
      (fun i : Fin k.succ => (p + 2 * m i : ZMod q))

/-- The tuple of doubled offsets is admissible: for no prime q do the
residues of 2·m i modulo q cover all of ZMod q. Residue coverage is invariant
under translation by the base point, so this is the parameter-independent
form of admissibility. -/
def IsAdmissibleTuple {k : ℕ} (m : Fin k.succ → ℕ) : Prop :=
  ∀ q : ℕ, q.Prime → ¬ Function.Surjective
    (fun i : Fin k.succ => (2 * m i : ZMod q))

/-- The number w(q; m) of distinct residues occupied by the offsets
m₀, ..., m_k modulo q. -/
noncomputable def numResidues (q : ℕ) {k : ℕ} (m : Fin k.succ → ℕ) : ℕ :=
  (Set.range (fun i : Fin k.succ => (m i : ZMod q))).ncard

end HardyLittlewood
