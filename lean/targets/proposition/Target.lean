import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Data.Int.ModEq

/-- The term at index `n` of OEIS A347854, using Gamma for the fractional factorials. -/
noncomputable def BalaA347854Supercongruence.term (n : ℕ) : ℝ :=
  ((Nat.factorial (6 * n) : ℝ) /
    ((Nat.factorial (3 * n) : ℝ) * (Nat.factorial (2 * n) : ℝ))) *
  (Real.Gamma (1 + (n : ℝ) / 2) / Real.Gamma (1 + 3 * (n : ℝ) / 2))

/-- Bala's supercongruence for the integer values of the two Gamma-defined terms. -/
def wishpool_target_prop : Prop :=
  ∀ p n k : ℕ, Nat.Prime p → 5 ≤ p → 0 < n → 0 < k →
    ∃ x y : ℤ,
      (x : ℝ) = BalaA347854Supercongruence.term (n * p ^ k) ∧
      (y : ℝ) = BalaA347854Supercongruence.term (n * p ^ (k - 1)) ∧
      Int.ModEq ((p : ℤ) ^ (3 * k)) x y
