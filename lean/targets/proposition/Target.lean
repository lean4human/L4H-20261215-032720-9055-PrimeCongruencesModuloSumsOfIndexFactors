import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ), 0 < m →
    ∀ (ε : ℤ), (ε = 1 ∨ ε = -1) →
      ∃ n : ℕ, 0 < n ∧
        Int.ModEq (Int.ofNat (m + n)) (Int.ofNat (Nat.nth Nat.Prime (m * n - 1))) ε ∧
        (2 < m → n ≤ m * (m - 1) / 2)
