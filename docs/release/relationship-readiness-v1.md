# Relationship readiness, version 1

For the review status of each link in the [27 December papers v1.0.3](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.3), open the [updated readiness table](https://fungallink.bio/sources/relationship-readiness.tsv). The same table appears as `relationship-readiness.tsv` in the [evidence annotations v1.0.0](../../review/2026-12-27/fungallink-evidence-annotations-v1.0.0.zip). On 17 October 2026, Vin Vomero reviewed the AI-assisted assessments and accepted qualifications for all 30 links. Independent specialist review remains open.

The [original readiness table](../../data/curated/relationship-readiness-v1.tsv) in the [benchmark data v1.0.0](https://github.com/vinvomero/fungallink-benchmark/releases/tag/v1.0.0) records the state on 11 October, when all 30 reviews were still pending. The [label ledger](../../data/curated/label-evidence.tsv) records the original admission decisions. The frozen task manifests define the scored query views, candidate pools and reference answers.

The table contains 30 relationships and 16 ledger query identities: 20 directly supported and 10 reference-supported. Eleven relationships have complete evaluated coverage across seven query views; two have partial diagnostics; 17 have no usable benchmark inputs. Complete coverage describes the declared evaluated task, not eligibility for every method. Nine of the complete relationships also occur in the fixed five-query phylogeny comparison; the two family-view extensions do not.

| Current input state | Relationships | Meaning |
|---|---:|---|
| complete | 11 | Saved full-pool deterministic evaluations, each with 9,339 candidates |
| partial | 2 | Completed spectral-class diagnostic with unavailable candidates retained |
| missing | 17 | FAC/HEx full expression-screen pool or required native joins unavailable |

The 6-MSA diagnostic scores 291 of 1,249 candidates; its target rank is 95–291 among scored candidates and 95–1,249 over the full pool. Ilicicolin H scores 89 of 98, with target bounds 16–21 and 16–30 respectively. These ranks must not be pooled with complete evaluations. Unknown relationships remain unlabeled, and distinct products within one query are not independent pathways.

## Derivation and joins

For the reviewed records, join `relationship-readiness.tsv`, `label-evidence.tsv` and `corrections.tsv` from the annotation ZIP by `relationship_id`. The original tables and the [October review worksheet](../../manuscript/scientific-review-v1.tsv) use the same key.

`query_id` is the unchanged ledger identity; `evaluation_query_view` identifies a separately frozen method representation. The acetylaszonalenin named-core BGC maps to `source:DMAT_34`; emericellamide A maps to `source:HRPKS_71`. These are declared BGC-to-GCF transformations, not new biological queries. The remaining five complete views retain their source GCF identity. All complete views share the conservative `caesar2023:source-selected-set-v1` analysis group. A group is not a claim that all rows belong to one pathway.

The 11 October release appended the dated [8 October supersession](../../protocol/decisions/2026-10-08-acetylaszonalenin-family-source-correction.md) to acetylaszonalenin's existing alternative-locus cell. It makes the historical publisher-family exclusion visibly superseded while retaining the original text. The named-core identity, biological label, contamination flag and unknown locus-specific status are unchanged. Earlier packets and frozen ledger copies remain historical evidence.

Current input status comes from `data/interim/admitted-input-coverage-2026-10-09/all-admitted-relationships.tsv`, checked against frozen gold and completed diagnostic JSON. Its older next-action prose is not copied: the phylogeny comparison has since completed. Admission-time ledger readiness strings are not current task status.

The original table distinguishes the earlier AI-assisted curation from review by the author. The annotation ZIP records the later decisions in the review fields and lists the individual edits in `field-amendments.tsv`.

## Field dictionary

TSV uses UTF-8 and one row per relationship. There are no blank cells. `unknown` means a value is not established; `not_applicable` means the field has no declared value for this task; `not_adjudicated` preserves an unresolved grouping; `pending` describes work still open when the table was prepared. Semicolons separate file lists. Pipe characters inside identifiers belong to those identifiers and must not be used as general delimiters.

The source mapping below covers every column. Ledger fields are addressed by the row's `relationship_id`; frozen gold is addressed by query and product key. Source locators preserve the ledger's existing page, panel, table, workbook cell and acquisition descriptions. A locator's presence is not a claim that this revision reinspected its underlying experiment.

| Fields | Source and interpretation |
|---|---|
| `relationship_id`, `cohort`, `product`, `query_type`, `query_id`, `pathway_group`, `admission_status` | Same-named ledger fields, copied without scientific changes |
| `query_representation_version` | Explicit version suffix in ledger query identity where present; otherwise points to the ledger identity and packet for detailed bounds/version |
| `evaluation_query_view`, `evaluation_version` | Query ID and package directory from the three frozen core gold files, or ledger query and completed diagnostic package for partial cases; no evaluation asserted for missing cases |
| `query_view_transform`, `query_view_transform_source` | Named declaration derived from frozen gold, the Oct8 acetylaszonalenin correction, or emericellamide `analysis-amendment.json`; partial cases use the reference-informed genomic/spectral-class diagnostic |
| `shared_query_group` | Exact ledger `query_id`, for counting products sharing a biological query |
| `analysis_group` | Complete Caesar tasks use their recorded conservative shared source-cohort group; other group independence is `not_adjudicated` |
| `experimental_context` | Curator summary of ledger cohort, strain, experimental anchor and transfer fields; distinguishes native measurement, engineered native background and heterologous expression |
| `experimental_anchor` | Ledger `reference_pathway_evidence`, including direct experiments where applicable |
| `source_locator` | Ledger `chemical_identity_evidence` and `measured_target_evidence` together; retained source-specific locators and limitations |
| `reference_transfer_basis` | Ledger `sampled_locus_correspondence`; direct rows still carry their correspondence evidence and do not thereby become reference-supported |
| `source_target_key` | Ledger `source_feature_id`; panel and numbered-product keys are not native feature IDs |
| `evaluation_target_key` | Frozen gold target ID(s), or completed diagnostic `target_id`; missing cases have no invented evaluation join |
| `target_identity_resolution` | Ledger `source_chemical_tier` and `chemical_identity_evidence`; retains putative names, unresolved isomers and source conflicts |
| `uncertainty` | Ledger `alternative_loci_status` and `remaining_scientific_decision`; includes the current acetylaszonalenin supersession |
| `evidence_class` | Ledger `proposed_evidence_class`; separate from chemistry tier and readiness |
| `current_decision` | Decision paths retained in ledger admission provenance/source checks, plus applicable representation declaration; does not replace the original admission |
| `supersession` | Oct8 acetylaszonalenin correction for that row; `not_applicable` means no added supersession in this derivation |
| `input_state`, `retained_coverage_status` | Normalized complete/partial/missing state and unchanged status code from the 30-row coverage report |
| `candidate_count` | Frozen query candidate list length or diagnostic JSON `candidate_count`; `unknown` for missing pools |
| `input_scope`, `target_sample_join_status` | Coverage report `candidate_pool` and `target_and_sample_joins` |
| `global_prevalence_eligibility`, `prevalence_difference_eligibility`, `metcalf_raw_eligibility`, `metcalf_standardized_eligibility`, `core_method_reason` | Complete core methods from frozen tasks; partial diagnostics have no approved cross-genome co-occurrence task; FAC/HEx inputs are unavailable |
| `bayestraits3_directed_lrt_eligibility`, `bayestraits3_reason` | Frozen phylogeny gold membership and completed v2 summary; eligibility is conditional on its fixed tree/model and matched population |
| `npclassscore_eligibility`, `npclassscore_reason` | Completed partial diagnostic outputs and coverage; no complete-pool spectral/class eligibility is claimed elsewhere |
| `method_readiness_sources` | Existing coverage/evaluation files supporting those method states; includes completed phylogeny summary where applicable |
| `evidence_packet`, `source_records`, `ledger_source` | Ledger packet; deduplicated ledger and coverage source paths plus current decisions; explicit authoritative row locator |
| `historical_admission_provenance` | Ledger `human_reviewer` copied as historical provenance, including assistant-curation qualifications |
| `review_status`, `reviewer`, `review_date` | The original table records pending reviews. The updated table records `human_reviewed_corrections_implemented` for all 30 rows, with the reviewer and date. |

Method status `eligible_complete` describes the four saved deterministic workflows, `eligible_partial_diagnostic` describes the two NPClassScore diagnostics, and `eligible_complete_fixed_tree_model` describes the conditional phylogeny comparison. `not_in_frozen_phylogeny_task` and `not_evaluated_in_this_task` are scope exclusions, not low scores. `unavailable_inputs` is not a failed biological label. Method versions and execution commands belong to task/exposure and reproduction manifests; this table does not claim exhaustive compatibility with every possible method.

## Original review worksheet, 11 October 2026

`manuscript/scientific-review-v1.tsv` has the same 30 relationship IDs. It provides source packets/locators, current decisions, recorded uncertainty and a row-specific review focus. Priority rows cover acetylaszonalenin, notoamide E, griseofulvin, pestalamide E/F, FAC/HEx boundaries and both partial diagnostics. The worksheet covered all 30 rows, including those with standard priority.

The worksheet reserved `source_checked`, `judgment`, `uncertainty_or_disagreement`, `required_correction`, `reviewer`, `review_date` and `review_status` for the reviewer. `affected_release_identity` names the candidate before archive assembly. `affected_records` identifies which records a correction would affect. For the decisions adopted on 17 October, see `corrections.tsv` in the annotation ZIP.

Verification is recorded in [evidence-verification.json](../../planning/presubmission-revision-work-2026-10-11/evidence-verification.json). It checks counts, exact IDs, frozen mappings, local source-file existence and the single ledger-cell append. It does not validate the scientific judgments or establish permission to distribute third-party source files.
