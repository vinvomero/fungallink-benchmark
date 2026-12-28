# Verify FungalLink

Start with the [27 December worked example](2026-12-27/). It uses the same verification tools as [FungalLink.bio](https://fungallink.bio/#test-method) and the [current papers](../manuscript/).

<details>
<summary>Archived verification results from 15 December 2026</summary>

The [15 December snapshot](2026-12-15/) preserves the earlier papers, scripts and checksums used for the six jobs below. Use it to repeat those runs. These checks predate the v1.0.3 manuscripts.

## What reproduced on 15 December 2026

All six checks passed on clean GitHub-hosted Ubuntu 24.04 virtual machines. You can [repeat them from public downloads](2026-12-15/) without a GitHub account. No runner checked out a repository or used a private project file. Each job verified the data ZIP and all 554 payload files before running its check. The public workflow had no repository permissions. The checks used the same public inputs and commands available to a reviewer.

The [five scientific checks](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320) ran from [e443092](https://github.com/vinvomero/fungallink-benchmark/tree/e44309243f5145941b71406324d89e4b7e6822a4/review/2026-12-15). The [standalone software check](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49536388699) ran from [4a0100d](https://github.com/vinvomero/fungallink-benchmark/tree/4a0100de39fedf0d7d8b58a1d98f105767a71b79/review/2026-12-15). Use the full commit ID in each link to pin the instructions. Each row links to the corresponding job log, which GitHub retains for a limited period.

| Public check | Result |
| --- | --- |
| [Rankings and tables](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320/job/152507049977) | All 216 ranking files and their evaluations matched as parsed objects. These cover four methods, 18 overlapping rosters and three tracks. The separate score check compared 261,492 scores. The maximum absolute difference was 3.55 × 10⁻¹⁵, within the stated tolerance of 4 × 10⁻¹⁵. |
| [Source workbook](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320/job/152507049825) | All 326 headers and 980,595 detection values matched using the released observation assignments. The R08 source cells agreed. |
| [Spectral diagnostics](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320/job/152507049867) | Both saved-class checks passed. Of 1,347 candidates, 380 received scores and 967 remained unavailable. |
| [Phylogenetic tables](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320/job/152507049293) | The audit checked 7,290 pair patterns, including 24 recoveries. Exported tables matched six method rows, 30 query rows and 54 product rows after line-ending normalization. Python 3.12.15 ran with glibc 2.39. This leaves the historical Windows discrepancy open. |
| [Similarity](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49534467320/job/152507049863) | The job set aside both packaged alignment caches and the previous results. All 25 regenerated TSVs matched cell for cell in order, including 72,771 spectral pairs. The comparison excluded plots and execution metadata. |
| [Software](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49536388699/job/152513690401) | All 31 software files matched, 76 tests passed and the synthetic examples gave the expected output statuses. |

The separate [table calculation](2026-12-15/tables.py) reproduced **96 displayed values** at six decimal places. It calculated 60 from rankings or exact uniform expectations and 36 by aggregating saved query rows. For example, raw Metcalf hit at least one target in the top ten with mean credit 0.853968 for both target sets. Credit for recovering all targets fell from 0.653968 to 0.453968 when the answer set grew from six to nine. Equal scores are handled as ties.

## One failed check and its resolution

The [first standalone software job](https://github.com/vinvomero/fungallink-benchmark/actions/runs/49536112223) passed the 76 tests but failed a new assertion that expected all synthetic adapter inputs to be available. The released fixture deliberately omits an input. The corrected check requires one valid output for `q-complete` and one unavailable input for `q-missing`. The rerun used a fresh machine. No data, method, fixture or acceptance tolerance changed.

## Scope

This is an AI-assisted computational reproduction on separate infrastructure. The assistant preparing the instructions also launched the jobs. An independent research team has yet to review the work. Historical “same-host” language printed by the archived programs describes their original use.

The jobs did not independently adjudicate biological links, recover private correspondence, repeat acquisition or raw signal processing, rerun classifier inference or fit native phylogenetic models. Agreement cannot establish performance on unseen pathways. The seven complete query views share one conservative analysis group.

</details>
