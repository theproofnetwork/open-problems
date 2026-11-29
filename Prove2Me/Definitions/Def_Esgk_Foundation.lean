/-
From Prove2Me, definition `Esgk_Foundation` (https://prove2.me/definitions/52830133-b5cb-4039-8750-1be311517c02). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_Esgk_PlanarGeneralPosition

/-
Copyright (c) 2026 Adam McKenna. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Adam McKenna
-/


/-!
# Foundation — indexed planar configurations

The numerical targets are stated for injective maps `Fin n → ℝ²`; this module
provides that configuration type and its associated finite set.
-/

namespace Esgk

open EuclideanGeometry

/-- Alias for the ambient plane in this problem. -/
abbrev Point : Type := ℝ²

/-- An indexed configuration of `n` points in the plane. -/
abbrev Config (n : ℕ) : Type := Fin n → Point

/-- Image-finset of an indexed configuration: the set of points that appear in `p`. -/
noncomputable def Config.toFinset {n : ℕ} (p : Config n) : Finset Point := Finset.image p Finset.univ

end Esgk
