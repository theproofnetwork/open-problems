/-
From Prove2Me: mission "hodge.computer: Simultaneous permutations · standard sector" (https://prove2.me/missions/cc0cd35f-837a-4882-acaf-0a6da9381522), main theorem `HodgeComputer.DiagonalPermutation.certificate` (https://prove2.me/theorems/be901a67-adc3-4525-b8cd-0c5eff1d3727).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/diagonal-permutation/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerDiagonalPermutation

theorem HodgeComputer.DiagonalPermutation.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.DiagonalPermutation.n)
      HodgeComputer.DiagonalPermutation.F
      HodgeComputer.DiagonalPermutation.A
      HodgeComputer.DiagonalPermutation.d
      HodgeComputer.DiagonalPermutation.q := by
  sorry
