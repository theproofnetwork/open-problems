/-
From Prove2Me: mission "hodge.computer: Coupled Klein · nontrivial character" (https://prove2.me/missions/3e848e5c-c258-4474-a003-d352b55ac45a), main theorem `HodgeComputer.KleinCoupledCharacter.certificate` (https://prove2.me/theorems/3746ec08-f2c0-4bb4-94eb-0df75d6dd882).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/klein-coupled-character/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerKleinCoupledCharacter

theorem HodgeComputer.KleinCoupledCharacter.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.KleinCoupledCharacter.n)
      HodgeComputer.KleinCoupledCharacter.F
      HodgeComputer.KleinCoupledCharacter.A
      HodgeComputer.KleinCoupledCharacter.d
      HodgeComputer.KleinCoupledCharacter.q := by
  sorry
