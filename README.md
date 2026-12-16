# Gasull's Problem 26 in Lean

This repository proves, in Lean 4 with Mathlib, **Problem 26** of A. Gasull,
*Some open problems in low dimensional dynamical systems* (arXiv:2012.02524), for every
number of variables:

> For every `n` and every complex polynomial `f` in `n` variables, if
> `∫_{[0,1]^n} f(x)^m dx = 0` for all `m ≥ 1`, then `f = 0`.

```lean
theorem Gasull26.problem26 :
    ∀ (n : ℕ) (f : MvPolynomial (Fin n) ℂ),
      (∀ m : ℕ, 1 ≤ m →
        ∫ x in Set.Icc (0 : Fin n → ℝ) 1, (MvPolynomial.eval (fun i => (x i : ℂ)) f) ^ m = 0) →
      f = 0
```

The integral is Mathlib's Bochner integral for Lebesgue measure on `Fin n → ℝ`, restricted to
the closed cube `Set.Icc 0 1 = [0,1]^n`. The case `n = 0` is included. The proof uses only the
axioms `propext`, `Classical.choice` and `Quot.sound` and contains no `sorry`.

## Paper

The written proof is in the preprint

> J. F. Rudge, *Polynomials with vanishing moments on the unit cube*, Hexagon preprint
> [hexagon:2612.02783](https://hexagonmath.org/2612.02783) (2026).

The formal proof follows it. Docstrings in `Problem26/` that cite "paper" use its numbering, and
`Gasull26.problem26` is its Corollary 1.3. The LaTeX source is in `paper/`.

## Trust base

* `Challenge.lean` holds the statement above. It imports only Mathlib, uses only Mathlib
  definitions, and its proof is `sorry`, as Palomar requires.
* `Solution.lean` restates the same theorem and proves it as `Problem26.problem26`.
  `comparator.json` asks `lake comparator` to check that the two statements are identical and
  that only the three standard axioms are used.
* Everything else is proof, which Lean's kernel and Palomar's independent kernels check.

## Structure

| path | content |
|---|---|
| `Challenge.lean`, `Solution.lean`, `comparator.json` | Comparator challenge and solution |
| `Problem26/` | the proof of Problem 26 (original to this project) |
| `Problem26/Statement.lean` | the statement as a Mathlib-only `def Problem26` |
| `Problem26/Final.lean` | `theorem Problem26.problem26 : Problem26` |
| `OAI/` | vendored, modified subset of the OpenAI mathematics library (Apache-2.0, see `VENDORED.md`) |

In outline, the proof:
1. reduces to polynomials with algebraic coefficients;
2. expresses the moment generating function via a Stokes / thimble argument on semi-algebraic
   sets, which shows that a nonzero counterexample would put `(2πi)⁻¹` into the ring of
   Kontsevich–Zagier periods `KZ.periodRing`;
3. concludes with the transcendence theorem `(2πi)⁻¹ ∉ KZ.periodRing`, which is proved in the
   vendored OAI library (`OAI.NumberTheory.Transcendence`).

## Provenance of `OAI/`

`OAI/` is copied from <https://github.com/openai/math> (directory `lean/OAI/`, commit
`0a7d702ba75db81ba09de7600adeefcd637588c1`), Apache License 2.0. Only the modules needed for
`Problem26.problem26` are included (2788 of them). Declarations that are not needed and that
depend on omitted modules are deleted. The code is adapted to Lean `v4.35.0-rc2` /
Mathlib `065356127b1dc0016f66b7283ce0ce2c4055aa55`, and some files are re-proved for
elaboration time and memory. Module and declaration names are unchanged. `VENDORED.md` and
`NOTICE` record these modifications.

## Building

```sh
lake exe cache get
lake build            # about 8 CPU-hours of elaboration; peak memory per file below 10 GiB
```

The toolchain is `leanprover/lean4:v4.35.0-rc2` (see `lean-toolchain`). Mathlib is the only
dependency. To run Palomar's check locally, use the PalomarTemplate script
`scripts/verify-comparator.sh`, which needs `bwrap`.
