# Finding files cited in the October archives

If a link in an older file fails, find the document name below. The links open the corresponding public records. For the papers, start with the [27 December manuscripts and supplements](../../manuscript/2026-12-27/). For the original calculations, use the [data ZIP v1.0.0](https://github.com/vinvomero/fungallink-benchmark/releases/download/v1.0.0/fungallink-data-v1.0.0.zip).

The [release map](release-map-v1.md) gives the exact location of each component inside the ZIP. Extract each component into its own folder. The paths below refer to the outer ZIP unless a row names a different source. Keep the original files in place so their checksums still match.

## Links in the saved analysis plan and methods

The October analysis saved a copy of each input document. Some relative links in those copies point inside the snapshot even though their targets are at the root of the data release.

| Document in the snapshot | Public record |
| --- | --- |
| `source-gcf-inputs.md`, line 11, and `source-selected-gcf-draft-analysis-2026-10-07.md`, line 40 | [Study population and strain mapping](../data/caesar-source-gcf-population-2026-10-03.md) |
| `benchmark-contract.md`, line 66, including the phylogeny copy | [Historical inclusion reconciliation](../data/historical-inclusion-reconciliation.md) |
| `source-selected-gcf-draft-analysis-2026-10-07.md`, lines 9 and 24 | [Candidate pool audit](../../data/interim/source-gcf-host-expected/gold-pool-audit.json) and [dependence census](../../data/interim/source-gcf-host-expected/dependence-census.json) |
| Same document, lines 48 and 62 | [Release gap audit](../data/source-gcf-release-gap-audit-2026-10-03.md) and [sensitivity roster](../../data/interim/source-gcf-host-expected/sensitivity-roster-receipt.json) |

## Links in the four component archives

| Component and source document | Where to look |
| --- | --- |
| Core, `source-provenance-addendum-2026-10-07.md`, line 13 | [Reconciliation](../data/caesar-correspondence-reconciliation-2026-10-07.md) and [public metadata before correspondence](../data/public-metadata-before-correspondence-2026-10-07.md) |
| Core, `extension-rights-addendum-2026-10-08.md`, line 3 | The early rights inventory was omitted. The [license scope](licenses/SCOPE.md) and [third-party notice](../../THIRD-PARTY-NOTICE.md) describe the published materials. |
| Software, `baseline-methods.md`, line 3, and `random-controls.md`, line 9 | [Analysis plan](../../protocol/analysis-plan.md) |
| Software, `baseline-methods.md` and `ranking-evaluator.md`, line 3. Phylogeny, `analysis-plan.md` and `benchmark-contract.md`, line 3 | [Benchmark and paper plan](../plans/2026-09-30-2052-benchmark-paper-plan.md) |
| Software, `baseline-methods.md`, line 107 | [Upstream parity check](../../tests/fixtures/baselines/upstream-parity-receipt.json) |
| Spectral, `npclassscore-dependency-route-2026-10-11.md`, line 5 | [Class table dependency record](../../data/interim/npclassscore-dependency-route-2026-10-11/receipt.json) |
| Spectral, `spectral-dependency-dispositions-2026-10-11.md`, lines 3 and 5 | The 6-MSA file list, Trichoderma disposition and inspection record were omitted. See the [public spectral inventory](../../data/manifests/spectral-release-scope-draft-v3-2026-10-11.tsv) and [saved-class verification](spectral-arithmetic-reproduction-2026-10-11.md) for the inputs and scope of the check. |

## Source material and earlier manuscripts

Some October notes cite local extracts, images or working files. The following sources let readers inspect the evidence without needing those private copies.

| Citation in the original file | Public source or replacement |
| --- | --- |
| Caesar population proposal, line 9 | [Caesar and colleagues](https://pmc.ncbi.nlm.nih.gov/articles/PMC10313767/), section “Correlation of metabolomics and genomics datasets” |
| Seven-member eligibility review, line 21 | The [eligibility table](../../data/curated/seven-admitted-member-eligibility-2026-10-03.tsv) records the historical joins in `evidence_json`. The author workbook remains private. |
| Benzomalvin extension review, line 17 | [2018 article](https://pmc.ncbi.nlm.nih.gov/articles/PMC5997561/) and Supplementary Figure 6 of the [2017 article](https://pmc.ncbi.nlm.nih.gov/articles/PMC5577364/) |
| Benzomalvin tripeptide admission, line 21, “retained image” | [Published Figure 2](https://pmc.ncbi.nlm.nih.gov/articles/PMC5997561/figure/F2/) and [figure inspection record](../../data/interim/benzomalvin-extension-review-2026-10-08/figure2-browser-receipt.json). The repository omits the local JPEG. |
| Benchmark plan, lines 10 and 230 | The development repository and original decision note are private. See the [public project](../../README.md) and [30-link review record](relationship-readiness-v1.md). |
| October release map, line 13, and readiness guide, line 17 | The [October worksheet](../../manuscript/scientific-review-v1.tsv) predates the author’s review. See the [updated table](https://fungallink.bio/sources/relationship-readiness.tsv) for the decisions. |
| October release map, line 13, and resource costs, line 48 | The public October edition includes the [manuscript](../../manuscript/preprint-2026-10-11/Manuscript.pdf), [supplement](../../manuscript/preprint-2026-10-11/Supplementary-Methods.pdf) and [comparative results](../../manuscript/preprint-2026-10-11/Comparative-results.pdf). These superseded the working drafts named in the ZIP. |

## Software documentation that moved

The archived files retain the URLs recorded at the time. For the Spec2Class README, use the [manual](https://github.com/VickiPol/Spec2Class/blob/main/Spec2Class_manual_for_git.pdf) at line 58 and the [SVM model page](https://huggingface.co/VickiPol/SVM_model) at line 64. For line 52 of the October similarity plan, use the [matchms CosineHungarian documentation](https://matchms.readthedocs.io/en/latest/api/matchms.similarity.cosine_hungarian.html). These links help locate the documentation. Keep the recorded software versions when reproducing a result.
