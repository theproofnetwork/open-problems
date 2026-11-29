/-
From Prove2Me, definition `TenChallenges_Challenge_02` (https://prove2.me/definitions/486b015d-fb1d-4b76-8809-00a84aced941). Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_TenChallenges_MatroidRepresentability

namespace TenChallenges

/-- For every prime power `pᵐ ≤ r`, the excluded minors for
`GF(pᵐ)`-representability number at most `B` up to isomorphism. -/
def statement_02 (r B : ℕ) : Prop :=
  ∀ (p m : ℕ) [Fact p.Prime], 0 < m → p ^ m ≤ r → ExcludedMinorsAtMost p m B

end TenChallenges
