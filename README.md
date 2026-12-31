# RiemannTetradic

**A formal and expository study of symmetry orbits in the critical strip.**

This repository examines a limited logical question: what follows from the
conjugation and functional-equation symmetries of the non-trivial zeros of the
Riemann zeta function? These symmetries organize zeros into orbits, but orbit
invariance alone does not imply that a zero lies on the critical line. The
project presents this limitation as an elementary proposition and a partial
Lean 4 model.

## Scope

The paper distinguishes two claims:

1. The standard symmetries imply that a non-trivial zero off the critical line
   belongs to a four-element orbit, provided its imaginary part is nonzero.
2. Symmetry by itself does not force an orbit into the critical line.

The second claim is a statement about the limits of a symmetry argument. It
does **not** assert the existence of an off-line zero, and it neither proves
nor disproves the Riemann Hypothesis. The current Lean files model rational
coordinates and the associated transformations; they do not formalize the
zeta function, complex analysis, or a Riemann-Hypothesis criterion.

## Project layout

- `RiemannTetradic/`: Lean definitions for candidate points and symmetry
  transformations.
- `RiemannTetradic.lean`: aggregate Lean module.
- `paper/`: abstract, manuscript, and bibliography.
- `docs/STATUS.md`: implementation and claim status.
- `docs/OPEN_PROBLEMS.md`: bounded next formalization questions.
- `archive/`: prior Core 198 materials, the earlier web pages, and the
  verification bundle, retained for provenance.

## Build

The Lean project uses the toolchain in `lean-toolchain` and has no external
Lean package dependencies. With Lean 4 and Lake installed, run:

```sh
lake build
```

## Literature

The manuscript situates the symmetry discussion within standard accounts of
the zeta function and its functional equation, and distinguishes it from
positivity criteria that are genuinely equivalent to the Riemann Hypothesis.
Bibliographic records are in [`paper/references.bib`](paper/references.bib).

## Citation

Citation metadata is provided in [`CITATION.cff`](CITATION.cff).
