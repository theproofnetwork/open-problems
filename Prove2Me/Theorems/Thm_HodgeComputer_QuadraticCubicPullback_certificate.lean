/-
From Prove2Me: mission "hodge.computer: Quadratic pullback · residual density" (https://prove2.me/missions/c7279be2-4019-4528-99df-09d0b2f8a56a), main theorem `HodgeComputer.QuadraticCubicPullback.certificate` (https://prove2.me/theorems/1bf1de52-286c-4e37-87a7-0b5a718fd6e6).
Source: https://github.com/hodge-computer/sextics/blob/83fbf5c9a0afe9136ce4f1ed324d085a2c899bd0/data/quadratic-cubic-pullback/instance.rec
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_HodgeComputerQuadraticCubicPullback

theorem HodgeComputer.QuadraticCubicPullback.certificate :
    HodgeComputer.HasCertificate
      (n := HodgeComputer.QuadraticCubicPullback.n)
      HodgeComputer.QuadraticCubicPullback.F
      HodgeComputer.QuadraticCubicPullback.A
      HodgeComputer.QuadraticCubicPullback.d
      HodgeComputer.QuadraticCubicPullback.q := by
  sorry
