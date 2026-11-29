import Mathlib
/-
# A016016: iterations of Reverse and Add needed to reach a palindrome

Source: https://oeis.org/A016016

For `n >= 1` the entry `a(n)` counts how many steps of the
Reverse-Then-Add map `x -> x + rev(x)` are needed to reach a
palindromic number, recording `-1` when no palindrome is ever reached.
It is conjectured that `a(196) = -1`: starting from `196` the iteration
never reaches a palindrome.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state the conjecture as the non-existence of a palindromic iterate.
An independent big-integer computation reproduced all published values
for `n <= 98` and found no palindrome among the first `20000` iterates
starting from `196`.  The body remains `sorry` pending human review.
-/
namespace OMA.S_oeis_a016016

/-- Decimal reversal of `m`: its digits read backwards. -/
def revDecimal (m : ℕ) : ℕ :=
  (List.reverse (Nat.digits 10 m)).foldl (fun acc d => 10 * acc + d) 0

/-- `m` is palindromic in base `10`. -/
def isPalindrome (m : ℕ) : Prop := Nat.digits 10 m = (Nat.digits 10 m).reverse

/-- The iterates of Reverse-Then-Add starting at `m`. -/
def revAddSeq (m : ℕ) : ℕ → ℕ
  | 0 => m
  | k + 1 => revAddSeq m k + revDecimal (revAddSeq m k)

theorem main :
    ¬ ∃ k : ℕ, isPalindrome (revAddSeq 196 k) := by
  sorry

end OMA.S_oeis_a016016
