# Compare your rankings with FungalLink

Use the same five gene families, 9,339 candidate signals per family and nine supported products for both methods. The example compares two saved rankings. Once you can reproduce it, replace the first file with yours.

## Check the example

Extract [fungallink-data-v1.0.0.zip](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.0) into an empty directory. Run these commands there with Python 3.11 or later. The inner ZIP still has its original filename.

```sh
python scripts/verify_public_release.py .
python -m zipfile -e data/processed/core-numerical-candidate-v1-2026-10-11/fungallink-core-numerical-private-v1.zip core
cd core/expanded
python ../../scripts/compare_rankings.py --benchmark benchmark.json --run-a expected/draft_all_source_observations--prevalence_difference--rankings.json --run-b expected/draft_all_source_observations--global_prevalence--rankings.json --output comparison.json
```

The verifier should report 554 files and no failures. In `comparison.json`, check `evaluations.a.summary.status_counts` and the corresponding entry for `b` first. Both should show five valid outputs. **A file can be written even when a ranking is invalid.** Check the reason for each missing result before interpreting a zero.

| Top ten, averaged across the five queries | A · prevalence difference | B · global prevalence |
|---|---:|---:|
| Found at least one supported product (`metrics.hit@10`) | 48.73% | 0% |
| Found every supported product (`metrics.all_products@10`) | 24.29% | 0% |

Read the **top-level** `metrics` object. For example, `metrics["hit@10"].a`, `.b` and `.difference` are the two scores and A minus B. For all products use `metrics["all_products@10"]` with the same three fields. These totals keep all five queries, even when one method skips a query. Scores under `conditional` describe only the queries that method scored.

Values are fractions. Ties get the average credit across all orders within the tie. One study group supports this comparison, so there is no across-group confidence interval.

## Use your own scores

1. Give your method only `inputs.json` from `core/expanded` for this example. Keep the answers in `benchmark.json` and the saved outputs in `expected/` separate. The primary roster uses all 105 observations.
2. Write `my-run.json` in this folder using the [run format](ranking-evaluator.md). Supply one score per candidate for each completed query. Preserve ties and record the method version, score direction and any prior exposure to the answers. Declare abstentions or failures explicitly.
3. Run the comparison below. The same baseline and nine answers stay fixed. Choose a fresh output name if you want to keep an earlier report.

```sh
python ../../scripts/compare_rankings.py --benchmark benchmark.json --run-a my-run.json --run-b expected/draft_all_source_observations--global_prevalence--rankings.json --output my-comparison.json
```

Report both coverage and the change in retrieval. Unknown links remain unlabeled. Keep the two single-family extensions separate.

**Record the answer file with the score.** The older six-product file shares the same track and candidate IDs. For the exact same A rankings it gives 44.29% for every product in the top ten. That difference comes entirely from changing the answers.

## How the comparison works

The primary comparison includes every benchmark query. Abstention, unavailable inputs, execution failures and invalid outputs receive zero end-to-end retrieval credit, with their status counts retained separately inside `evaluations`. Zero credit describes workflow delivery; it doesn't turn unknown candidates into biological negatives.

Query metrics are averaged within each group/cohort. Those cohort means are averaged within each pathway group, and pathway groups receive equal weight. Repeated groups across cohorts remain a single resampling unit. The comparison uses the evaluator's group means directly; it doesn't flatten query rows or average the methods' separate conditional populations.

Each bootstrap replicate samples as many pathway groups as the benchmark contains, with replacement. The same sampled groups contribute to both methods and every metric. The report includes each group's scores and differences, query and cohort membership, group counts, tied-group counts, interval widths, and leave-one-group-out estimates. Positive differences favor A for these retrieval metrics.

Software defaults are 10,000 draws, seed 20260930, and percentile 95% intervals. Percentiles interpolate linearly at `(draws - 1) * probability` in sorted replicates. The report records the Python version and `random.Random` generator. These defaults implement the proposed analysis settings; they don't establish a scientific freeze. For each metric, the report compares percentile endpoints from the first 5,000 draws with the second 5,000 and gives their maximum absolute difference. This Monte Carlo diagnostic has no pass threshold and doesn't establish sampling validity.

With one pathway group, the across-group interval and the leave-one-group-out estimate are `not_estimable`, with null values. No bootstrap draws run in that case. All intervals are labeled descriptive and conditional on the observed cohorts, candidate pools and curated labels. Few groups can yield discrete or unstable intervals. Group independence still needs a biological judgment; neither a narrow interval nor a fixed group-count threshold establishes broad superiority.

## Declared common inputs

An optional `--predeclared-subset subset.json` adds a separate comparison while retaining the full primary result. The file contains an input-eligibility declaration made before inspecting method outputs:

```json
{
  "name": "shared spectrum-ready inputs",
  "provenance": "input-manifest-v1, declared before method runs",
  "query_ids": ["query-1", "query-2"]
}
```

The API accepts the same object as `predeclared_subset`. IDs must be unique and present in the benchmark. The supplied provenance is recorded; the software cannot establish when it was written. Subset calculations reevaluate the raw runs on that query membership and retain failures. The report lists excluded query IDs and groups, and recalculates the query/cohort/group hierarchy within the declared subset. An empty list reports `not_estimable`, zero membership counts and null estimates; the full primary comparison remains available.

`paired_valid_diagnostic` separately compares the intersection of queries with valid outputs from both methods, after reevaluating that shared membership. It lists omitted queries and groups and reports an empty intersection as `not_estimable`. This outcome-dependent diagnostic has no bootstrap interval and cannot replace the full or declared common-input comparison. The included evaluator reports also retain individual conditional summaries for inspection, but those different denominators must not be subtracted as a paired comparison.

This unit doesn't calculate cohort-specific comparisons, alternate grouping sensitivities, multiplicity adjustments, or significance claims.

Tests use synthetic rankings only. They check unequal query/cohort counts, zero credit for failures, paired covariance, shared draws across metrics, one-group behavior, declared and diagnostic subset membership, empty intersections, reproducibility, and CLI output handling. They provide no empirical evidence about fungal methods or group independence.
