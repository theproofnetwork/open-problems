/-
From Prove2Me, definition `Erdos624_defs` (https://prove2.me/definitions/3d114ec5-8d5b-4470-8502-9ece4c0c05fa). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Erdos624

open Finset

/-- Verbatim from Formal Conjectures `FormalConjectures/ErdosProblems/624.lean`. -/
def ExistsEventuallySurjective (n m : ℕ) : Prop :=
  ∃ (f : Finset (Fin n) → Fin n),
    ∀ (Y : Finset (Fin n)), #Y ≥ m →
      Y.powerset.image f = Finset.univ

/-- Verbatim from Formal Conjectures: `H n` is the least admissible threshold `m` (and `0` for `n = 0`). -/
noncomputable def H (n : ℕ) : ℕ :=
  if 0 < n then
    sInf {m : ℕ | ExistsEventuallySurjective n m}
  else 0

end Erdos624
