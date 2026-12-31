# Project status

## Mathematical scope

The project is an expository and partial formalization of a group-action
observation. It does not claim a new result about the location of zeta zeros.
The orbit statement is conditional: if a non-trivial zero is off the critical
line and has nonzero imaginary part, the standard symmetries produce its
four-point orbit.

## Lean status

- `RiemannTetradic.Basic` defines rational-coordinate points and three
  transformations.
- `RiemannTetradic.Tetrad` packages the four images as a list.
- `RiemannTetradic.WeilPositivity` is intentionally an unformalized boundary
  module; it contains no positivity theorem.
- No Lean theorem currently connects these definitions to the complex
  Riemann zeta function or proves the manuscript's analytic claims.

The former Core 198 materials and web artifacts are retained under `archive/`
and are not part of the current Lean library.
