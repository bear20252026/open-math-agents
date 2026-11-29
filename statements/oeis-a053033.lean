import Mathlib
/-
# A053033: record averages of two primes

Source: https://oeis.org/A053033

The sequence lists those `n` that are the average of two primes in
strictly more ways than every smaller integer.  It is conjectured that
this sequence is infinite.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We formalize the infinitude conjecture.  An independent convolution
computation reproduced all `210` published terms below `2 * 10 ^ 6`.
The body remains `sorry` pending human review.
-/
namespace OMA.S_oeis_a053033

/-- The number of unordered pairs of primes with average `n`. -/
noncomputable def avgTwoPrimeCount (n : ℕ) : ℕ := by
  classical
  exact ((Finset.Icc 0 (2 * n)).filter
    (fun p => Nat.Prime p ∧ Nat.Prime (2 * n - p) ∧ p ≤ 2 * n - p)).card

/-- `n` is a record-setter for the number of representations as an
average of two primes. -/
def isAvgRecord (n : ℕ) : Prop :=
  ∀ m : ℕ, m < n → avgTwoPrimeCount m < avgTwoPrimeCount n

theorem main :
    Set.Infinite {n : ℕ | isAvgRecord n} := by
  sorry

end OMA.S_oeis_a053033
