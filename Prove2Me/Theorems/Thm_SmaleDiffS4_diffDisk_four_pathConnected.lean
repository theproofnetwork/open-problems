/-
From Prove2Me: mission "Smale's question: the homotopy type of Diff(S⁴)" (https://prove2.me/missions/024b9a07-2c44-454c-9cb7-8282b1dabe90), main theorem `SmaleDiffS4.diffDisk_four_pathConnected` (https://prove2.me/theorems/5ecceafe-4175-46c1-a6dd-fd27ddd396c5).
Source: Open Problem Garden, 'What is the homotopy type of the group of diffeomorphisms of the 4-sphere?' (S. Smale; posted by rybu, 2009), http://www.openproblemgarden.org/op/what_is_the_homotopy_type_of_the_group_of_diffeomorphisms_of_the_4_sphere — Problem statement: 'It is unknown whether or not it is connected'.
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SmaleDiffS4_Basic

open SmaleDiffS4

namespace SmaleDiffS4

theorem diffDisk_four_pathConnected : PathConnectedSpace (DiffDisk 4) := by sorry

end SmaleDiffS4
