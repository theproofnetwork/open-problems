/-
From Prove2Me, definition `Dubner_TwinPrimes` (https://prove2.me/definitions/cfe3ffe2-367b-46ab-a202-fb365bbc6dfc). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace Dubner

/-- Dubner (1999–2000), §1: a *t-prime* is "a prime which has a twin", i.e. a prime `p`
such that `p - 2` or `p + 2` is also prime. -/
def IsTPrime (p : ℕ) : Prop := p.Prime ∧ ((p - 2).Prime ∨ (p + 2).Prime)

/-- Dubner (1999–2000), §1: a *middle number* is "the number sandwiched between a pair of
twin primes", i.e. `m` such that `m - 1` and `m + 1` are both prime. -/
def IsMiddleNumber (m : ℕ) : Prop := (m - 1).Prime ∧ (m + 1).Prime

/-- A *Chen prime*: a prime `p` such that `p + 2` has at most two prime factors,
counted with multiplicity. -/
def IsChenPrime (p : ℕ) : Prop := p.Prime ∧ (p + 2).primeFactorsList.length ≤ 2

instance : DecidablePred IsTPrime := fun _ => by unfold IsTPrime; infer_instance
instance : DecidablePred IsMiddleNumber := fun _ => by unfold IsMiddleNumber; infer_instance
instance : DecidablePred IsChenPrime := fun _ => by unfold IsChenPrime; infer_instance

end Dubner
