#!/usr/bin/env bash
set -euo pipefail
export PYTHONDONTWRITEBYTECODE=1
python --version
uname -sm
sha256sum -c SHA256SUMS
fetch() { curl -q -fsSL --retry 2 --max-time 240 "$1" -o "$2"; }
data=fungallink-data-v1.0.0.zip
if [[ ! -f "$data" ]]; then
  fetch "https://github.com/vinvomero/fungallink-benchmark/releases/download/v1.0.0/$data" "$data"
fi
echo "fe96aa6e60a8cbf0467f7eafc5b6d8bf8f6a128312877438cf5769e2fed0b6e2  $data" | sha256sum -c -
mkdir base
python -m zipfile -e "$data" base
python base/scripts/verify_public_release.py base
case "$1" in
software)
  python -m zipfile -e base/data/processed/release-review-candidate-*/*.zip software
  cd software
  python -S - <<'PY'
import hashlib, json
from pathlib import Path
rows = json.loads(Path('MANIFEST.json').read_bytes())['files']
if len(rows)!=31 or {r['path'] for r in rows} != {p.as_posix() for p in Path('.').rglob('*') if p.is_file() and p.name!='MANIFEST.json'}:
    raise ValueError('Software membership differs')
for r in rows:
    b = Path(r['path']).read_bytes()
    if len(b)!=r['size_bytes'] or hashlib.sha256(b).hexdigest()!=r['sha256']:
        raise ValueError(r['path'])
print('All 31 software payloads matched')
PY
  python -S -m unittest discover -s tests -p "test_*.py" -v
  for method in global_prevalence prevalence_difference metcalf_raw metcalf_standardized; do
    python -S -m scripts.run_baselines --inputs tests/fixtures/baselines/inputs.json --method "$method" --run-id "synthetic-$method" --output "$method.json"
    python -S -m scripts.evaluate_rankings --benchmark tests/fixtures/baselines/benchmark.json --run "$method.json" --output "$method-evaluation.json"
  done
  python -S -m scripts.compare_rankings --benchmark tests/fixtures/baselines/benchmark.json --run-a metcalf_raw.json --run-b global_prevalence.json --output comparison.json
  python -S -m examples.npclassscore_adapter --inputs tests/fixtures/npclassscore/adapter-inputs.json --metcalf-run tests/fixtures/npclassscore/metcalf-run.json --class-table tests/fixtures/npclassscore/class-table.tsv --run-id synthetic-adapter --output adapter.json
  python -S -m scripts.evaluate_rankings --benchmark tests/fixtures/npclassscore/benchmark.json --run adapter.json --output adapter-evaluation.json
  python -S - <<'PY'
import json
from pathlib import Path
files=list(Path('.').glob('*-evaluation.json'))
if len(files)!=5: raise ValueError(files)
for f in sorted(files):
    counts=json.loads(f.read_bytes())['summary']['status_counts']
    print(f.name,counts)
    adapter = f.name=='adapter-evaluation.json'
    if sum(counts.values())!=2 or counts['valid_output']!=2-int(adapter) or counts['input_unavailable']!=int(adapter):
        raise ValueError(f)
    if adapter:
        outputs = json.loads(Path('adapter.json').read_bytes())['outputs']
        if {o['query_id']:o['status'] for o in outputs}!={'q-complete':'ok','q-missing':'input_unavailable'}:
            raise ValueError('Unexpected adapter output')
PY
  ;;
core)
  python -m zipfile -e FungalLink-review-tools.zip .
  python -I -B check_example.py
  python -B check_scores.py
  cat example-result.json score-check.json
  python base/scripts/reproduce_public_core.py base --all-rosters || {
    cat base/public-core-replay/*-stderr.txt
    exit 1
  }
  python - <<'PY'
import json, pathlib
for name in ['expanded','emericellamide','acetylaszonalenin']:
    result = json.loads(pathlib.Path('base/public-core-replay', name+'-stdout.txt').read_bytes())
    if result['status']!='passed' or result['runs']!=72 or len(set(result['checks']))!=72:
        raise ValueError(name)
    print(name, result['runs'], 'ranking and evaluation pairs matched')
PY
  python -I tables.py
  cd base/public-core-replay/expanded
  python ../../scripts/compare_rankings.py --benchmark benchmark.json --run-a expected/draft_all_source_observations--prevalence_difference--rankings.json --run-b expected/draft_all_source_observations--global_prevalence--rankings.json --output comparison.json
  python - <<'PY'
import json
for k, report in json.load(open('comparison.json'))['evaluations'].items():
    s = report['summary']
    print(k, s['status_counts'], s['end_to_end']['metrics'])
    if s['status_counts']['valid_output'] != 5:
        raise ValueError(k)
PY
  ;;
measurements)
  python -m zipfile -e FungalLink-review-tools.zip .
  book=41589_2023_1276_MOESM4_ESM.xlsx
  fetch "https://static-content.springer.com/esm/art%3A10.1038%2Fs41589-023-01276-8/MediaObjects/$book" "$book"
  echo "4726f832f82da431cc7e0a7b048b9e5d3e0d7de0831b8d20e9dab24bb5131fbb  $book" | sha256sum -c -
  python -m pip install --no-cache-dir openpyxl==3.1.5
  python -B check_measurements.py
  ;;
spectral)
  python base/scripts/retrieve_public_dependencies.py base
  python -m zipfile -e base/data/processed/spectral-release-*/*.zip spectral
  path=data/interim/admitted-input-coverage-2026-10-09/spec2class
  cp base/"$path"/MIBiG2.0_compounds_with_AS_BGC_CF_NPC_classes.txt spectral/"$path"/
  python -I spectral/scripts/verify_saved_spectral_diagnostics.py --root spectral
  ;;
tree)
  mkdir fits
  tar -xzf base/data/processed/phylogeny-audit-*/*.tar.gz -C fits
  if ! command -v conda >/dev/null; then export PATH="$CONDA/bin:$PATH"; fi
  conda create -y -p "$PWD/env" --file base/docs/release/environment/phylogeny-linux-explicit.txt
  export PATH="$PWD/env/bin:$PATH"
  python --version
  ldd --version
  cd fits
  python -S -B scripts/check_phylogeny_recovery_completion.py --root . --output terminal-audit.json
  python -S -B scripts/export_phylogeny_paper_tables.py --root . --output reviewer-tables
  for f in method-summary query-results product-results; do
    diff -q --strip-trailing-cr "../base/manuscript/tables/phylogeny-comparison-v2/$f.tsv" "reviewer-tables/$f.tsv"
    wc -l "reviewer-tables/$f.tsv"
  done
  ;;
similarity)
  python base/scripts/retrieve_public_dependencies.py base
  python -m pip install --no-cache-dir rdkit==2026.3.5 biopython==1.88 matchms==0.33.1 numpy==2.4.6 scipy==1.16.3 lxml==6.0.2 matplotlib
  cp -r base computation
  cd computation
  mkdir ../released-cache
  mv planning/similarity-independence-work-*/{,anchor-}alignment-cache.* ../released-cache/
  mv data/processed/similarity-independence-v1 ../released-results
  python scripts/similarity_independence.py --stage all
  python -m scripts.similarity_locus_anchors
  python -m scripts.finalize_similarity_independence
  python - <<'PY'
from pathlib import Path
import csv
old = Path('../released-results')
new = Path('data/processed/similarity-independence-v1')
changed = []
for f in sorted(old.glob('*.tsv')):
    def rows(path):
        with path.open(encoding='utf-8-sig', newline='') as h:
            return list(csv.reader(h, delimiter='\t'))
    a,b = rows(f),rows(new / f.name)
    print(f.name,len(a)-1,'same' if a==b else 'DIFFERENT')
    if a!=b: changed.append(f.name)
if changed or not list(old.glob('*.tsv')): raise ValueError(changed)
PY
  ;;
*) echo 'Choose software, core, measurements, spectral, tree or similarity' >&2; exit 2;;
esac
