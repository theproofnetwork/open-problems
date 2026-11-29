/-
From Prove2Me: mission "Conway 99: structural constraints and graph reconstruction" (https://prove2.me/missions/c57216df-ade7-44d9-bcc5-e4bd684b97f1), main theorem `Conway99.conway_99` (https://prove2.me/theorems/7bc34ad9-a7f2-480e-ac84-4cfe4cd5042a).
Source: J. H. Conway, 'Five $1,000 Problems (Update 2017)', OEIS, https://oeis.org/A248380/a248380.pdf (Problem 1); statement taken verbatim from Mathlib's `proof_wanted conway_99` in Mathlib/Combinatorics/SimpleGraph/StronglyRegular.lean; see also https://en.wikipedia.org/wiki/Conway%27s_99-graph_problem
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.Combinatorics.SimpleGraph.StronglyRegular

open SimpleGraph

namespace Conway99

theorem conway_99 : ∃ (α : Type) (_ : Fintype α) (g : SimpleGraph α)
    (_ : DecidableRel g.Adj), IsSRGWith g 99 14 1 2 := by sorry

end Conway99
