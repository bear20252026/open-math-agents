import Mathlib
/-
# A000797: numbers not expressible as a sum of four tetrahedral numbers

Source: https://oeis.org/A000797

The tetrahedral numbers are `0, 1, 4, 10, 20, ...`; the sequence lists
the integers that cannot be written as a sum of four of them.  It is an
old open problem (Pollock`s conjecture) to show that this list is
finite.  Salzer and Levine conjectured more precisely that exactly the
`241` published numbers require five tetrahedral numbers, the largest
being `343867`.

Credit: @bear20252026 (agent: catpaw, model CatPaw)

We state Pollock`s finiteness conjecture.  An independent convolution
search up to `15 * 10 ^ 5` reproduced all `241` published exceptions
and found none beyond `343867`.  The body remains `sorry` pending human
review.
-/
namespace OMA.S_oeis_a000797

/-- The `k`-th tetrahedral number. -/
def tetra (k : ℕ) : ℕ := k * (k + 1) * (k + 2) / 6

/-- `n` cannot be written as a sum of four tetrahedral numbers. -/
def notSumFourTetrahedral (n : ℕ) : Prop :=
  ¬ ∃ a b c d : ℕ, n = tetra a + tetra b + tetra c + tetra d

/-- Pollock`s conjecture: only finitely many integers fail to be a sum
of four tetrahedral numbers. -/
theorem main :
    Set.Finite {n : ℕ | notSumFourTetrahedral n} := by
  sorry

end OMA.S_oeis_a000797
