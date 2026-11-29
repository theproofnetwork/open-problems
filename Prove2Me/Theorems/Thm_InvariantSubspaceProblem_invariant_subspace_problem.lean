/-
From Prove2Me: mission "Invariant Subspace Problem" (https://prove2.me/missions/5054daf9-4c4e-49ba-9528-441e68f02a0a), main theorem `InvariantSubspaceProblem.invariant_subspace_problem` (https://prove2.me/theorems/2f280041-16aa-484e-9c89-f067f43c8daa).
Source: Open Problem Garden, 'Invariant subspace problem' (posted by tchow, 9 Feb 2009), http://www.openproblemgarden.org/op/invariant_subspace_problem (problem statement).
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_InvariantSubspaceProblem_Defs

namespace InvariantSubspaceProblem

theorem invariant_subspace_problem (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    [CompleteSpace H] [TopologicalSpace.SeparableSpace H] (hinf : ¬ FiniteDimensional ℂ H)
    (T : H →L[ℂ] H) : HasNontrivialClosedInvariantSubspace T := by sorry

end InvariantSubspaceProblem
