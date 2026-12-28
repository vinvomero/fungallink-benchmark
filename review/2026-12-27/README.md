# Reproduce the worked example · 27 December 2026

[Page 10 of the Data Descriptor](https://fungallink.bio/sources/Scientific-Data-Manuscript.pdf#page=10) follows two chemical signals from the same gene family. You can check the result with Python 3.11 or later.

1. Extract [FungalLink-review-tools.zip](FungalLink-review-tools.zip) into an empty folder.
2. Save [data 1.0.0](https://github.com/vinvomero/fungallink-benchmark/releases/download/v1.0.0/fungallink-data-v1.0.0.zip) and [evidence annotations 1.0.0](fungallink-evidence-annotations-v1.0.0.zip) beside the scripts. Leave these two downloads zipped.
3. In that folder, run the commands below.

```sh
python -I -B check_example.py
python -B check_scores.py
```

Open `example-result.json`. Look for five valid outputs. For family NRPS_66, signal 9213 ranks 2–4 and signal 4182 ranks 93–104. With all tied positions equally likely, eight of twelve put the second signal in the top 100. Signal 1653 ranks first and its link remains unresolved.

The tools README explains how to check the rankings, ties, omitted observations and evidence. The second command checks 261,492 saved scores. Replaying those results cannot establish which untested predictions are biologically correct.

[Compare your own method](https://fungallink.bio/#test-method) · [Papers](../../manuscript/2026-12-27/) · [Checksums](https://github.com/vinvomero/fungallink-benchmark/releases/download/v1.0.3/SHA256SUMS.txt) · [Earlier cloud checks](../README.md#what-reproduced-on-15-december-2026)
