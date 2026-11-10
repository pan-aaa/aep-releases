"""Isolated proposal only; no shared verifier or metadata mutation."""
import re

CONST4 = re.compile(r'^(const/4 [vp][0-9]+, )(-?(?:0x[0-9a-fA-F]+|0|[1-9][0-9]*))$')


def normalized_candidate(text, signature, original):
    """Retain original normalization, then canonicalize signed const/4 spelling."""
    normalized, padding = original(text, signature)
    rows = []
    for line in normalized.splitlines():
        matched = CONST4.fullmatch(line)
        if matched:
            literal = matched[2]
            value = int(literal, 16 if '0x' in literal else 10)
            if not -8 <= value <= 7:
                raise ValueError('const/4 literal outside signed nibble: ' + signature)
            line = matched[1] + str(value)
        rows.append(line)
    return '\n'.join(rows), padding
