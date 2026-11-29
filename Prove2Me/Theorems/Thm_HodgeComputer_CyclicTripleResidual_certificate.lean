/-
From Prove2Me: mission "hodge.computer: Cyclic triple cover · complementary character" (https://prove2.me/missions/42e8065d-e189-4f16-ac36-a174cb14d748), main theorem `HodgeComputer.CyclicTripleResidual.certificate` (https://prove2.me/theorems/3f5a07ea-4764-4a6d-b075-c4efc68383a4).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/cyclic-triple-residual/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerCyclicTripleResidual

theorem HodgeComputer.CyclicTripleResidual.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.CyclicTripleResidual.n)
      HodgeComputer.CyclicTripleResidual.F
      HodgeComputer.CyclicTripleResidual.A
      HodgeComputer.CyclicTripleResidual.d
      HodgeComputer.CyclicTripleResidual.q := by
  sorry
