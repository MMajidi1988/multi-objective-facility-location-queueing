# Multi-objective location–allocation with queues (genetic algorithm)

This work was carried out around **2016** (MATLAB R2016a, M.Sc. thesis). Years later, I chose to publish the **code** and a **PDF copy of the thesis** on GitHub in a deliberate way: lean repository layout, clear entry points for MATLAB, a permissive license for the software, and manuscripts kept as PDF rather than cluttering the tree with interim Office files.

**Thesis (full text, PDF):** [thesis.pdf](thesis.pdf) — open from this page on GitHub, or use the same path after you clone the repository.

MATLAB implementation from an M.Sc. thesis (Industrial Engineering — systems management & productivity): a **multi-objective location–allocation** model on a network with **queueing** (congestion and balking), **environmental** (pollution-related) costs, **goal programming** to scalarize objectives, **complete enumeration** for small instances, and a **genetic algorithm** for larger ones.

**Original environment:** MATLAB R2016a (per thesis). Entry scripts and `matlab/qla/` are written for **R2016a+** (no `isfolder`; compatible `regexp` usage).

## Repository layout

| Path | Role |
|------|------|
| `legacy/Meta CAB/` | GA scenarios with a fixed **distance matrix** (thesis-style). |
| `legacy/AP Meta/` | GA scenarios with **coordinates** (`Cposition` in `main2.m`); distances are built with `qla_distancesFromXY`. |
| `legacy/ES CAB/` | Small instances: exhaustive-style search (`ESearch.m` + helpers; still calls local `main2.m`). |
| `matlab/qla/` | **Refactored core:** scenario parsing from each folder’s `main2.m`, `qla_evaluatePopulation` (replaces duplicated `main1`/`main2` logic), `qla_initPopulation`, path bootstrap. |
| `matlab/` | `runScenario`, `listScenarios` — add `matlab/` and `matlab/qla` to the path and run from repo context. |
| [`thesis.pdf`](thesis.pdf) | Full thesis PDF (cite if you reuse the work). |

### What changed in the refactor

- **Single fitness implementation:** `qla_evaluatePopulation` reproduces the outputs of legacy `main2.m` (including goal programming) while reading numeric data from `main2.m` in the same folder (`NC`, `s`, `landa`, `mo`, `Distance` or `Cposition`, `Hubdemand`, `maxc*`, weights, and \(D_1,D_2,D_3\) normalization bounds).
- **Single initializer:** `CreateInitialPopulation.m` in each GA scenario is now a thin wrapper around `qla_initPopulation`.
- **GA scripts** (`GA.m`) still contain the original crossover/mutation/search structure (thesis-specific and \(s\)-dependent), but call the unified fitness layer instead of local `main1`/`main2`.
- **Bootstrap:** if you `cd` into `legacy/.../n=* Hub=*` and run `GA`, `qla_bootstrapPathIfNeeded` walks upward to find `matlab/qla/` and adds it to the path. Alternatively, always use `runScenario` from `matlab/`.

## Quick start (MATLAB)

1. Open MATLAB and set the **current folder** to the `matlab` directory (or `addpath` to `matlab` and `matlab/qla`).
2. List runnable scenario folders:

   ```matlab
   listScenarios
   ```

3. Run one scenario:

   ```matlab
   runScenario(fullfile('legacy', 'Meta CAB', 'n=10 Hub=2'))
   ```

   Exhaustive search example:

   ```matlab
   runScenario(fullfile('legacy', 'ES CAB', 'n=10 Hub=2'))
   ```

4. **API (programmatic):** after `addpath` to `matlab` and `matlab/qla`:

   ```matlab
   scen = qla_loadScenarioFromFolder(fullfile(pwd, 'legacy', 'Meta CAB', 'n=10 Hub=2'));
   [pop, Hub] = qla_initPopulation(scen, 10);
   [ff, f1, f2, f3, D1, D2, D3] = qla_evaluatePopulation(pop, Hub, scen);
   ```

## Method summary

- **Objectives (after goal programming):** worst-case queue proxy, pollution cost on customer–facility flows, and lost demand (balking).
- **Queueing:** finite-capacity structure as in the thesis (see PDF).
- **Validation:** small sizes vs enumeration (`legacy/ES CAB`); larger sizes via GA (`legacy/Meta CAB`, `legacy/AP Meta`).

## Thesis and attribution

If you use this code or idea publicly, cite the thesis (author: **Seyed Mohammad Majidi**, advisor: Dr. Atefeh Amin Doust, Islamic Azad University Najafabad, Spring 1396 / ~2018). The PDF in the repository is here: [thesis.pdf](thesis.pdf).

## University rights

The thesis front matter states that certain rights may belong to the university. If you mirror or redistribute the **PDF**, respect those terms and your own institution’s rules. The **MIT License** in [`LICENSE`](LICENSE) applies to the **MATLAB code** in this repository, not to re-licensing the thesis text itself.

## License

Code in this repository is licensed under the MIT License — see [LICENSE](LICENSE).
