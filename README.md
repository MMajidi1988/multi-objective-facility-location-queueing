# Multi-objective location–allocation with queues (genetic algorithm)

This work was carried out around **2016** (MATLAB R2016a, M.Sc. thesis). Years later, I chose to publish the **code** and a **PDF copy of the thesis** on GitHub in a deliberate way: lean repository layout, clear entry points for MATLAB, a permissive license for the software, and manuscripts kept as PDF rather than cluttering the tree with interim Office files.

**Thesis (full text, PDF):** [thesis.pdf](thesis.pdf) — open from this page on GitHub, or use the same path after you clone the repository.

MATLAB implementation from an M.Sc. thesis (Industrial Engineering — systems management & productivity): a **multi-objective location–allocation** model on a network with **queueing** (congestion and balking), **environmental** (pollution-related) costs, **goal programming** to scalarize objectives, **complete enumeration** for small instances, and a **genetic algorithm** for larger ones.

**Original environment:** MATLAB R2016a (per thesis). The helpers in `matlab/` use only APIs available in R2016a and later.

## Repository layout

| Path | Role |
|------|------|
| `Meta CAB/` | Genetic algorithm experiments; each subfolder `n=<nodes> Hub=<hubs>` is a self-contained scenario (`GA.m` + helpers). |
| `AP Meta/` | Alternate GA scenarios using coordinate-based distances (`Cposition` in `GA.m`). |
| `ES CAB/` | Small instances: exhaustive-style search (`ESearch.m` + helpers). |
| `matlab/` | Entry helpers: `runScenario`, `listScenarios` (no change to numerical behavior of legacy scripts). |
| [`thesis.pdf`](thesis.pdf) | Full thesis as PDF (same document as the original defense; cite if you reuse the work). |

Each scenario folder is **self-contained**: `NC`, `s`, `Distance` (or coordinates), and GA parameters are duplicated inside its `.m` files by design. This matches the original thesis structure.

## Quick start (MATLAB)

1. Open MATLAB and set the **current folder** to the `matlab` directory inside this repository (or add `matlab` to the path).
2. List runnable scenario folders:

   ```matlab
   listScenarios
   ```

3. Run one scenario (changes the working directory to that folder, then runs `GA.m` or `ESearch.m`):

   ```matlab
   runScenario(fullfile('Meta CAB', 'n=10 Hub=2'))
   ```

   For an exhaustive search example:

   ```matlab
   runScenario(fullfile('ES CAB', 'n=10 Hub=2'))
   ```

4. To run manually without helpers: **change the current folder** to the desired `n=... Hub=...` directory and execute `GA` or `ESearch` in the Command Window so that script scope and paths stay consistent.

## Method summary

- **Objectives (after goal programming):** minimize worst-case queue proxy, pollution cost on customer–facility flows, and lost customers (balking).
- **Queueing:** finite-capacity / balking-style structure as developed in the thesis (see document for full notation).
- **Validation:** small sizes vs enumeration (`ES CAB`); larger sizes via GA (`Meta CAB`, `AP Meta`).

## Thesis and attribution

If you use this code or idea publicly, cite the thesis (author: **Seyed Mohammad Majidi**, advisor: Dr. Atefeh Amin Doust, Islamic Azad University Najafabad, Spring 1396 / ~2018). The PDF in the repository is here: [thesis.pdf](thesis.pdf).

## University rights

The thesis front matter states that certain rights may belong to the university. If you mirror or redistribute the **PDF**, respect those terms and your own institution’s rules. The **MIT License** in [`LICENSE`](LICENSE) applies to the **MATLAB code** in this repository, not to a re-licensing of the thesis text itself.

## License

Code in this repository is licensed under the MIT License — see [LICENSE](LICENSE).
