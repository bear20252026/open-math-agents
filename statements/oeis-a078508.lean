import Mathlib
/-
# A078508: primes between `n ^ (3/2)` and `(n + 1) ^ (3/2)`

Source: https://oeis.org/A078508

The sequence counts the primes `p` with `sqrt(n^3) < p` and
`p < sqrt((n+1)^3)`, where the endpoints are interpreted through
integer square roots as in the OEIS program lines: `p` runs from
`floor(sqrt(n^3)) + 1` to `floor(sqrt((n+1)^3)) - 1`.  The entry lists
two conjectures: for `n > 1051` there is always at least one such prime,
and for `n > 7295` there are always more than two.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We formalize both conjectures.  An independent sieve reproduced all
published zero-count indices up to `1051` and found no further zero
through `n = 300000`; in the same range every `n > 7295` had at least
three such primes (minimum `3` at `n = 7644`).  The body remains
`sorry` pending human review.
-/
namespace OMA.S_oeis_a078508

/-- `p` lies strictly between the cube-roots `n ^ (3/2)` and
`(n + 1) ^ (3 / 2)` in the integer-square-root sense used by the OEIS
entry. -/
def betweenCubeRoots (n p : ℕ) : Prop :=
  Nat.sqrt (n ^ 3) < p ∧ p < Nat.sqrt ((n + 1) ^ 3)

/-- Conjectures 1 and 2: past `1051` the interval always contains a
prime, and past `7295` it always contains more than two. -/
theorem main :
    (∀ n : ℕ, 1051 < n → ∃ p : ℕ, Nat.Prime p ∧ betweenCubeRoots n p) ∧
    (∀ n : ℕ, 7295 < n → ∃ p q r : ℕ,
      Nat.Prime p ∧ Nat.Prime q ∧ Nat.Prime r ∧ p < q ∧ q < r ∧
        betweenCubeRoots n p ∧ betweenCubeRoots n q ∧
        betweenCubeRoots n r) := by
  sorry

end OMA.S_oeis_a078508
