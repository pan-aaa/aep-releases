"""Complete offline evidence: all XML, resource values, DEX metadata and callers.

Run after audit_package.py. Inputs are read-only; output stays under evidence/.
No installation, device access or APK modification.
"""
from __future__ import annotations

import collections
import difflib
import importlib.util
import json
from pathlib import Path
import re
import struct
import zipfile
import xml.etree.ElementTree as ET

from audit_package import ROOT, OUT, TMP, digest, normalize_path, parse_dump, write_json


def uleb(data, pos):
    value = shift = 0
    while True:
        byte = data[pos]
        pos += 1
        value |= (byte & 127) << shift
        if byte < 128:
            return value, pos
        shift += 7


def dex_strings(data):
    count, start = struct.unpack_from("<II", data, 56)
    result = []
    for i in range(count):
        pos = struct.unpack_from("<I", data, start + i * 4)[0]
        _, pos = uleb(data, pos)
        end = data.index(0, pos)
        raw = data[pos:end].replace(b"\xc0\x80", b"\0")
        value = raw.decode("utf-8", "surrogatepass")
        result.append(value.encode("utf-16", "surrogatepass").decode("utf-16"))
    return result


def string_pool(data, pos):
    _, header_size, size, count, _, flags, start, _ = struct.unpack_from("<HH6I", data, pos)
    offsets = struct.unpack_from(f"<{count}I", data, pos + header_size)
    result = []
    for offset in offsets:
        p = pos + start + offset
        if flags & 256:
            def length8(p):
                x = data[p]
                return (((x & 127) << 8) | data[p + 1], p + 2) if x & 128 else (x, p + 1)
            _, p = length8(p)
            length, p = length8(p)
            value = data[p:p + length].decode("utf-8")
        else:
            length = struct.unpack_from("<H", data, p)[0]
            p += 2
            if length & 32768:
                length = ((length & 32767) << 16) | struct.unpack_from("<H", data, p)[0]
                p += 2
            value = data[p:p + length * 2].decode("utf-16-le")
        result.append(value)
    return result


def axml(data):
    """Canonical XML events; retain namespaces, typed attributes and node order.

    Omit line numbers/string-pool layout/raw-vs-typed string duplication only.
    """
    if len(data) < 4 or struct.unpack_from("<H", data)[0] != 3:
        root = ET.fromstring(data)
        def text_events(node):
            attrs = sorted((None, k, 3, v) for k, v in node.attrib.items())
            result = [["start", None, node.tag, attrs]]
            if node.text and node.text.strip():
                result.append(["text", node.text.strip()])
            for child in node:
                result.extend(text_events(child))
                if child.tail and child.tail.strip():
                    result.append(["text", child.tail.strip()])
            result.append(["end", None, node.tag])
            return result
        return text_events(root)
    pos = struct.unpack_from("<H", data, 2)[0]
    events = []
    strings = []
    def s(index):
        return None if index == 0xffffffff else strings[index]
    while pos < len(data):
        kind, header, size = struct.unpack_from("<HHI", data, pos)
        assert size >= 8 and pos + size <= len(data)
        if kind == 1:
            strings = string_pool(data, pos)
        elif kind == 0x102:
            ns, name, attr_start, attr_size, count, *_ = struct.unpack_from("<II6H", data, pos + 16)
            attrs = []
            for i in range(count):
                ans, aname, raw, _, _, typ, value = struct.unpack_from("<IIIHBBI", data, pos + 16 + attr_start + i * attr_size)
                attrs.append((s(ans), s(aname), typ, s(value) if typ == 3 else value))
            attrs.sort(key=lambda x: (x[0] or "", x[1]))
            events.append(["start", s(ns), s(name), attrs])
        elif kind == 0x103:
            ns, name = struct.unpack_from("<II", data, pos + 16)
            events.append(["end", s(ns), s(name)])
        elif kind == 0x104:
            index = struct.unpack_from("<I", data, pos + 16)[0]
            events.append(["text", s(index)])
        elif kind not in (0x100, 0x101, 0x180):
            raise ValueError(f"Unsupported XML chunk {kind:x}")
        pos += size
    return events


def xml_and_resources():
    with zipfile.ZipFile(ROOT / "input" / "original.apk") as a, zipfile.ZipFile(ROOT / "out" / "signed.apk") as b:
        za = {normalize_path(n): n for n in a.namelist() if not n.endswith("/")}
        zb = {normalize_path(n): n for n in b.namelist() if not n.endswith("/")}
        aliases = []
        for n in sorted(za.keys() - zb.keys()):
            parts = n.split("/")
            if parts[-1].startswith("$"):
                other = "/".join(parts[:-1] + ["ss_" + parts[-1][1:]])
                if other in zb and other not in za:
                    aliases.append({"stock": n, "enhanced": other})
        alias_map = {x["stock"]: x["enhanced"] for x in aliases}
        pairs = [(n, n) for n in sorted(za.keys() & zb.keys()) if n.endswith(".xml")]
        pairs += [(x["stock"], x["enhanced"]) for x in aliases]
        same = []
        changed = []
        for an, bn in pairs:
            av, bv = axml(a.read(za[an])), axml(b.read(zb[bn]))
            if av == bv:
                same.append({"stock": an, "enhanced": bn})
            else:
                changed.append({"stock": an, "enhanced": bn, "before": av, "after": bv})
        new_xml = {n: axml(b.read(zb[n])) for n in sorted(zb.keys() - za.keys())
                   if n.endswith(".xml") and n not in alias_map.values()}
        png_changes = []
        for n in sorted(za.keys() & zb.keys()):
            if n.endswith(".png") and a.read(za[n]) != b.read(zb[n]):
                png_changes.append(n)
        write_json("xml-semantic-diff.json", {"comparison": "Binary XML event canonicalization: names, namespaces, typed attribute values and order; ignore source line/string pool packing.",
            "common_and_aliased_xml_compared": len(pairs), "identical_xml_count": len(same),
            "renamed_resource_paths": aliases, "changed_xml": changed, "added_xml": new_xml,
            "changed_existing_png": png_changes})
        def path_alias(value):
            match = re.search(r'"(res/[^\"]+)"', value)
            if match:
                n = normalize_path(match.group(1))
                value = value.replace(match.group(1), alias_map.get(n, n))
            return value
        def resource_values(tag):
            records = {}
            specs = {}
            config = ""
            lines = [x.strip() for x in (OUT / f"{tag}-resources.txt").read_text(encoding="utf-8").splitlines() if x.strip()]
            i = 0
            while i < len(lines):
                line = lines[i]
                spec = re.match(r"spec resource (0x[0-9a-f]+) (\S+): flags=(\S+)", line)
                if spec:
                    specs[spec[1]] = {"name": spec[2], "flags": spec[3]}
                if line.startswith("config "):
                    config = line[7:-1]
                match = re.match(r"resource (0x[0-9a-f]+) (\S+): (.*)", line)
                if match:
                    values = [re.sub(r" \(PUBLIC\)$", "", match[3])]
                    # For string values, numeric d is a pool offset, not semantic data.
                    if values[0].startswith("t=0x03 "):
                        values[0] = "string"
                    j = i + 1
                    while j < len(lines) and not re.match(r"(?:resource |config |type |spec resource )", lines[j]):
                        values.append(path_alias(lines[j]))
                        j += 1
                    records[match[1] + "|" + config] = {"name": match[2], "values": values}
                    i = j - 1
                i += 1
            return specs, records
        sa, va = resource_values("stock")
        sb, vb = resource_values("enhanced")
        value_changes = [{"key": k, "stock": va[k], "enhanced": vb[k]}
                         for k in sorted(va.keys() & vb.keys()) if va[k]["values"] != vb[k]["values"]]
        renamed = [{"id": k, "stock": sa[k]["name"], "enhanced": sb[k]["name"]}
                   for k in sorted(sa.keys() & sb.keys()) if sa[k]["name"] != sb[k]["name"]]
        write_json("resource-semantic-diff.json", {"stock_resource_ids": len(sa), "enhanced_resource_ids": len(sb),
            "stock_configured_values": len(va), "enhanced_configured_values": len(vb),
            "added_ids": {k: sb[k] for k in sorted(sb.keys() - sa.keys())},
            "removed_ids": {k: sa[k] for k in sorted(sa.keys() - sb.keys())},
            "renamed_ids": renamed, "changed_values": value_changes,
            "added_configured_values": {k: vb[k] for k in sorted(vb.keys() - va.keys())},
            "removed_configured_values": {k: va[k] for k in sorted(va.keys() - vb.keys())},
            "flags_changed_count": sum(sa[k]["flags"] != sb[k]["flags"] for k in sa.keys() & sb.keys()),
            "normalization": "ID+configuration keyed. Ignore PUBLIC markers and string pool offsets; correlate $->ss_ file renames and -vNN build qualifier changes only. Names separately reported."})
    return {"xml_compared": len(pairs), "xml_changed": len(changed), "added_xml": len(new_xml),
            "renamed_paths": len(aliases), "resource_value_changes": len(value_changes), "added_resource_ids": len(sb.keys() - sa.keys())}


def dex_evidence():
    stock, enhanced = parse_dump("stock"), parse_dump("enh")
    changes = json.loads((OUT / "method-diff.json").read_text(encoding="utf-8"))
    added = {r["class"] for r in changes["added_classes"]}
    landing = added | {r["class"] for r in changes["changes"]}
    selected = collections.defaultdict(set)
    for r in changes["changes"]:
        selected[r["class"]].add(r["method"])
    for c in added:
        selected[c].update(enhanced[c]["methods"])
    dex_string_maps = {}
    with zipfile.ZipFile(ROOT / "out" / "signed.apk") as archive:
        for n in ("classes.dex", "classes2.dex", "classes3.dex"):
            dex_string_maps[n] = dex_strings(archive.read(n))
    def fixed_code(method, dex):
        lines = []
        for line in method["raw"].splitlines():
            if not re.search(r"\|[0-9a-f]+:", line):
                continue
            string_idx = re.search(r"// string@([0-9a-f]+)", line)
            code = line.split("|", 1)[1]
            if string_idx:
                value = dex_string_maps[dex][int(string_idx[1], 16)]
                code = re.sub(r'".*"(?= // string@)', lambda _: json.dumps(value, ensure_ascii=False), code)
            lines.append(re.sub(r"// (method|field|string|type)@[0-9a-f]+", "// REF", code).strip())
        return lines
    directory = OUT / "methods"
    directory.mkdir(exist_ok=True)
    for c in sorted(selected):
        text = ["# " + c, "", "仅列新增类的全部方法或既有类发生变化的方法；偏移为方法内 DEX code-unit 偏移。", ""]
        for key in sorted(selected[c]):
            if key in enhanced[c]["methods"]:
                text += ["## " + key, "", "```text", *fixed_code(enhanced[c]["methods"][key], enhanced[c]["dex"]), "```", ""]
        (directory / (c.split("/")[-1][:-1] + ".md")).write_text("\n".join(text), encoding="utf-8")
    callers = collections.defaultdict(list)
    for c, record in enhanced.items():
        for key, method in record["methods"].items():
            for code in method["code"]:
                for target in landing:
                    if target + ";." in code:  # descriptor already includes ';'; real syntax is ';.'
                        pass
                match = re.search(r"(L[^ ;]+;)\.([^ ]+)", code)
                if match and match[1] in landing:
                    callers[match[1]].append({"caller_class": c, "caller_method": key, "instruction": code})
    write_json("landing-callers.json", dict(sorted(callers.items())))
    # Metadata beyond instruction bodies: all class headers, fields (including access/value),
    # method declarations, register counts and exception handlers. Debug positions omitted.
    def metadata(tag):
        result = {}
        for p in sorted(TMP.glob(f"{tag}-classes*.dexdump.txt")):
            data = p.read_text(encoding="utf-8", errors="replace")
            starts = list(re.finditer(r"^  Class descriptor  : '([^']+)'", data, re.M))
            for i, match in enumerate(starts):
                block = data[match.start():starts[i + 1].start() if i + 1 < len(starts) else len(data)]
                header = re.split(r"  Static fields", block)[0]
                fields = re.split(r"  Direct methods", block)[0].split("  Static fields", 1)[-1]
                fields = re.sub(r"^    #\d+.*$", "", fields, flags=re.M)
                methods = {}
                for member in re.finditer(r"^      name          : '([^']+)'\n      type          : '(\([^']+)'", block, re.M):
                    end = re.search(r"^    #\d+|^  (?:Virtual methods|source_file_idx|Class #)", block[member.end():], re.M)
                    seg = block[member.start():member.end() + end.start() if end else len(block)]
                    access = re.search(r"^      access.*$", seg, re.M)
                    catches = re.search(r"      catches.*?(?=      positions|\Z)", seg, re.S)
                    registers = re.search(r"      registers.*?      insns size.*$", seg, re.M | re.S)
                    methods[member[1] + member[2]] = [access[0] if access else "", re.sub(r"\s+", " ", catches[0]) if catches else "",
                        re.sub(r"\s+", " ", registers[0].split("\n", 4)[0:4].__str__()) if registers else ""]
                result[match[1]] = {"header": "\n".join(x.strip() for x in header.splitlines() if x.strip()),
                    "fields": "\n".join(x.strip() for x in fields.splitlines() if x.strip()), "methods": methods}
        return result
    ma, mb = metadata("stock"), metadata("enh")
    meta_changes = []
    for c in sorted(ma.keys() & mb.keys()):
        diff = {k: {"stock": ma[c][k], "enhanced": mb[c][k]} for k in ("header", "fields") if ma[c][k] != mb[c][k]}
        method_meta = {k: {"stock": ma[c]["methods"].get(k), "enhanced": mb[c]["methods"].get(k)}
            for k in ma[c]["methods"].keys() | mb[c]["methods"].keys() if ma[c]["methods"].get(k) != mb[c]["methods"].get(k)}
        if method_meta:
            diff["methods"] = method_meta
        if diff:
            meta_changes.append({"class": c, "changes": diff})
    write_json("dex-metadata-diff.json", {"stock_classes": len(ma), "enhanced_classes": len(mb), "changes": meta_changes,
        "note": "Instruction diff is separate. This checks declaration/access, registers and catches; not an annotation or verifier proof."})
    return {"selected_classes": len(selected), "selected_methods": sum(len(v) for v in selected.values()), "metadata_changed_classes": len(meta_changes)}


def identity():
    skill = Path.home() / ".agents/skills/app-enhance/scripts/aep.py"
    import sys
    sys.path.insert(0, str(skill.parent))
    spec = importlib.util.spec_from_file_location("official_aep", skill)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    aep = next((ROOT / "out").glob("*V2.0.0*.aep"))
    import tempfile
    with tempfile.TemporaryDirectory() as td:
        parsed = module.parse_package(aep, module.Crypto(Path(td)))
    header = json.loads(parsed["header"])
    write_json("authenticated-header.json", header)
    inputs = []
    for p in (aep, ROOT / "input" / "original.apk", ROOT / "out" / "signed.apk"):
        inputs.append({"path": str(p.relative_to(ROOT)), "size": p.stat().st_size, "sha256": module.sha256(p)})
    write_json("identity.json", {"inputs": inputs, "header_authenticated_by_official_parser": True,
        "scope": "EP32 stock input/original.apk vs final signed APK out/signed.apk + AEP in out/; EP40 and seam model not enhancement evidence."})
    return inputs


def main():
    result = {"identity": identity(), "resources": xml_and_resources(), "dex": dex_evidence()}
    write_json("completion-summary.json", result)
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
