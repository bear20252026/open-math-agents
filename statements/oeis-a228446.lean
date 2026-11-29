import Mathlib
/-
# A228446: odd numbers as a prime plus a pronic number

Source: https://oeis.org/A228446

Sun`s conjecture 1.4 asserts that every odd integer greater than `3`
can be written as `p + x * (x + 1)` with `p` prime and `x` a positive
integer.  The sequence records the smallest such prime for each odd
argument.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state the existence conjecture.  An independent convolution
computation found a representation for every odd `m` in `[5, 5 * 10 ^ 6]`,
and a direct search reproduced the published smallest primes for the
first indices.  The body remains `sorry` pending human review.
-/
namespace OMA.S_oeis_a228446

/-- Every odd number greater than `3` is a prime plus a pronic number. -/
theorem main :
    ∀ m : ℕ, Odd m → 3 < m →
      ∃ p x : ℕ, Nat.Prime p ∧ 0 < x ∧ m = p + x * (x + 1) := by
  sorry

end OMA.S_oeis_a228446
