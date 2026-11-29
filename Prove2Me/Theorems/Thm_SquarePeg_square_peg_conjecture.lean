/-
From Prove2Me: mission "The Square Peg Problem (Toeplitz Conjecture)" (https://prove2.me/missions/d37b9527-5f5b-4eb5-88e7-f4a82398a5bc), main theorem `SquarePeg.square_peg_conjecture` (https://prove2.me/theorems/b8da5d5a-880e-4ac8-a8d4-f2315f02a9bf).
Source: Toeplitz, Ueber einige Aufgaben der Analysis situs, Verhandlungen der Schweizerischen Naturforschenden Gesellschaft (1911), 197. Statement as in Matschke, A survey on the square peg problem, Notices AMS 61(4) (2014), 346-352, Conjecture 1 (p. 346).
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib
import Prove2Me.Definitions.Def_SchoenfliesCurveCore
import Prove2Me.Definitions.Def_SquarePeg_shapes
import Prove2Me.Definitions.Def_SquarePeg_classes
import Prove2Me.Definitions.Def_SquarePeg_similarity

open Schoenflies

namespace SquarePeg

theorem square_peg_conjecture (C : Set Plane) (hC : IsJordanCurve C) :
    ∃ p1 p2 p3 p4 : Plane, p1 ∈ C ∧ p2 ∈ C ∧ p3 ∈ C ∧ p4 ∈ C ∧ IsSquare p1 p2 p3 p4 := by sorry

end SquarePeg
