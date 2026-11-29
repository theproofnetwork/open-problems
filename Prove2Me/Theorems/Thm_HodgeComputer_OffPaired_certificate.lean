/-
From Prove2Me: mission "hodge.computer: Broken paired signs" (https://prove2.me/missions/b8ab8306-843b-4b01-9ba8-d5c07fdbee9d), main theorem `HodgeComputer.OffPaired.certificate` (https://prove2.me/theorems/2690f31b-5e97-46f4-99c6-46d44a444273).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/off-paired/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerOffPaired

theorem HodgeComputer.OffPaired.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.OffPaired.n)
      HodgeComputer.OffPaired.F
      HodgeComputer.OffPaired.A
      HodgeComputer.OffPaired.d
      HodgeComputer.OffPaired.q := by
  sorry
