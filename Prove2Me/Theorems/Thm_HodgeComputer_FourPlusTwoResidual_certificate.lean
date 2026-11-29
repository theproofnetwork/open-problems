/-
From Prove2Me: mission "hodge.computer: Four plus two · suspension remainder" (https://prove2.me/missions/943587a6-8b99-482d-bd65-2c7c156ea445), main theorem `HodgeComputer.FourPlusTwoResidual.certificate` (https://prove2.me/theorems/a2e2bf50-dad9-4802-a2ec-9e0cdde364be).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/four-plus-two-residual/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerFourPlusTwoResidual

theorem HodgeComputer.FourPlusTwoResidual.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.FourPlusTwoResidual.n)
      HodgeComputer.FourPlusTwoResidual.F
      HodgeComputer.FourPlusTwoResidual.A
      HodgeComputer.FourPlusTwoResidual.d
      HodgeComputer.FourPlusTwoResidual.q := by
  sorry
