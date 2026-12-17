import argparse
import json
import math
from collections import Counter
from pathlib import Path


def classify(group):
    if not isinstance(group,dict) or group.get('present') is not True:
        return 'missing'
    rows = group.get('rows')
    if not isinstance(rows,list) or type(group.get('count')) is not int:
        return 'unreadable'
    if group['count'] != len(rows) or group.get('truncated') != 0 or group.get('recorded') != len(rows):
        return 'truncated'
    if not rows:
        return 'empty'
    if group.get('finite_complete') is not True or not all(isinstance(point,list) and len(point)==3 and
            all(type(coord) in (float,int) and math.isfinite(coord) for coord in point) for point in rows):
        return 'unreadable'
    if all(not any(point) for point in rows):
        return 'all_zero'
    if len(rows) != 64:
        return 'other_length'
    if any(not any(point[:2]) for point in rows[1:]):
        return 'zero_gap_or_padding'
    if len({tuple(point[:2]) for point in rows}) < len(rows):
        return 'repeated_xy'
    if any(right[0] <= left[0] for left,right in zip(rows,rows[1:])):
        return 'review_direction'
    return 'candidate_64'


def summarize(path):
    quality,states,comparison = Counter(),Counter(),Counter()
    samples = 0
    with path.open('rb') as stream:
        for line in stream:
            record = json.loads(line)
            if record.get('kind') == 'environment':
                group = record['input'].get('decision')
                status = classify(group)
                state = record.get('state') or {}
                quality[status] += 1
                pilot,nnp = state.get('sPilotState'),state.get('sNnpState')
                states[f'pilot={pilot},nnp={nnp},{status}'] += 1
                if status == 'candidate_64':
                    key = 'advanced_stable' if record.get('source_status') == 'advanced' and record.get('input_stable_copy') is True and record.get('valid') is True else 'unconfirmed'
                    comparison['candidate_'+key] += 1
            elif record.get('kind') in (None,'sample') and 'environment_seq' in record:
                samples += 1
                group = record['input'].get('decision')
                output = record.get('output') or {}
                status = classify(group)
                if record.get('valid') is not True or record.get('worker_input_matched') is not True or record.get('worker_overlap') is not False or output.get('valid') is not True:
                    comparison['unconfirmed_sample'] += 1
                    continue
                selection = record.get('selection') or {}
                result = selection.get('result','unknown')
                relation = 'unknown'
                if status == 'candidate_64':
                    relation = 'same_xyz' if output.get('rows') == group['rows'] else 'different_xyz'
                comparison[f'{status},{result},{relation}'] += 1
    return dict(environment_frames=sum(quality.values()),observed_samples=samples,raw_decision=quality,
                by_state=states,observations=comparison,rendered='unknown')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Summarize restored DRIVE.jsonl. Candidate counts describe geometry only.')
    parser.add_argument('drive',type=Path)
    print(json.dumps(summarize(parser.parse_args().drive),sort_keys=True,indent=2))
