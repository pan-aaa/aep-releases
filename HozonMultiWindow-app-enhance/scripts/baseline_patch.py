"""Exact baseline-bound method/gap patches; no regex rewriting or historical whole-host copy."""
import base64
import difflib
import hashlib
import json
from pathlib import Path


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def pieces(raw):
    """Parse structural method boundaries without changing comments, CRLF, catch/finally or bytes."""
    text = raw.decode('utf-8')
    lines = text.splitlines(keepends=True)
    rows, pending, active, seen, method_start = [], [], None, set(), 0
    for line in lines:
        stripped = line.strip()
        if stripped.startswith('.method '):
            require(active is None, 'Nested method declaration')
            if pending:
                rows.append(('gap', ''.join(pending).encode('utf-8')))
                pending = []
            active = stripped.split('#', 1)[0].split()[-1]
            require('(' in active and ')' in active and active not in seen, 'Invalid/duplicate signature')
            seen.add(active)
            pending = [line]
        elif stripped.split('#', 1)[0].strip() == '.end method':
            require(active is not None, 'Orphan method end')
            pending.append(line)
            rows.append(('method:' + active, ''.join(pending).encode('utf-8')))
            pending, active = [], None
        else:
            pending.append(line)
    require(active is None, 'Unclosed method')
    if pending:
        rows.append(('gap', ''.join(pending).encode('utf-8')))
    require(b''.join(b for _, b in rows) == raw, 'Structural parse lost bytes')
    return rows


def propose(before, after, kind='smali'):
    require(before != after, 'Empty patch')
    if kind == 'smali':
        old, new = pieces(before), pieces(after)
        # Methods keyed by exact signature; gaps keyed by original ordinal and exact bytes.
        methods = {key: raw for key, raw in old if key.startswith('method:')}
        new_methods = {key: raw for key, raw in new if key.startswith('method:')}
        unchanged = {key: sha(raw) for key, raw in methods.items() if new_methods.get(key) == raw}
        changed = {key for key in methods.keys() | new_methods.keys() if methods.get(key) != new_methods.get(key)}
        tokens, gap_index = [], 0
        # Gap substitution is separately declared. Unchanged methods contain no replacement bytes.
        old_gaps = [raw for key, raw in old if key == 'gap']
        for key, raw in new:
            if key.startswith('method:') and key in unchanged:
                tokens.append({'kind': 'keep-method', 'signature': key[7:], 'sha256': sha(raw)})
            elif key.startswith('method:'):
                tokens.append({'kind': 'method-edit', 'signature': key[7:],
                               'beforeSha256': sha(methods[key]) if key in methods else None,
                               'afterSha256': sha(raw), 'payload': base64.b64encode(raw).decode('ascii')})
            else:
                matching = next((i for i, candidate in enumerate(old_gaps) if candidate == raw), None)
                if matching is not None:
                    tokens.append({'kind': 'keep-gap', 'index': matching, 'sha256': sha(raw)})
                else:
                    tokens.append({'kind': 'outside-method-edit', 'afterSha256': sha(raw),
                                   'payload': base64.b64encode(raw).decode('ascii')})
                gap_index += 1
        deleted = {key[7:]: sha(raw) for key, raw in methods.items() if key not in new_methods}
        return {'schemaVersion': 1, 'kind': kind, 'beforeSha256': sha(before), 'afterSha256': sha(after),
                'oldStructure': [{'kind': key, 'sha256': sha(raw)} for key, raw in old],
                'tokens': tokens, 'deletedMethods': deleted, 'unchangedMethods': unchanged,
                'changedSignatures': sorted(key[7:] for key in changed),
                'outsideBeforeSha256': sha(b''.join(raw for key, raw in old if key == 'gap')),
                'outsideAfterSha256': sha(b''.join(raw for key, raw in new if key == 'gap'))}
    require(kind == 'resource', 'Unknown patch type')
    # Resource edits are small exact byte splices, not full-file replacement.
    edits = []
    for op, a, b, c, d in difflib.SequenceMatcher(None, before, after, autojunk=False).get_opcodes():
        if op != 'equal':
            edits.append({'offset': a, 'length': b-a, 'beforeSha256': sha(before[a:b]),
                          'after': base64.b64encode(after[c:d]).decode('ascii')})
    return {'schemaVersion': 1, 'kind': kind, 'beforeSha256': sha(before), 'afterSha256': sha(after), 'edits': edits}


def apply(before, patch):
    require(patch['schemaVersion'] == 1 and sha(before) == patch['beforeSha256'], 'Patch baseline changed')
    if patch['kind'] == 'resource':
        after, end = bytearray(), 0
        for edit in patch['edits']:
            start, stop = edit['offset'], edit['offset'] + edit['length']
            require(end <= start <= stop <= len(before) and sha(before[start:stop]) == edit['beforeSha256'],
                    'Resource patch overlap/baseline mismatch')
            after.extend(before[end:start]); after.extend(base64.b64decode(edit['after'], validate=True)); end = stop
        after.extend(before[end:]); after = bytes(after)
    else:
        require(patch['kind'] == 'smali', 'Unknown patch kind')
        old = pieces(before)
        require([{'kind': key, 'sha256': sha(raw)} for key, raw in old] == patch['oldStructure'], 'Host structure changed')
        methods = {key[7:]: raw for key, raw in old if key.startswith('method:')}
        gaps = [raw for key, raw in old if key == 'gap']
        used, blocks = set(), []
        for token in patch['tokens']:
            kind = token['kind']
            if kind == 'keep-method':
                signature = token['signature']; require(signature not in used, 'Repeated method token')
                used.add(signature); raw = methods[signature]
                require(sha(raw) == token['sha256'], 'Unchanged method mismatch')
            elif kind == 'method-edit':
                signature = token['signature']; require(signature not in used, 'Repeated method token')
                used.add(signature)
                require((sha(methods[signature]) if signature in methods else None) == token['beforeSha256'],
                        'Method before mismatch')
                raw = base64.b64decode(token['payload'], validate=True)
                require(pieces(raw) == [('method:' + signature, raw)] and sha(raw) == token['afterSha256'],
                        'Replacement is not exactly one declared method')
            elif kind == 'keep-gap':
                raw = gaps[token['index']]; require(sha(raw) == token['sha256'], 'Outside bytes changed')
            elif kind == 'outside-method-edit':
                raw = base64.b64decode(token['payload'], validate=True)
                require(sha(raw) == token['afterSha256'] and all(key == 'gap' for key, _ in pieces(raw)),
                        'Outside edit contains methods')
            else:
                raise ValueError('Unknown host edit token')
            blocks.append(raw)
        require(set(methods) - used == set(patch['deletedMethods']), 'Undeclared method deletion')
        for name, h in patch['deletedMethods'].items():
            require(sha(methods[name]) == h, 'Deleted method before changed')
        after = b''.join(blocks)
        final = {key: raw for key, raw in pieces(after) if key.startswith('method:')}
        for key, h in patch['unchangedMethods'].items():
            require(key in final and sha(final[key]) == h, 'Non-target method changed')
        require(sha(b''.join(raw for key, raw in pieces(after) if key == 'gap')) == patch['outsideAfterSha256'],
                'Class outside-method binding differs')
    require(sha(after) == patch['afterSha256'], 'Patch output hash differs')
    return after
