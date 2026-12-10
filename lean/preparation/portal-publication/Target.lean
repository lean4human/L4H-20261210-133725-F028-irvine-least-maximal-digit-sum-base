import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Data.Rat.Floor

/-- Irvine's formula for the least base maximizing the digit sum in OEIS A394431. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 8 < n →
    let b := ⌈((n + 1 : ℕ) : ℚ) / 2⌉₊
    let digitSum (c : ℕ) := (Nat.digits c n).sum
    1 < b ∧ b < n ∧
      (∀ c : ℕ, 1 < c → c < n → digitSum c ≤ digitSum b) ∧
      ∀ c : ℕ, 1 < c → c < b → digitSum c < digitSum b
