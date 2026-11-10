"""Deterministic checks for generated classes and explicitly edited host methods.

These diagnostics complement assembly; they are not a complete ART verifier.
"""
import re
from snapshot_log_methods import parse_methods


def types(descriptor):
    result, index = [], 0
    while index < len(descriptor):
        start = index
        while descriptor[index] == "[":
            index += 1
        if descriptor[index] == "L":
            index = descriptor.index(";", index) + 1
        else:
            index += 1
        result.append(descriptor[start:index])
    return result


def words(items):
    return sum(2 if item in {"J", "D"} else 1 for item in items)


def definition(data):
    text = data.decode("utf-8")
    owner, methods = parse_methods(data)
    fields = {}
    for match in re.finditer(r"^\.field\s+(.+)$", text, re.M):
        declaration = match[1].split(" = ", 1)[0].strip()
        fields[declaration.split()[-1]] = declaration
    parent = re.search(r"^\.super\s+(L[^;]+;)", text, re.M)
    interfaces = re.findall(r"^\.implements\s+(L[^;]+;)", text, re.M)
    return {"owner": owner, "methods": methods, "fields": fields,
            "super": parent[1] if parent else None, "interfaces": interfaces,
            "declaration": next(line for line in text.splitlines() if line.startswith(".class "))}


def check(collection, checked=None):
    errors, unresolved = [], []
    counts = {"methods": 0, "invoke": 0, "booleanFields": 0, "wideOperands": 0, "localMembers": 0}
    checked = checked or {owner: None for owner in collection}

    def find_member(owner, member, seen=None):
        seen = set() if seen is None else seen
        if owner in seen or owner not in collection:
            return None
        seen.add(owner)
        item = collection[owner]
        target = item["methods"] if "(" in member else item["fields"]
        if member in target:
            value = target[member]
            return owner, value["declaration"] if isinstance(value, dict) else value
        for parent in [item["super"], *item["interfaces"]]:
            found = find_member(parent, member, seen)
            if found:
                return found
        return None

    def ancestor(child, parent):
        seen = set()
        while child in collection and child not in seen:
            if child == parent:
                return True
            seen.add(child)
            child = collection[child]["super"]
        return False

    for owner, selected in checked.items():
        for signature, method in collection[owner]["methods"].items():
            if selected is not None and signature not in selected:
                continue
            if any(flag in method["declaration"].split() for flag in ("abstract", "native")):
                continue
            counts["methods"] += 1
            param = types(signature.split("(", 1)[1].split(")", 1)[0])
            pwords = words(param) + (0 if "static" in method["declaration"].split() else 1)
            register = re.search(r"^\s*\.(locals|registers)\s+(\d+)", method["text"], re.M)
            if not register:
                errors.append({"class": owner, "method": signature, "error": "missing register declaration"})
                continue
            local = int(register[2]) - (pwords if register[1] == "registers" else 0)
            total = local + pwords
            def reg(value):
                return int(value[1:]) + (local if value[0] == "p" else 0)
            def issue(line, message):
                errors.append({"class": owner, "method": signature, "line": line, "error": message})
            if local < 0 or total > 65535:
                issue("", "invalid register frame")
            previous_instruction = None
            for raw in method["text"].splitlines()[1:-1]:
                line = re.sub(r'"(?:\\.|[^"\\])*"', '""', raw).split("#", 1)[0].strip()
                if not line or line.startswith((".", ":")):
                    continue
                opcode = line.split()[0]
                # Only the operand prefix is examined; identifiers and literals are not registers.
                operands = line.split("},", 1)[0] if opcode.startswith("invoke-") else line.split(";->", 1)[0]
                operands = operands.split(", L", 1)[0]
                registers = re.findall(r"\b[vp]\d+\b", operands)
                if any(reg(r) < 0 or reg(r) >= total for r in registers):
                    issue(line, "G7 register outside declared frame")
                if "wide" in opcode or "long" in opcode or "double" in opcode:
                    wide_regs = []
                    if "wide" in opcode:
                        wide_regs = registers[:2] if opcode.startswith("move-wide") else registers[:1]
                    elif "-to-" in opcode:
                        source_type, destination_type = opcode.split("-to-")
                        if destination_type in {"long", "double"}: wide_regs += registers[:1]
                        if source_type in {"long", "double"}: wide_regs += registers[1:2]
                    elif opcode.startswith(("cmp-long", "cmpl-double", "cmpg-double")):
                        wide_regs = registers[1:3]
                    elif opcode.startswith(("shl-long", "shr-long", "ushr-long")):
                        wide_regs = registers[:1] if "/2addr" in opcode else registers[:2]
                    else:
                        wide_regs = registers
                    if any(reg(r) + 1 >= total for r in wide_regs):
                        issue(line, "wide operand exceeds frame")
                    counts["wideOperands"] += len(wide_regs)
                field = re.search(r"(L[^;]+;)->([^\s:]+):(\S+)", line)
                if field and opcode.startswith(("iget", "sget", "iput", "sput")):
                    boolean = field[3] == "Z"
                    if boolean:
                        counts["booleanFields"] += 1
                    if boolean != ("-boolean" in opcode):
                        issue(line, "G8 boolean field opcode/type mismatch")
                    target, field_name, field_type = field.groups()
                    declared = find_member(target, field_name + ":" + field_type)
                    if declared:
                        defining, flags = declared
                        flagset = set(flags.split())
                        if opcode.startswith(("sget", "sput")) != ("static" in flagset):
                            issue(line, "field static/instance mismatch")
                        same_package = defining.rsplit("/", 1)[0] == owner.rsplit("/", 1)[0]
                        if "private" in flagset and defining != owner:
                            issue(line, "private field accessed outside declaring class")
                        if not ({"public", "private", "protected"} & flagset) and not same_package:
                            issue(line, "package-private field accessed across package")
                        if "protected" in flagset and not same_package and not ancestor(owner, defining):
                            issue(line, "protected field caller is not a subclass")
                invocation = re.match(r"(invoke-[\w/-]+)\s+\{([^}]*)\},\s+(L[^;]+;|\[[^ ]+)->([^\s]+)", line)
                if invocation:
                    counts["invoke"] += 1
                    kind, supplied, target, member = invocation.groups()
                    args = types(member.split("(", 1)[1].split(")", 1)[0])
                    expected_types = ([] if kind.startswith("invoke-static") else [target]) + args
                    needed = words(expected_types)
                    if "/range" in kind:
                        bounds = re.fullmatch(r"([vp]\d+)\s*\.\.\s*([vp]\d+)", supplied.strip())
                        actual = list(range(reg(bounds[1]), reg(bounds[2]) + 1)) if bounds else []
                        if supplied.strip() and (not bounds or bounds[1][0] != bounds[2][0]):
                            issue(line, "invalid invoke-range register range")
                        if len(actual) > 255:
                            issue(line, "invoke-range word count exceeds 255")
                    else:
                        actual = [reg(r.strip()) for r in supplied.split(",") if r.strip()]
                        if len(actual) > 5 or any(r > 15 for r in actual):
                            issue(line, "35c invoke has >5 words or register >15")
                    if len(actual) != needed:
                        issue(line, "invoke argument word count differs from descriptor")
                    cursor = 0
                    for item in expected_types:
                        if item in {"J", "D"} and cursor + 1 < len(actual) and actual[cursor + 1] != actual[cursor] + 1:
                            issue(line, "wide invoke argument is not a consecutive pair")
                        cursor += 2 if item in {"J", "D"} else 1
                    if any(r < 0 or r >= total for r in actual):
                        issue(line, "invoke-range exceeds declared frame")
                    if target in collection:
                        declaration = find_member(target, member)
                        if declaration:
                            counts["localMembers"] += 1
                            defining, flags = declaration
                            flagset = set(flags.split())
                            if kind.startswith("invoke-static") != ("static" in flagset):
                                issue(line, "invoke static/instance mismatch")
                            if "private" in flagset and defining != owner:
                                issue(line, "private method called outside declaring class")
                            same_package = defining.rsplit("/", 1)[0] == owner.rsplit("/", 1)[0]
                            if not ({"public", "private", "protected"} & flagset) and not same_package:
                                issue(line, "package-private method called across package")
                            if "protected" in flagset and not same_package and not ancestor(owner, defining):
                                issue(line, "protected method caller is not a subclass")
                        else:
                            if kind.startswith(("invoke-static", "invoke-direct")):
                                issue(line, "static/direct member does not resolve in local class hierarchy")
                            unresolved.append({"class": owner, "target": target, "member": member,
                                               "reason": "may resolve in external ancestor; needs review"})
                if opcode.startswith("move-result"):
                    if previous_instruction is None or not previous_instruction.startswith(("invoke-", "filled-new-array")):
                        issue(line, "move-result is not adjacent to an invoke")
                    elif previous_instruction.startswith("invoke-"):
                        result_type = previous_instruction.rsplit(")", 1)[-1]
                        wanted = "move-result-wide" if result_type in {"J", "D"} else "move-result-object" if result_type.startswith(("L", "[")) else "move-result"
                        if result_type == "V" or opcode != wanted:
                            issue(line, "move-result kind differs from return descriptor")
                previous_instruction = line
    return {"errors": errors, "unresolvedInheritedMembers": unresolved, "counts": counts,
            "boundary": "G7 frame/range and G8 field type checks; invoke word slots, wide pairs, local method visibility and result kind. No complete dataflow/receiver-type/protected receiver/ART verification; reflection/JNI/platform ABI are outside these checks."}
