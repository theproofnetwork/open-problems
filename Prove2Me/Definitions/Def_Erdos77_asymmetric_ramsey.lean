/-
From Prove2Me, definition `Erdos77_asymmetric_ramsey` (https://prove2.me/definitions/41e2a15a-6aec-410b-9e71-d6a398d12f8f). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Erdos77

/-- The asymmetric Ramsey number: the least order forcing a clique of size `k`
or an independent set of size `ell`. -/
noncomputable def asymmetricRamsey (k ell : Nat) : Nat :=
  sInf {n : Nat | ∀ G : SimpleGraph (Fin n),
    (∃ s : Finset (Fin n), G.IsNClique k s) ∨
    (∃ s : Finset (Fin n), Gᶜ.IsNClique ell s)}

end Erdos77
