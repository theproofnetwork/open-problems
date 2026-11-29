/-
From Prove2Me, definition `InverseGalois_realizability` (https://prove2.me/definitions/f0e6f063-dde1-4682-bca8-bb78b5931b1c). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace InverseGalois

universe u v

/-- A realization of a group `G` as a Galois group over the field `K`: a type `L`
carrying a field structure and a `K`-algebra structure, such that `L / K` is a Galois
extension, together with a group isomorphism from `G` to `Gal(L/K) = L ≃ₐ[K] L`. -/
structure GaloisRealization (K : Type u) (G : Type v) [Field K] [Group G] where
  L : Type u
  to_field : Field L
  to_algebra : Algebra K L
  to_isGalois : IsGalois K L
  iso : G ≃* (L ≃ₐ[K] L)

/--
Say a group `G` is realizable over a field `K` if it
is isomorphic to the Galois group of a Galois extension
of `K`
-/
class IsRealizable (K : Type u) (G : Type v) [Field K] [Group G] where
  exists_realization : Nonempty (GaloisRealization K G)

end InverseGalois
