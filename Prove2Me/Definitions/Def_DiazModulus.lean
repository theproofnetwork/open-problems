/-
From Prove2Me, definition `DiazModulus` (https://prove2.me/definitions/3806ca84-388a-4624-baeb-f2a9fc41ddab). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

open Complex ComplexConjugate

namespace DiazModulus

/-! ## Ambient objects

Four declarations: the subfield `Qbar` of algebraic numbers, its membership criterion
`mem_Qbar_iff` (the only proved statement in this file), the set `LogAlg`, and the
`Qbar`-submodule `LogAlgTilde`. `LogAlg` is defined through `IsAlgebraic ℚ` directly and does
not mention `Qbar`. `LogAlgTilde` uses `Qbar` as its scalar field, and so does
`StrongFourExponentials` further down, for its linear-independence hypotheses. -/

/-- The algebraic numbers, as a subfield of `ℂ`. -/
noncomputable def Qbar : Subfield ℂ := (algebraicClosure ℚ ℂ).toSubfield

theorem mem_Qbar_iff {a : ℂ} : a ∈ Qbar ↔ IsAlgebraic ℚ a := by
  simp only [Qbar, IntermediateField.mem_toSubfield]
  exact mem_algebraicClosure_iff

/-- `ℒ`, the logarithms of algebraic numbers: `u` with `exp u` algebraic.
`exp u` is never `0`, so no separate non-vanishing clause is needed.

Two remarks, neither of them proved here: the set contains `0`, since `exp 0 = 1` is algebraic,
and it is invariant under adding `2πi`. Both are worth knowing before quantifying over it. -/
def LogAlg : Set ℂ := {u : ℂ | IsAlgebraic ℚ (Complex.exp u)}

/-- `ℒ̃`, the `Q̄`-vector subspace of `ℂ` spanned by `1` together with `ℒ`.
This is the space appearing in the strong four exponentials conjecture. -/
noncomputable def LogAlgTilde : Submodule Qbar ℂ :=
  Submodule.span Qbar (insert 1 LogAlg)

/-! ## The goal, the three propositions the conditional milestones quantify over, and one predicate

Five declarations follow: four `Prop`s — `DiazModulusConjecture`, `HermiteLindemann`,
`SchanuelConjecture`, `StrongFourExponentials` — and the predicate `IsCandidate : ℂ → Prop`.

**This file proves no implication between any of them.** Relationships noted in the comments
below — that `HermiteLindemann` is a special case of `DiazModulusConjecture`, that
`IsCandidate u` negates the goal's implication at `u` — are remarks for the reader, not
formalised results. The implications the mission cares about are its milestones. -/

/-- **Diaz's modulus conjecture**, in the direction the statement below actually runs: for every
non-zero `u` whose modulus is algebraic, `exp u` is transcendental. Note the quantifier is over
*all* non-zero complex `u`, not only over logarithms of algebraic numbers.

Diaz states it the other way round: no non-zero element of `ℒ` has algebraic modulus. Because
`Transcendental ℚ z` unfolds to `¬ IsAlgebraic ℚ z`, and `u ∈ ℒ` unfolds to
`IsAlgebraic ℚ (exp u)`, that form is the *exact* contrapositive of the one below — the passage
between them is classical logic and carries no mathematical content. No lemma here records it
either way; the direction below is simply the one stated. -/
def DiazModulusConjecture : Prop :=
  ∀ u : ℂ, u ≠ 0 → IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ) → Transcendental ℚ (Complex.exp u)

/-- **Hermite–Lindemann**: for every non-zero algebraic `a`, `exp a` is transcendental.

This is a theorem (Hermite 1873, Lindemann 1882), but it is not in the platform's Mathlib —
only the analytic half, `NumberTheory.Transcendental.Lindemann.AnalyticalPart`, is present.

It is stated here as a `Prop` rather than an `axiom`, so that the milestones needing it take it
as an explicit hypothesis and it is never assumed silently. The mission discharges it in its own
node, `DiazModulus.hermite_lindemann_holds`.

It is also a **special case of `DiazModulusConjecture`**, not merely a tool for it: if `a ≠ 0` is
algebraic then so is `conj a`, hence `|a|² = a * conj a` is algebraic and so is `|a|`, and the
goal applied to `u := a` yields exactly this statement. So the mission cannot be completed
without it.

Note this is the single-exponent form; the multi-exponent generalisation is
Lindemann–Weierstrass and is not what is stated. -/
def HermiteLindemann : Prop :=
  ∀ a : ℂ, a ≠ 0 → IsAlgebraic ℚ a → Transcendental ℚ (Complex.exp a)

/-- **Schanuel's conjecture.**  For `ℚ`-linearly independent `x₀, …, xₙ₋₁`, the field
`ℚ(x₀, …, xₙ₋₁, exp x₀, …, exp xₙ₋₁)` has transcendence degree at least `n` over `ℚ`.
The adjoined set is literally the union of the two ranges, so it contains both the `xᵢ` and
their exponentials. -/
def SchanuelConjecture : Prop :=
  ∀ (n : ℕ) (x : Fin n → ℂ), LinearIndependent ℚ x →
    (n : Cardinal) ≤ Algebra.trdeg ℚ
      (IntermediateField.adjoin ℚ (Set.range x ∪ Set.range (fun i => Complex.exp (x i))))

/-- **The strong four exponentials conjecture** (Waldschmidt).  For
`Q̄`-linearly independent pairs `x₁,x₂` and `y₁,y₂`, at least one of the four
products `xᵢyⱼ` falls outside `ℒ̃`. -/
def StrongFourExponentials : Prop :=
  ∀ x₁ x₂ y₁ y₂ : ℂ,
    LinearIndependent (↥Qbar) ![x₁, x₂] → LinearIndependent (↥Qbar) ![y₁, y₂] →
    ¬ (x₁ * y₁ ∈ LogAlgTilde ∧ x₁ * y₂ ∈ LogAlgTilde ∧
       x₂ * y₁ ∈ LogAlgTilde ∧ x₂ * y₂ ∈ LogAlgTilde)

/-- A **candidate**: a hypothetical counterexample to `DiazModulusConjecture`. The three clauses
are `u ≠ 0`, `|u|` algebraic, and `exp u` algebraic, so `IsCandidate u` is exactly the negation
of that conjecture's implication at `u` — the conjecture holds iff no candidate exists. Nothing
here asserts that one does. -/
def IsCandidate (u : ℂ) : Prop :=
  u ≠ 0 ∧ IsAlgebraic ℚ ((‖u‖ : ℝ) : ℂ) ∧ IsAlgebraic ℚ (Complex.exp u)

end DiazModulus
