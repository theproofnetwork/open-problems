/-
From Prove2Me: mission "Birkhoff's Retrograde Global-Section Conjecture in the Planar Circular Restricted Three-Body Problem" (https://prove2.me/missions/7fefbc49-9c05-4183-9365-4d1bc25259fe), main theorem `BirkhoffGlobalSection.birkhoff_retrograde_global_section` (https://prove2.me/theorems/deae0f6b-c4a7-4155-9e1b-5271f7fc5f89).
Source: Birkhoff, The restricted problem of three bodies (1915), https://doi.org/10.1007/BF03015982; Liu--Salomão, Section 1.4, https://arxiv.org/abs/2506.17867v2. This is the universal finite-mass, all-subcritical open target for one labeled primary.
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_BirkhoffGlobalSection

namespace BirkhoffGlobalSection

/-- An existential, labeled-primary formulation of Birkhoff's retrograde-orbit
global-section problem. The rational page and all return conditions are stated
in the antipodal quotient, using a smooth Levi-Civita lift. -/
theorem birkhoff_retrograde_global_section (μ c : ℝ)
    (hμ0 : 0 < μ) (hμ1 : μ < 1)
    (hc : belowFirstCriticalValue μ c)
    (φ : Flow ℝ (LeftEnergyState μ c))
    (hφ : IsLeviCivitaHamiltonianFlow μ c φ)
    (hanti : IsAntipodallyEquivariantFlow μ c φ) :
    ∃ δ : AntipodalPeriodicTrajectory φ,
      IsGeometricBirkhoffRetrogradeTrajectory φ δ ∧
        RationalDiskLikeGlobalSurfaceOfSection φ hanti
          (antipodalTrajectoryDoubleLift φ hanti δ) := by sorry

end BirkhoffGlobalSection
