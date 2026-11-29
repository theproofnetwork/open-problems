/-
From Prove2Me, definition `InvariantSubspaceProblem_Defs` (https://prove2.me/definitions/3057d82a-c629-4532-be97-f65e95777d90). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace InvariantSubspaceProblem

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- `S` is invariant under the bounded operator `T`: `T x ∈ S` for every `x ∈ S`. -/
def IsInvariantSubspace (T : E →L[𝕜] E) (S : Submodule 𝕜 E) : Prop :=
  ∀ x ∈ S, T x ∈ S

/-- `S` is a non-trivial closed invariant subspace of `T`: `S` is topologically closed,
`S ≠ {0}`, `S ≠ E`, and `T` maps `S` into itself. -/
def IsNontrivialClosedInvariantSubspace (T : E →L[𝕜] E) (S : Submodule 𝕜 E) : Prop :=
  IsClosed (S : Set E) ∧ S ≠ ⊥ ∧ S ≠ ⊤ ∧ IsInvariantSubspace T S

/-- The bounded operator `T` has at least one non-trivial closed invariant subspace. -/
def HasNontrivialClosedInvariantSubspace (T : E →L[𝕜] E) : Prop :=
  ∃ S : Submodule 𝕜 E, IsNontrivialClosedInvariantSubspace T S

/-- The bounded operator `T` has a non-trivial closed *hyperinvariant* subspace: a closed
subspace `S` with `S ≠ {0}`, `S ≠ E`, which is invariant under every bounded operator `A`
commuting with `T` (`A * T = T * A`, i.e. `A ∘ T = T ∘ A`). -/
def HasNontrivialClosedHyperinvariantSubspace (T : E →L[𝕜] E) : Prop :=
  ∃ S : Submodule 𝕜 E, IsClosed (S : Set E) ∧ S ≠ ⊥ ∧ S ≠ ⊤ ∧
    ∀ A : E →L[𝕜] E, A * T = T * A → IsInvariantSubspace A S

end InvariantSubspaceProblem
