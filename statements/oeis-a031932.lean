import Mathlib
/-
# A031932: lower prime of a consecutive prime pair at distance 14

Source: https://oeis.org/A031932

The sequence lists the smaller member `p` of two consecutive primes
whose difference is exactly `14`.  It is conjectured that infinitely
many such pairs exist.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

An independent sieve reproduced all `40` published terms exactly up to
`7703`, found `1396` examples below `300000`, and verified the recorded
growth bound `a(n+1) < a(n)^(1+1/n)` on that range.  We state the
infinitude clause of the conjecture; the body remains `sorry` pending
human review.
-/
namespace OMA.S_oeis_a031932

/-- `p` is the smaller of two consecutive primes at distance `14`. -/
def isGap14Prime (p : ℕ) : Prop :=
  Nat.Prime p ∧ Nat.Prime (p + 14) ∧
    ∀ t : ℕ, p < t → t < p + 14 → ¬ Nat.Prime t

theorem main :
    Set.Infinite {p : ℕ | isGap14Prime p} := by
  sorry

end OMA.S_oeis_a031932
