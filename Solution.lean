module

public import Problem26.Final

public section

/-!
# Proved solution

Comparator checks that `Gasull26.problem26` has exactly the statement of its counterpart in
`Challenge.lean` and uses only the permitted axioms.
-/

open MeasureTheory

theorem Gasull26.problem26 :
    ∀ (n : ℕ) (f : MvPolynomial (Fin n) ℂ),
      (∀ m : ℕ, 1 ≤ m →
        ∫ x in Set.Icc (0 : Fin n → ℝ) 1, (MvPolynomial.eval (fun i => (x i : ℂ)) f) ^ m = 0) →
      f = 0 :=
  Problem26.problem26
