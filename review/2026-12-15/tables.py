"""Recalculate the 96 displayed values. No project imports or rounding of ties."""
import csv
import json
from math import comb
from pathlib import Path
from statistics import fmean

root = Path('base')
core = root / 'public-core-replay/expanded'
read = lambda path: json.loads(path.read_bytes())
methods = {
    'Global prevalence': 'global_prevalence',
    'Prevalence difference': 'prevalence_difference',
    'Raw Metcalf': 'metcalf_raw',
    'Standardized Metcalf': 'metcalf_standardized',
    'Uniform random (exact)': 'exact_uniform_expectation',
    'BayesTraits directed LRT': 'bayestraits3_directed_lrt',
}


def metrics(query, scores):
    ids = query['candidate_ids']
    targets = [item for group in query['products'].values() for item in group]
    if len(set(targets)) != len(query['products']) or len(targets) != len(query['products']):
        raise ValueError('This check requires one distinct signal per product')
    if scores is None:
        scores = dict.fromkeys(ids, 0)
    if set(scores) != set(ids) or len(scores) != 9339:
        raise ValueError('Candidate set changed')
    # In a tie of size n with t targets, the target positions form a uniform t-subset.
    values = [scores[item] for item in targets]
    blocks = []
    for v in sorted(set(values), reverse=True):
        blocks.append((sum(x > v for x in scores.values()), list(scores.values()).count(v), values.count(v)))
    a, n, t = blocks[0]
    result = {'rr': sum(comb(n-i, t-1) / comb(n, t) / (a+i) for i in range(1, n-t+2))}
    for k in [1, 10, 100]:
        miss = all_found = 1
        recovered = 0
        for a, n, t in blocks:
            slots = min(n, max(0, k-a))
            miss *= comb(n-slots, t) / comb(n, t)
            all_found *= comb(slots, t) / comb(n, t)
            recovered += slots*t/n
        result[f'hit@{k}'] = 1-miss
        result[f'all_products@{k}'] = all_found
        result[f'product_recovery@{k}'] = recovered/len(targets)
    return result


def reports(i, method):
    if i == 2:
        with (root/'manuscript/tables/phylogeny-comparison-v2/query-results.tsv').open() as f:
            rows = [r for r in csv.DictReader(f, delimiter='\t') if r['method'] == method]
        if len(rows) != 5 or len({r['query_id'] for r in rows}) != 5:
            raise ValueError(method)
        return rows
    gold = read([root/'data/processed/source-selected-gcf-analysis-v1/benchmark.json',
                 core/'benchmark.json'][i])['queries']
    if len(gold) != 5 or sum(len(q['products']) for q in gold) != [6, 9][i]:
        raise ValueError('Gold set changed')
    runs = {}
    if method != 'exact_uniform_expectation':
        run = read(core / f'expected/draft_all_source_observations--{method}--rankings.json')
        for output in run['outputs']:
            if len(output['scores']) != 9339:
                raise ValueError(method)
            runs[output['query_id']] = {s['candidate_id']: s['score'] for s in output['scores']}
    return [metrics(q, None if method == 'exact_uniform_expectation' else runs[q['query_id']]) for q in gold]


cells = 0
for i, table in enumerate(read(Path('reported-results.json'))):
    for row in table['rows']:
        name = row['method']
        rows = reports(i, methods[name])
        for metric, expected in row['values'].items():
            key = metric.lower().replace(' ', '_').replace('mrr', 'rr')
            actual = f"{fmean(float(r[key]) for r in rows):.6f}"
            if actual != expected:
                raise ValueError((i, name, metric, expected, actual))
            cells += 1
        print(i+1, name, 'matched', row['values'])
if cells != 96:
    raise ValueError(cells)
print('Matched 60 values from rankings or exact uniform expectation and 36 from saved query rows.')
