module

public import Mathlib

public section

/-!
# Gasull's Problem 26

For every `n` and every complex polynomial `f` in `n` variables: if the moments
`∫_{[0,1]^n} f(x)^m dx` vanish for all `m ≥ 1`, then `f = 0`.

The integral is Mathlib's Bochner integral w.r.t. Lebesgue measure (`volume` on `Fin n → ℝ`)
restricted to the closed cube `Set.Icc 0 1 = [0,1]^n`. The case `n = 0` is included.
This is the statement `Problem26` of `Problem26/Statement.lean`, unfolded.
-/

open MeasureTheory

/-- **Gasull's Problem 26, all `n`.** -/
theorem Gasull26.problem26 :
    ∀ (n : ℕ) (f : MvPolynomial (Fin n) ℂ),
      (∀ m : ℕ, 1 ≤ m →
        ∫ x in Set.Icc (0 : Fin n → ℝ) 1, (MvPolynomial.eval (fun i => (x i : ℂ)) f) ^ m = 0) →
      f = 0 := by
  sorry
