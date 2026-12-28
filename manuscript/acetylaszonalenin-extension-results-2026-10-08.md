# Acetylaszonalenin retrospective family-view extension

This copy of the October report, prepared on 13 October 2026, preserves the original analysis and counts. For the full comparison, read the [27 December papers v1.0.3](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.3). Both papers are public drafts. Neither has been peer reviewed.

The [benchmark data v1.0.0](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.0) cover 30 relationships across 16 biological query identities. Eleven have complete inputs for the declared co-occurrence workflows, two have partial diagnostics and 17 lack the required inputs.

On 17 October, Vin Vomero reviewed the AI-assisted assessments of all 30 links. For the qualifications he adopted, see `relationship-readiness.tsv` and `corrections.tsv` in the [evidence annotations v1.0.0](../review/2026-12-27/fungallink-evidence-annotations-v1.0.0.zip). These tables update the earlier evidence and review text. The rankings are unchanged. Independent specialist review remains open.

Use the [reproduction guide](../docs/release/reproduction-stages-v1.md) with the data ZIP. The commands below describe how the original analysis was built and checked. References to private preparation files and workbooks reflect that history. You can replay the saved numerical results without them.

## Historical report

Completed 8 October 2026. This evaluates the already-admitted corrected acetylaszonalenin relationship through source family DMAT_34. Across the original nine-target comparison and two separate extensions, 11 of 15 admitted relationships have evaluated coverage through seven query views. The biological ledger remains 15 relationships across 11 query identities. Alternative views do not add biological positives.

The frozen primary input has 105 observations, three documentary family members and 102 roster nonmembers. All four version-0.1.0 workflows ranked the same 9,339 candidates on all 18 overlapping rosters. Target feature 2127 represents relationship caesar2023:corrected:5. The source family was selected and frozen before these scores; earlier analyses were already known.

## Primary roster results

| Workflow | Target rank interval | Expected reciprocal rank | Hit@10 | Hit@100 |
|---|---:|---:|---:|---:|
| global_prevalence | 1389–2431 | 0.000537 | 0.000000 | 0.000000 |
| prevalence_difference | 2–2 | 0.500000 | 1.000000 | 1.000000 |
| metcalf_raw | 92–92 | 0.010870 | 0.000000 | 1.000000 |
| metcalf_standardized | 2–2 | 0.500000 | 1.000000 | 1.000000 |

Uniform-random exact expectations are reciprocal rank 0.001041, hit@10 0.001071 and hit@100 0.010708. No Monte Carlo rerun was needed. Singleton any-hit and product-recovery metrics coincide.

## Roster sensitivity

- global_prevalence: hit@10 0.000000–0.000000; hit@100 0.000000–0.000000.
- metcalf_raw: hit@10 0.000000–0.000000; hit@100 1.000000–1.000000.
- metcalf_standardized: hit@10 1.000000–1.000000; hit@100 1.000000–1.000000.
- prevalence_difference: hit@10 1.000000–1.000000; hit@100 1.000000–1.000000.

All 72 runs completed in 214.89 seconds. Separate contingency arithmetic checked 672,408 scores and independent singleton tie calculations checked 720 metric cells; all agreed within 1e-12. Manifest and completion-output hashes matched. This checks numerical consistency on the same host, not independent biological validation.

These overlapping rosters are not independent replicates. Source-selected families, one conservative analysis group, prior exposure, the assembly contamination flag and unknown locus-specific contamination status remain limitations. Roster nonmembership is not demonstrated genome-wide absence. Exact core-protein correspondence does not prove complete historical-region identity or production by every family member.

The dated correction explicitly supersedes the old family-exclusion interpretation, whose coordinates came from successor annotation numbering. Original evidence and frozen analyses are preserved. The original five-query phylogeny comparison is unchanged.

The main review Markdown/Word/PDF now include this extension; see `acetylaszonalenin-integration-verification-2026-10-08.json`. Private ZIP v2 remains the preserved ten-relationship version. Four admitted relationships remain unevaluated: ilicicolin H and the three FAC-MS relationships.

Reproduce only in a separate restored copy: `python -B data/processed/acetylaszonalenin-gcf-extension-v1/run_extension.py`; the runner refuses an existing results directory. Verify cached results with `python -B scripts/verify_acetylaszonalenin_extension.py`.

Evidence: [source correction](../protocol/decisions/2026-10-08-acetylaszonalenin-family-source-correction.md), [frozen manifest](../data/processed/acetylaszonalenin-gcf-extension-v1/manifest.json), [completion](../data/processed/acetylaszonalenin-gcf-extension-v1-results/execution-complete.json), [numerical verification](../data/processed/acetylaszonalenin-gcf-extension-v1-results/independent-numerical-verification.json), [results table](../data/processed/acetylaszonalenin-gcf-extension-v1-results/results.tsv).
