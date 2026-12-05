module

public import Erdos367Abc

@[expose] public section

open Filter

namespace Erdos367

theorem erdos_367.variants.higher_full_parts_abc_two (habc : ABC.abcConjecture) :
    ∀ r : ℕ, 2 ≤ r → ∀ ε : ℝ, 1 / ((r : ℝ) - 1) < ε →
      Tendsto (fun n ↦ ((∏ m ∈ .Ico n (n + 2), B r m : ℕ) : ℝ) / (n : ℝ) ^ (1 + ε))
        atTop (nhds 0) :=
  ErdosLean.Erdos367EvenR.erdos_367.variants.higher_full_parts_abc_two habc

end Erdos367
