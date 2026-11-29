/-
From Prove2Me: mission "hodge.computer: Quadric contact · residual sector" (https://prove2.me/missions/5b42ef80-f9f4-4421-8392-bdb454c5626e), main theorem `HodgeComputer.QuadricContactResidual.certificate` (https://prove2.me/theorems/1a4e61c6-9821-4e86-b11a-97592d859b6c).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/quadric-contact-residual/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerQuadricContactResidual

theorem HodgeComputer.QuadricContactResidual.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.QuadricContactResidual.n)
      HodgeComputer.QuadricContactResidual.F
      HodgeComputer.QuadricContactResidual.A
      HodgeComputer.QuadricContactResidual.d
      HodgeComputer.QuadricContactResidual.q := by
  sorry
