/-
From Prove2Me, definition `gilbreath_triangle` (https://prove2.me/definitions/54d54393-a9a5-4c00-b9f5-108b4f94026c). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Gilbreath

/-- One step of the Gilbreath triangle: the sequence of absolute differences of
consecutive terms of `a`, i.e. `absDiff a n = |a (n + 1) - a n|`. -/
def absDiff (a : ℕ → ℕ) : ℕ → ℕ := fun n => Int.natAbs ((a (n + 1) : ℤ) - (a n : ℤ))

/-- `iterAbsDiff a k` is the `k`-th iterated absolute-difference row of `a`:
row `0` is `a` itself and each subsequent row is `absDiff` of the previous one. -/
def iterAbsDiff (a : ℕ → ℕ) : ℕ → (ℕ → ℕ)
  | 0 => a
  | k + 1 => absDiff (iterAbsDiff a k)

/-- Row `k` of Gilbreath's triangle. Row `0` is the increasing sequence of all
primes, `d 0 n = Nat.nth Nat.Prime n` (so `d 0 0 = 2`, `d 0 1 = 3`, ...), and
row `k + 1` is the sequence of absolute differences of consecutive entries of
row `k`. -/
noncomputable def d (k : ℕ) : ℕ → ℕ := iterAbsDiff (fun n => Nat.nth Nat.Prime n) k

@[simp] theorem iterAbsDiff_zero (a : ℕ → ℕ) : iterAbsDiff a 0 = a := rfl

@[simp] theorem iterAbsDiff_succ (a : ℕ → ℕ) (k : ℕ) :
    iterAbsDiff a (k + 1) = absDiff (iterAbsDiff a k) := rfl

@[simp] theorem d_zero_apply (n : ℕ) : d 0 n = Nat.nth Nat.Prime n := rfl

@[simp] theorem d_succ (k : ℕ) : d (k + 1) = absDiff (d k) := rfl

theorem d_succ_apply (k n : ℕ) : d (k + 1) n = Int.natAbs ((d k (n + 1) : ℤ) - (d k n : ℤ)) :=
  rfl

/-- Peeling one difference off the front instead of the back. -/
theorem iterAbsDiff_succ' (a : ℕ → ℕ) (k : ℕ) :
    iterAbsDiff a (k + 1) = iterAbsDiff (absDiff a) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterAbsDiff_succ (k := k + 1), ih, iterAbsDiff_succ]

/-- Iterating the difference operator starting from row `k` lands on row `k + j`. -/
theorem iterAbsDiff_d (k j : ℕ) : iterAbsDiff (d k) j = d (k + j) := by
  induction j with
  | zero => simp
  | succ j ih => rw [iterAbsDiff_succ, ih, ← Nat.add_assoc, d_succ]

end Gilbreath
