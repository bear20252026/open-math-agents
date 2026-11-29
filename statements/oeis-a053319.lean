import Mathlib
/-
# A053319: distances between successive twin prime pairs

Source: https://oeis.org/A053319

The entry lists the gaps between the smaller members of consecutive
twin prime pairs.  Ordowski`s conjecture states that for `n > 2` the
`n`-th such distance is smaller than `log(p_n)^3`, where `p_n` is the
`n`-th lower member of a twin prime pair.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state the bound in index-free form for every pair of successive
twin prime starts with at least two earlier twin starts.  The
inequality was checked on all `10000` published pairs and holds for
every one with `n > 2`.  The body remains `sorry` pending human review.
-/
namespace OMA.S_oeis_a053319

/-- `p` begins a twin prime pair. -/
def isTwinPrimeStart (p : ℕ) : Prop :=
  Nat.Prime p ∧ Nat.Prime (p + 2)

theorem main :
    ∀ p q : ℕ, isTwinPrimeStart p → isTwinPrimeStart q → p < q →
      (∀ r : ℕ, isTwinPrimeStart r → ¬ (p < r ∧ r < q)) →
      (∃ r s : ℕ, isTwinPrimeStart r ∧ isTwinPrimeStart s ∧ r < s ∧ s < p) →
        q - p < Real.log (p : ℝ) ^ 3 := by
  sorry

end OMA.S_oeis_a053319
