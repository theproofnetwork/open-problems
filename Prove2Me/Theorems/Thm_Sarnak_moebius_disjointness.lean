/-
From Prove2Me: mission "Sarnak's Möbius disjointness conjecture" (https://prove2.me/missions/87c264df-a727-48b4-a820-51dbc361e120), main theorem `Sarnak.moebius_disjointness` (https://prove2.me/theorems/833b3b8b-c738-5188-80a7-4a4b4c95bad4).
Source: Peter Sarnak, Three Lectures on the Mobius Function Randomness and Dynamics, Lecture 1, Conjecture 4 (p. 4), with equation (6) (p. 2). https://publications.ias.edu/sites/default/files/MobiusFunctionsLectures%282%29.pdf
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open scoped BigOperators Topology

theorem Sarnak.moebius_disjointness {X : Type*} [MetricSpace X] [CompactSpace X]
    (T : X → X) (hT : Continuous T) (hzero : Dynamics.coverEntropy T Set.univ = 0)
    (f : X → ℂ) (hf : Continuous f) (x : X) :
    Filter.Tendsto (fun N : ℕ =>
      (∑ n ∈ Finset.Icc 1 N, (ArithmeticFunction.moebius n : ℂ) * f ((T^[n]) x)) / (N : ℂ))
      Filter.atTop (𝓝 0) := by sorry
