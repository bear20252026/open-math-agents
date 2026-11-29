import Mathlib
/-
# A213653: least semiprime with a given digit sum

Source: https://oeis.org/A213653

The sequence assigns to each `n` the least semiprime whose decimal
digits sum to `n`, or `0` when no such number exists (this happens
exactly when `n` is a positive multiple of `9`).  Hasler conjectures
that every term exceeding `278`, with the sole exception of `10001`,
ends in the digit `9`.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state that conjecture.  An independent sieve up to `10 ^ 8`
reproduced the published values for `n <= 72` exactly (including all
zero terms) and found no violation of the digit claim.  The body
remains `sorry` pending human review.
-/
namespace OMA.S_oeis_a213653

/-- The sum of the decimal digits of `m`. -/
def digitSum (m : ℕ) : ℕ := (Nat.digits 10 m).sum

/-- `m` is a semiprime: a product of two primes. -/
def isSemiprime (m : ℕ) : Prop :=
  ∃ p q : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ m = p * q

/-- The least semiprime with decimal digit sum `n`, or `0` if none
exists. -/
noncomputable def leastSemiprimeDigitSum (n : ℕ) : ℕ := by
  classical
  exact if h : ∃ m : ℕ, isSemiprime m ∧ digitSum m = n then
    Nat.find h
  else 0

/-- Conjecture: every term greater than `278`, apart from `10001`,
ends in the digit `9`. -/
theorem main :
    ∀ n : ℕ, 278 < leastSemiprimeDigitSum n →
      leastSemiprimeDigitSum n ≠ 10001 →
        leastSemiprimeDigitSum n % 10 = 9 := by
  sorry

end OMA.S_oeis_a213653
