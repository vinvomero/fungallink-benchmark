# Reproduce FungalLink from public files

For the shortest check, download [the reviewer tools](https://raw.githubusercontent.com/vinvomero/fungallink-benchmark/main/review/2026-12-15/FungalLink-review-tools.zip), extract them into an empty folder and follow the enclosed README with Python 3.11 or later. Save the [data ZIP](https://github.com/vinvomero/fungallink-benchmark/releases/download/v1.0.0/fungallink-data-v1.0.0.zip) and the [annotation ZIP](https://raw.githubusercontent.com/vinvomero/fungallink-benchmark/main/review/2026-12-15/fungallink-evidence-annotations-v1.0.0.zip) there, still zipped. The latter mirrors the website copy. No login is required.

```sh
python -I -B check_example.py
python -B check_scores.py
```

For NRPS_66, expect ranks 2–4 for signal 9213 and 93–104 for 4182. Both products fall in the first 100 with probability 8/12 under random ordering of equal scores. Signal 1653 ranks first and has no adjudicated label. The second command checks 261,492 scores with absolute tolerance 4 × 10⁻¹⁵. The evaluator uses exact ties.

## Read the papers

- **Data Descriptor, 14 December 2026** — [manuscript](Scientific-Data-Manuscript.pdf) and [supplement](Scientific-Data-Supplementary-Methods.pdf). Start here for the five-family task with nine targets.
- **Research draft, 24 October 2026** — [manuscript](Manuscript.pdf), [methods](Supplementary-Methods.pdf) and [evidence qualifications](Evidence-Qualifications.pdf). The six-target analysis and the phylogenetic comparison have distinct denominators. Keep both family extensions separate.
- Read `corrections.tsv` in the annotation ZIP before using older evidence records. The December R08 observation appears in the supplement. The original data and annotation archives remain unchanged.

## Run the full public checks

Use a new Linux directory and Python 3.13.5 for each stage. Use an empty virtual environment for stages that install packages. The tree check also needs Conda and at least 2 GB free for the extracted fits. The [workflow](../../.github/workflows/reproduce.yml) runs the same commands on separate Ubuntu 24.04 machines with no repository checkout. It uses the public commit that triggered the run. To repeat that exact run locally, replace `main` with its 40-character commit ID. For the latest instructions, use the commands below in Bash with curl and GNU coreutils.

```sh
set -euo pipefail
url=https://raw.githubusercontent.com/vinvomero/fungallink-benchmark/main/review/2026-12-15
curl -q -fsSL "$url/SHA256SUMS" -o SHA256SUMS
while read -r digest name; do
  curl -q -fsSL "$url/$name" -o "$name"
done < SHA256SUMS
sha256sum -c SHA256SUMS
bash reproduce.sh core
```

To run another stage, repeat the block in a fresh folder and replace `core` on the last line. The script downloads data 1.0.0, checks SHA-256 and verifies 554 files before running each stage. Output files stay in the working directory. A nonzero exit means the stage did not pass. Record the failed command and its error.

| Stage | What to check |
| --- | --- |
| `software` | Verify 31 software files, run the bundled test suite and exercise all four synthetic baselines, their comparison and the class adapter. Each baseline returns two valid outputs. The adapter fixture requires one valid output for `q-complete` and one `input_unavailable` for `q-missing`, as specified in `tests/test_npclassscore_adapter.py`. The nested software README reflects an earlier snapshot. Use the current coverage and licenses in the top-level README. |
| `core` | Worked example, 30-row index, score check, then 72 exact ranking and evaluation pairs per track across three tracks. A separate calculation checks 60 cells against the rankings and exact uniform expectation, plus 36 by aggregating the archived 66-observation query rows. The paired example requires five valid outputs for each method. |
| `measurements` | Install openpyxl 3.1.5 and check the publisher workbook against 326 headers, 980,595 detection values and the R08 cells. Historical sample assignments are supplied. |
| `spectral` | Retrieve the pinned upstream assets. Check 380 scored and 967 unavailable candidates from saved predicted classes. |
| `tree` | Restore the pinned Linux packages, audit the saved fits and compare all three exported TSVs with the release, ignoring only CR at line ends. Record the host glibc version. |
| `similarity` | Install the recorded scientific package versions and regenerate the similarity tables without the two shipped alignment caches. Compare parsed TSV cells, including their order. The plot and run metadata are excluded. |

A successful run checks computation on the released inputs. It cannot recreate private sample correspondence, establish biological identities, repeat raw signal processing, retrain classifiers, refit the tree models or supply independent specialist review. Treat the 18 rosters as overlapping sensitivity analyses. The exact workbook URL and checksums are in [the script](reproduce.sh). See the [stage guide](../../docs/release/reproduction-stages-v1.md) for historical limitations and the [paired example](../../docs/evaluation/paired-comparisons.md) to evaluate a new method.
