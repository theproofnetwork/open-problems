/-
From Prove2Me: mission "hodge.computer: Eight powers · linear-section remainder" (https://prove2.me/missions/4bb298f6-fc8a-4373-879b-887d8124c892), main theorem `HodgeComputer.ShortPowerPresentation.certificate` (https://prove2.me/theorems/1d7a74dc-f59e-4005-838a-bc0bec8007a9).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/short-power-presentation/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerShortPowerPresentation

theorem HodgeComputer.ShortPowerPresentation.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.ShortPowerPresentation.n)
      HodgeComputer.ShortPowerPresentation.F
      HodgeComputer.ShortPowerPresentation.A
      HodgeComputer.ShortPowerPresentation.d
      HodgeComputer.ShortPowerPresentation.q := by
  sorry
