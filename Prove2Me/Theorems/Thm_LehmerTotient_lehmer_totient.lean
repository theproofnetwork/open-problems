/-
From Prove2Me: mission "Lehmer's totient problem: $\varphi(n)\mid n-1$ implies $n$ is prime" (https://prove2.me/missions/d73af938-cde6-4d54-8cef-85885502a3e9), main theorem `LehmerTotient.lehmer_totient` (https://prove2.me/theorems/7809317f-ab1e-5718-860a-6799540c6bb6).
Source: D. H. Lehmer, On Euler's totient function, Bull. Amer. Math. Soc. 38 (1932), 745–751, equation (1) and the question of composite solutions, https://doi.org/10.1090/S0002-9904-1932-05521-5
Apache-2.0 per Prove2Me's terms.
-/
import Mathlib

namespace LehmerTotient
theorem lehmer_totient {n : Nat} (hn : 1 < n)
    (h : Nat.totient n ∣ n - 1) : Nat.Prime n := by sorry
end LehmerTotient
