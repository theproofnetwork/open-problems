/-
From Prove2Me, definition `TenChallenges_Challenge_10` (https://prove2.me/definitions/9ac4020e-a484-4f3c-bd02-18ab9ed829b0). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_UnfriendlyPartition

universe u v

namespace TenChallenges

/-- Partitioner wins the `r`-partitioning game on every countable graph. -/
def statement_10 (r : Ordinal.{v}) : Prop :=
  ∀ {V : Type u}, Countable V -> ∀ G : SimpleGraph V,
    PartitionerWins G (emptyPartition V) r

end TenChallenges
