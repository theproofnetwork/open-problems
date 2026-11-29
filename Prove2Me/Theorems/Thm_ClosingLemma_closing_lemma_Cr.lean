/-
From Prove2Me: mission "C^r Closing Lemma for Diffeomorphisms" (https://prove2.me/missions/b8d2a3f1-ed09-4e2c-932e-9832afb4a673), main theorem `ClosingLemma.closing_lemma_Cr` (https://prove2.me/theorems/41e83864-779d-4892-a7e7-50ea8d1533ee).
Source: Open Problem Garden, "Closing Lemma for Diffeomorphism (Dynamical Systems)", posted by Jailton Viana, April 24th, 2013, https://www.openproblemgarden.org/op/closing_lemma_for_diffeomorphism_dynamical_systems (the boxed Conjecture; bibliography: Bonatti–Díaz–Viana, Dynamics beyond uniform hyperbolicity, Encyclopaedia of Mathematical Sciences vol. 102, Springer 2005). Known for r = 1: C. C. Pugh, An improved closing lemma and a general density theorem, Amer. J. Math. 89 (1967), https://doi.org/10.2307/2373414
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_PughClosingLemma_nonwandering
import Prove2Me.Definitions.Def_ClosingLemma_DiffeoCrTopology

open scoped Manifold ContDiff Topology


namespace ClosingLemma

theorem closing_lemma_Cr {n : ℕ} {M : Type*} [TopologicalSpace M] [T2Space M]
    [CompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [IsManifold (𝓡 n) ∞ M]
    (r : ℕ) (hr : 1 ≤ r) (f : Diff n M r) (p : M)
    (hp : p ∈ PughClosingLemma.nonwanderingSet f) :
    ∀ V ∈ @nhds (Diff n M r) (crTopology r) f,
      ∃ g ∈ V, p ∈ Function.periodicPts g := by sorry

end ClosingLemma
