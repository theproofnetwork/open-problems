/-
From Prove2Me: mission "A rank-$2$ elliptic curve over $\mathbb{Q}$ with finite Shafarevich–Tate group" (https://prove2.me/missions/de627ddc-7e70-4749-8e61-e236684c372e), main theorem `Rank2Sha.curve389a1_finite_sha` (https://prove2.me/theorems/969457db-f9ab-5e58-82b9-2f51c8173c1c).
Source: J. H. Silverman, The Arithmetic of Elliptic Curves, 2nd ed., Graduate Texts in Mathematics 106, Springer 2009, https://doi.org/10.1007/978-0-387-09494-6, Chapter X, Section 4 (conjectured finiteness of the Shafarevich-Tate group) ; W. Stein and C. Wuthrich, Algorithms for the arithmetic of elliptic curves using Iwasawa theory, Math. Comp. 82 (2013), 1757-1792, https://doi.org/10.1090/S0025-5718-2012-02649-4, Section 1.1: "The group Ш(E/Q) is not known to be finite for even a single elliptic curve with r_an ≥ 2." ; https://www.lmfdb.org/EllipticCurve/Q/389/a/1
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Rank2Sha_Curves
import Prove2Me.Definitions.Def_Rank2Sha_TateShafarevich

namespace Rank2Sha
theorem curve389a1_finite_sha :
    2 ≤ Module.finrank ℤ curve389a1.Point ∧ Finite curve389a1.tateShafarevich := by sorry
end Rank2Sha
