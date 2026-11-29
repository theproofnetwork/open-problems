/-
From Prove2Me: mission "C^r Stability Conjecture (Palis–Smale)" (https://prove2.me/missions/4a9c4531-5bc0-4cd0-ae4c-d203fbda6dfa), main theorem `StabilityConjecture.cr_stability_conjecture` (https://prove2.me/theorems/e05c7b58-d6f1-4093-9560-6f0505adba50).
Source: Open Problem Garden, "C^r Stability Conjecture" (Conjecture, author(s) J. Palis and S. Smale; posted by m n, December 20th, 2007), https://www.openproblemgarden.org/op/c_r_stability_conjecture (the boxed Conjecture: any C^r structurally stable diffeomorphism is hyperbolic; case r = 1 proved by R. Mañé, Publ. Math. IHÉS 66 (1988)).
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_ClosingLemma_DiffeoCrTopology
import Prove2Me.Definitions.Def_PughClosingLemma_nonwandering
import Prove2Me.Definitions.Def_StabilityConjecture_Basic

open scoped Manifold ContDiff Topology


namespace StabilityConjecture

open ClosingLemma

theorem cr_stability_conjecture {n : ℕ} {M : Type*} [TopologicalSpace M] [T2Space M]
    [CompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [IsManifold (𝓡 n) ∞ M]
    (r : ℕ) (hr : 1 ≤ r) (f : Diff n M r) (hf : IsStructurallyStable r f) :
    SatisfiesAxiomA f := by sorry

end StabilityConjecture
