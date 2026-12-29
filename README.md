# royalgoldenratio 🪙

**Royal golden ratio 🪙 — Royal harmony 🪞 golden reality.**

This repository documents the Core 198 symmetry study and includes a Lean 4
formalization and an interactive gap explorer.

## Core Standards
- **Base Ratio (`R1`):** `1.989849`
- **Extended Ratio (`R2`):** `1.98994096`
- **Delta (`R2 − R1`):** `+0.00009196`

## Tracked Bodies & Series
- **Venus (الزهرة):** `1.363297` (Baseline `1.5`, Deviation `−0.136703`)
- **Earth (الأرض):** `2.069570` (Baseline `2`, Deviation `+0.069570`)
- **Jupiter (المشتري):** `5.665226` (Baseline `5.5`, Deviation `+0.165226`)
- **Tracked Series:** `32`, `48`, `131`

## Documentation

- [`Core 198 Symmetry revised manuscript.md`](Core%20198%20Symmetry%20revised%20manuscript.md):
  algebraic derivations and the general reversal-divisibility result.
- [`proofs/proposition_I_symmetry_closure.tex`](proofs/proposition_I_symmetry_closure.tex):
  mathematical proposition about symmetry closure.
- [`Mission`](Mission): bilingual project vision and mission.

## Lean 4 Verification

The repository contains a directly buildable Lean 4 project:

```text
lakefile.lean
lean-toolchain
Core198/GapTheorem.lean
Core198/ZetaCounterZero.lean
```

Build it locally with [`elan`](https://github.com/leanprover/elan):

```bash
lake build
```

GitHub Actions runs `lake build` on pushes and pull requests.

## Interactive Explorer

Open [`web/core198_gap_explorer.html`](web/core198_gap_explorer.html) in a
browser, or serve the repository locally:

```bash
python3 -m http.server 8000
```

Then visit `http://localhost:8000/web/core198_gap_explorer.html`.

## License

This repository is licensed under the [MIT License](LICENSE).
