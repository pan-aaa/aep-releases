def normalized(text, signature):
    head = text.splitlines()[0]
    params = signature.split("(", 1)[1].split(")", 1)[0]
    words, index = 0, 0
    while index < len(params):
        ch = params[index]
        index += 1
        if ch == "[":
            while params[index] == "[":
                index += 1
            if params[index] == "L":
                index = params.index(";", index) + 1
            else:
                index += 1
            words += 1
        elif ch == "L":
            index = params.index(";", index) + 1
            words += 1
        else:
            words += 2 if ch in "JD" else 1
    if " static " not in " " + head + " ":
        words += 1
    text = re.sub(r"(?m)^(\s*)\.registers\s+(\d+)\s*$",
                  lambda m: m[1] + ".locals " + str(int(m[2]) - words), text)
    lines = canonical_smali(text).splitlines()
    label_pattern = r":label_\d+"
    integer_pattern = r"-?(?:0x[0-9a-fA-F]+|\d+)"

    # Payload entries are data references, never label definitions. Validate the
    # whole table before considering padding; keep every key and ordered target.
    payload_rows, payloads = set(), {}
    active, start = None, None
    for i, line in enumerate(lines):
        opener = re.fullmatch(r"\.(packed-switch|sparse-switch|array-data)(?: (.*))?", line)
        if opener:
            if active is not None:
                raise ValueError("Nested payload: " + signature)
            active, start = opener[1], i
        if active is not None:
            payload_rows.add(i)
            if line == ".end " + active:
                rows = lines[start + 1:i]
                targets = []
                if active == "packed-switch":
                    first = re.fullmatch(r"\.packed-switch (" + integer_pattern + r")", lines[start])
                    if not first or not 0 < len(rows) <= 65535 or not all(re.fullmatch(label_pattern, row) for row in rows):
                        raise ValueError("Invalid packed payload: " + signature)
                    key = int(first[1], 0)
                    if not -(1 << 31) <= key <= (1 << 31) - len(rows):
                        raise ValueError("Packed keys overflow: " + signature)
                    targets = rows
                elif active == "sparse-switch":
                    entries = [re.fullmatch(r"(" + integer_pattern + r") -> (" + label_pattern + r")", row) for row in rows]
                    if lines[start] != ".sparse-switch" or not 0 < len(rows) <= 65535 or not all(entries):
                        raise ValueError("Invalid sparse payload: " + signature)
                    keys = [int(entry[1], 0) for entry in entries]
                    if keys != sorted(set(keys)) or not all(-(1 << 31) <= key < (1 << 31) for key in keys):
                        raise ValueError("Invalid sparse keys: " + signature)
                    targets = [entry[2] for entry in entries]
                payloads[start] = (active, targets)
                active, start = None, None
    if active is not None:
        raise ValueError("Unclosed payload: " + signature)
    definitions = {}
    for i, line in enumerate(lines):
        if i not in payload_rows and re.fullmatch(label_pattern, line):
            if line in definitions:
                raise ValueError("Duplicate label: " + signature)
            definitions[line] = i

    def code_target(label):
        index = definitions.get(label)
        if index is None:
            return False
        while index < len(lines) and re.fullmatch(label_pattern, lines[index]):
            index += 1
        return index < len(lines) and index not in payload_rows and not lines[index].startswith(".")

    for kind, targets in payloads.values():
        if not all(code_target(label) for label in targets):
            raise ValueError("Switch case does not target code: " + signature)

    # Only one unlabelled nop directly after return and before a complete,
    # referenced switch table is eligible. Ordinary/reachable nops, array data,
    # unknown payloads and exception/branch targets are never discarded.
    padding = set()
    for i, line in enumerate(lines):
        if line != "nop" or i in payload_rows or i == 0:
            continue
        if not re.fullmatch(r"return(?:-void|(?:-object|-wide)? [vp]\d+)", lines[i - 1]):
            continue
        after, aliases = i + 1, []
        while after < len(lines) and after not in payload_rows and re.fullmatch(label_pattern, lines[after]):
            aliases.append(lines[after])
            after += 1
        payload = payloads.get(after)
        if not aliases or payload is None or payload[0] not in ("packed-switch", "sparse-switch"):
            continue
        references, valid = 0, True
        for j, other in enumerate(lines):
            if i < j < after:
                continue
            parts = re.split(r'("(?:\\.|[^"\\])*")', other)
            found = {label for part in parts[::2] for label in re.findall(label_pattern, part)} & set(aliases)
            if found:
                references += len(found)
                match = re.fullmatch(payload[0] + r" [vp]\d+, (" + label_pattern + r")", other)
                if match is None or match[1] not in aliases:
                    valid = False
        if valid and references:
            padding.add(i)

    # Co-located code labels share a boundary. Payload rows remain in output,
    # so changing a case, its order or exception target still changes equality.
    labels, position = {}, 0
    for i, line in enumerate(lines):
        if i in padding:
            continue
        if i not in payload_rows and line in definitions:
            labels[line] = ":boundary_" + str(position)
        elif not line.startswith(".catch"):
            position += 1
    output = []
    for i, line in enumerate(lines):
        if i in padding or (i not in payload_rows and line in definitions):
            continue
        parts = re.split(r'("(?:\\.|[^"\\])*")', line)
        for j in range(0, len(parts), 2):
            parts[j] = re.sub(label_pattern, lambda m: labels[m[0]], parts[j])
        output.append("".join(parts))
    return "\n".join(output), len(padding)
