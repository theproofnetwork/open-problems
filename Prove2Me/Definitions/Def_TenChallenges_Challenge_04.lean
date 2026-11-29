/-
From Prove2Me, definition `TenChallenges_Challenge_04` (https://prove2.me/definitions/e114bc97-a76d-4b7b-a3ac-3ad080f07619). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_Sidorenko

open SimpleGraph

namespace TenChallenges

/-- Sidorenko's inequality for bipartite graphs with at most `r` vertices in each side. -/
def statement_04 (r : ℕ) : Prop :=
  ∀ {W V : Type} [Fintype W] [Fintype V] [Nonempty V]
    (H : SimpleGraph W) (G : SimpleGraph V),
    BipartiteBoundedBy H r → SidorenkoFor H G

end TenChallenges
