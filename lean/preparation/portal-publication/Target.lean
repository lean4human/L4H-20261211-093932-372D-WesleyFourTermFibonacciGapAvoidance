import Mathlib

def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 1 ≤ N →
    ∃ c : ℕ → Fin 2,
      ∀ x m : ℕ, 1 ≤ x → 1 ≤ m → x + 3 * Nat.fib m ≤ N →
        ¬ (∀ i : ℕ, i < 4 → c (x + i * Nat.fib m) = c x)
