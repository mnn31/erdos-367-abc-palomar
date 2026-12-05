module

public import Mathlib

/-!
# Erdős Problem 367: the abc upper bound `r/(r-1)` for two consecutive integers

Assuming the abc conjecture, for every `r ≥ 2` and every `ε > 1/(r-1)`,
`B_r(n) B_r(n+1) / n^{1+ε} → 0`, where `B r n` is the r-full part of `n`. This is known in substance
(de Weger and van de Woestijne, Acta Arith. 90 (1999), Prop. 3.3, for power-free parts; Shorey and
Tijdeman, Thm 8.1(a)); this entry formalizes it. The definitions and statement are those of
`FormalConjectures/ErdosProblems/367.lean` and `FormalConjectures/Wikipedia/ABC.lean` in
google-deepmind/formal-conjectures (PR #8897), with `type_of% ABC.abc` written out as the Prop
`ABC.abcConjecture`.
-/

@[expose] public section


namespace Erdos367

/--
`B r n` is the $r$-full part of $n$: the product of prime powers $p^a \| n$ with $a \geq r$.
-/
def B (r n : ℕ) : ℕ :=
  ∏ i ∈ n.factorization.support with r ≤ n.factorization i, i ^ n.factorization i

end Erdos367

namespace ABC

/-- The radical of `n`, the product of its distinct prime factors. -/
def radical (n : ℕ) : ℕ := n.primeFactors.prod id

/-- The abc conjecture, in the form of `ABC.abc` in formal-conjectures: for every `ε > 0` there are
only finitely many triples of pairwise coprime positive integers with `a + b = c` and
`c > rad(abc) ^ (1 + ε)`. -/
abbrev abcConjecture : Prop :=
  ∀ ε : ℝ, 0 < ε →
    {(a, b, c) : ℕ × ℕ × ℕ | 0 < a ∧ 0 < b ∧ 0 < c ∧ ({a, b, c} : Set ℕ).Pairwise Nat.Coprime ∧
    a + b = c ∧ (radical <| a * b * c : ℝ)^(1 + ε) < c}.Finite

end ABC

open Filter

namespace Erdos367

/-- Under abc, the exponent `1 + 1/(r-1)` cannot be exceeded for `k = 2`. -/
theorem erdos_367.variants.higher_full_parts_abc_two (habc : ABC.abcConjecture) :
    ∀ r : ℕ, 2 ≤ r → ∀ ε : ℝ, 1 / ((r : ℝ) - 1) < ε →
      Tendsto (fun n ↦ ((∏ m ∈ .Ico n (n + 2), B r m : ℕ) : ℝ) / (n : ℝ) ^ (1 + ε))
        atTop (nhds 0) := by
  sorry

end Erdos367
