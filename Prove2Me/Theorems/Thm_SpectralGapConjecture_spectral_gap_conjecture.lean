/-
From Prove2Me: mission "Spectral Gap Conjecture (Wikipedia): Random Elements of SU(2)" (https://prove2.me/missions/ca46da98-b555-47c0-a211-425bdc30f483), main theorem `SpectralGapConjecture.spectral_gap_conjecture` (https://prove2.me/theorems/e43d342d-928b-440d-a2e6-26a61d5c565d).
Source: Wikipedia, "Spectral gap conjecture" (https://en.wikipedia.org/wiki/Spectral_gap_conjecture), section Statement; Fisher, Out(F_n) and the spectral gap conjecture, arXiv:math/0601050, Conjecture 1.1
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SpectralGapConjecture_HeckeSU

open MeasureTheory

namespace SpectralGapConjecture

theorem spectral_gap_conjecture (n : ℕ) (hn : 2 < n) :
    ∀ᵐ g ∂(Measure.pi fun _ : Fin n => haarSU 2), HasSpectralGap (haarSU 2) g := by sorry

end SpectralGapConjecture
