import Mathlib
/-
# A306431: Giuga`s congruence and primality

Source: https://oeis.org/A306431

Giuga`s conjecture asserts that a natural number `x > 1` dividing
`1 + sum_{k=1}^{x-1} k ^ (x - 1)` must be prime.  The entry records the
least `x > 1` such that `n * x` divides that quantity.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state the primality assertion directly.  An independent modular
computation found no composite solution up to `20000`.  The body remains
`sorry` pending human review.
-/
namespace OMA.S_oeis_a306431

theorem main :
    ∀ x : ℕ, 1 < x →
      x ∣ 1 + ∑ k ∈ Finset.Icc 1 (x - 1), k ^ (x - 1) →
        Nat.Prime x := by
  sorry

end OMA.S_oeis_a306431
