# FungalLink release map

For the latest comparison and instructions for testing a new method, read the [papers and supplements v1.0.3](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.3). Both papers are public drafts dated 27 December 2026. Neither has been peer reviewed. The [benchmark data v1.0.0](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.0) preserve the inputs, code and rankings used for numerical replay. The [October preprint v1.0.2](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.2) remains available for historical comparisons.

For the author’s review of the 30 links, use the [evidence annotations v1.0.0](../../review/2026-12-27/fungallink-evidence-annotations-v1.0.0.zip). The [mapping guide](mapping-traceability-v1.md) explains how to follow a link from the source evidence to a measured signal. The [archive link guide](archive-links.md) helps locate files referenced by older documents.

The benchmark has 30 admitted relationships across 16 ledger query identities. Eleven relationships have complete evaluated coverage, two have partial diagnostics, and 17 lack usable expression-screen inputs. Complete results cover seven query views in one conservative source-selected analysis group. These counts describe different units.

## Read and extract

Download and extract the data ZIP into a fresh directory. Run `python scripts/verify_public_release.py .`, then `python scripts/reproduce_public_core.py . --all-rosters` from its root. `PUBLIC-MANIFEST.json` records the size and SHA-256 of all 554 payloads. The ZIP SHA-256 is `fe96aa6e60a8cbf0467f7eafc5b6d8bf8f6a128312877438cf5769e2fed0b6e2`. Verification checks bytes and membership, not biological correctness.

Read the [research paper with supplements](../../manuscript/2026-12-27/FungalLink-Research-Paper-with-Supplements.pdf) for the results. The [Data Descriptor with supplement](../../manuscript/2026-12-27/FungalLink-Data-Descriptor-with-Supplement.pdf) walks through an example on page 10. Follow the [reproduction guide](reproduction-stages-v1.md) to check the saved results.

Nested packages must be extracted into separate fresh directories. They retain their original bytes and historical status. Never extract one package over another or over this outer directory.

| Component | Archive within this release | Payloads and use |
|---|---|---|
| Core version 1 | `data/processed/core-numerical-candidate-v1-2026-10-11/fungallink-core-numerical-private-v1.zip` | 458 payloads; frozen numerical input to deterministic rankings/evaluations, 216 method/roster combinations across three tracks |
| Spectral version 1 | `data/processed/spectral-release-candidate-v1-2026-10-11/fungallink-spectral-private-candidate-v1.zip` | 93 payloads; saved-class arithmetic for 1,347 rows, requiring the separately pinned class table |
| Phylogeny version 1 | `data/processed/phylogeny-audit-candidate-v1-2026-10-11/fungallink-phylogeny-audit-private-v1.tar.gz` | 116,782 payloads; reconstruction of 7,290 saved pattern pairs and evaluations using the recorded Linux environment |
| Software review candidate | `data/processed/release-review-candidate-2026-10-07/fungallink-software-review-candidate.zip` | Synthetic fixtures and adapter demonstration; not an additional biological task |

Nested manifests/checksums and adjacent original build receipts provide the component identities. [Reproduction stages](reproduction-stages-v1.tsv) give the actual commands, boundaries, comparison rules and retained runtimes. Predictor inference, raw measurement processing and native tree/model fitting are separate stages; bundling their outputs does not reproduce those stages. Exact phylogeny reconstruction uses the [recorded environment](environment/phylogeny-linux-explicit.txt). The original Windows last-decimal failure remains part of the evidence.

## Files and joins

The outer archive preserves project-relative paths. Its `manuscript/` folder contains the historical paper, figures, tables, supporting results, claims, references and disclosure. `docs/evidence/` and `protocol/` contain original curation and decision records. Selected numerical checks and retrieval receipts remain at their original `data/interim/` or `data/raw/` paths; those path names do not change their content into raw publisher payloads. Source articles, copied supplements, source workbooks, private correspondence and predictor weights are excluded. The project-state checker, its targeted tests, amendment records and execution receipts are retained as audit evidence for the exact provenance-only ledger change. They require global operational planning records for a full repository check and are not a standalone advertised workflow in this package. The numerical stages in the reproduction guide define the runnable scope.

The [original readiness table](../../data/curated/relationship-readiness-v1.tsv), [ledger](../../data/curated/label-evidence.tsv) and [review worksheet](../../manuscript/scientific-review-v1.tsv) preserve the 11 October records. The pending fields predate Vin Vomero’s 17 October review. For his decisions, join `relationship-readiness.tsv`, `label-evidence.tsv` and `corrections.tsv` from the annotation ZIP on `relationship_id`. Independent specialist review remains open.

`query_id` is the biological ledger identity; `evaluation_query_view` can identify a separately declared family representation. Do not combine those into a larger independent-query count. The [readiness dictionary](relationship-readiness-v1.md) documents all fields. [Task exposure](../../data/manifests/task-exposure-v1.tsv) records task/method versions, candidate populations and prior exposure; overlapping rosters are sensitivity populations, with no independent held-out test.

[Release evidence](../../data/manifests/release-evidence-v1.tsv) is the dependency crosswalk. Each row represents a relationship source, manuscript claim, current-document link, or historical audit occurrence. Repeated locators are intentional: they retain the citing context. The original audit had 77 absent outer-path occurrences covering 61 unique paths, not 77 absent datasets.

| Field | Meaning |
|---|---|
| `relationship_id`, `claim_id`, `context` | Relationship or claim key when applicable, plus the document or audit occurrence that uses the evidence |
| `workspace_path` | Original locator, retained even for excluded or historically misresolved links |
| `release_relative_path` | Included outer path; historical snapshot links can map to a separately identified original project record |
| `archive_path`, `archive_member` | Exact nested archive and member when an exact-byte equivalent is present; use the archive's own extraction directory |
| `source_url`, `sha256`, `version` | Retained source locator and byte identity/version; blank hash means no file at that locator, not a successful verification |
| `disposition`, `reason`, `note` | `include`, `retrieve`, `omit` or `unresolved`, with the scope and reason |

A missing relationship or claim key means the row documents another dependency context. Unknown scientific metadata stays `unknown`, `not_applicable` or the explicit pending code used by its source table. An `omit` row can document a directory locator or excluded historical supporting file; it is not a negative biological label. `retrieve` provides an existing source route without claiming a new retrieval succeeded. Any `unresolved` required input remains a gap. Immutable historical documents may retain excluded-file links; consult the crosswalk rather than interpreting those as bundled payloads. Historical snapshot links mapped to current original records are identified explicitly and are not fabricated snapshot copies.

## Attribution and limits

The [numerical source notice](numerical-source-notice-2026-10-11.md), [assembly attribution](../../data/manifests/release-assembly-attribution-2026-10-11.tsv), spectral source dispositions and [licence scope](licenses/SCOPE.md) govern the selected components. Original code uses Apache-2.0; original curation, generated results and documentation use CC BY 4.0. Those licences do not replace third-party terms. Factual derived numerical inputs retain source attribution and the disclosed historical author-workbook mapping basis. The raw author workbook and correspondence are excluded.

The [pinned class-table route](npclassscore-dependency-route-2026-10-11.md) is required for spectral arithmetic. Retained evidence packets give source papers, experimental anchors, accessions, uncertainty and superseding decisions where copied source publications are omitted. The package does not claim that every source can be acquired anonymously or that all raw-to-fit steps are portable.

The 12–13 October audit verified anonymous access to the data ZIP, all 554 payloads and all 216 core replays. Neither paper has been submitted. No archival DOI is claimed. See the [release addendum](../../RELEASE-ADDENDUM.md) for the original release history and code baseline.

## Similarity companion

The [similarity dictionary](similarity-independence-v1.md) describes the bounded pair tables and their joins. The historical [input-disposition index](../../data/manifests/similarity-input-disposition-v1.tsv) identifies manifest-consumed inputs and hashes. The public [upstream-input list](../../UPSTREAM-INPUTS.json) supersedes historical bundling dispositions for three third-party files; follow the retrieval command in the [README](../../README.md). The output manifest, stage receipts, source sequence/structure/spectrum records, scripts and recorded environment accompany the outputs. Package checks verify membership and bytes; they do not claim a new scientific rerun or human biological review. A Git clone omits nested archives and is not the complete data package.
