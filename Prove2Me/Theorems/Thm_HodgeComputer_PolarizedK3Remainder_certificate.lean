/-
From Prove2Me: mission "hodge.computer: Polarized split · K3 remainder" (https://prove2.me/missions/eeaf3b1e-8563-4e8f-8fcf-b85362ed4f81), main theorem `HodgeComputer.PolarizedK3Remainder.certificate` (https://prove2.me/theorems/54f0eec4-72e7-4407-8ef6-9475bd3b9244).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/polarized-k3-remainder/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerPolarizedK3Remainder

theorem HodgeComputer.PolarizedK3Remainder.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.PolarizedK3Remainder.n)
      HodgeComputer.PolarizedK3Remainder.F
      HodgeComputer.PolarizedK3Remainder.A
      HodgeComputer.PolarizedK3Remainder.d
      HodgeComputer.PolarizedK3Remainder.q := by
  sorry
