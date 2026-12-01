"""Offline EP32 stock/enhanced audit; never mutates input APK/AEP.

Run from repository root with Python 3. Expects the authenticated/decrypted
payload and the six dexdump -d outputs in .aep-verify/. Uses only stdlib.
"""
from __future__ import annotations

import difflib
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent / "evidence"
TMP = ROOT / ".aep-verify"
SDK = Path.home() / "AppData/Local/Android/Sdk/build-tools/36.1.0"


def write_json(name, obj):
    (OUT / name).write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def digest(data):
    return hashlib.sha256(data).hexdigest()


def parse_dump(tag):
    classes = {}
    for path in sorted(TMP.glob(f"{tag}-classes*.dexdump.txt")):
        data = path.read_text(encoding="utf-8", errors="replace")
        starts = list(re.finditer(r"^  Class descriptor  : '([^']+)'", data, re.M))
        for i, match in enumerate(starts):
            end = starts[i + 1].start() if i + 1 < len(starts) else len(data)
            block = data[match.start():end]
            methods = {}
            fields = {}
            members = list(re.finditer(r"^      name          : '([^']+)'\n      type          : '([^']+)'", block, re.M))
            for j, member in enumerate(members):
                seg = block[member.start():members[j + 1].start() if j + 1 < len(members) else len(block)]
                key = member.group(1) + member.group(2)
                size = re.search(r"^      insns size    : (\d+) 16-bit", seg, re.M)
                if not size:
                    if "(" not in member.group(2):
                        fields[key] = member.group(2)
                    continue
                instructions = []
                for line in seg.splitlines():
                    if re.search(r"\|[0-9a-f]+:", line):
                        instruction = re.sub(r"// (method|field|string|type)@[0-9a-f]+", "// REF", line.split("|", 1)[1])
                        instructions.append(instruction.strip())
                # Absolute file addresses and pool indices do not describe behavior.
                normalized = [re.sub(r"^[0-9a-f]+:\s*", "", x) for x in instructions]
                methods[key] = {"size": int(size.group(1)), "hash": digest("\n".join(normalized).encode()),
                                "code": instructions, "raw": seg}
            classes[match.group(1)] = {"dex": path.name.replace(f"{tag}-", "").replace(".dexdump.txt", ".dex"),
                                        "methods": methods, "fields": fields}
    assert len(classes) > 10000, f"Incomplete {tag} class parse: {len(classes)}"
    return classes


def audit_methods():
    stock, enhanced = parse_dump("stock"), parse_dump("enh")
    added = sorted(enhanced.keys() - stock.keys())
    removed = sorted(stock.keys() - enhanced.keys())
    changes = []
    texts = []
    diffs = []
    landing = set(added)
    for cls in sorted(stock.keys() & enhanced.keys()):
        sm, em = stock[cls]["methods"], enhanced[cls]["methods"]
        for key in sorted(sm.keys() | em.keys()):
            before, after = sm.get(key), em.get(key)
            if before and after and before["hash"] == after["hash"]:
                continue
            changes.append({"class": cls, "method": key, "dex": enhanced[cls]["dex"],
                            "kind": "added" if before is None else "removed" if after is None else "changed",
                            "stock_code_units": before["size"] if before else None,
                            "enhanced_code_units": after["size"] if after else None})
            landing.add(cls)
            title = cls + "->" + key
            diffs.append("\n".join(difflib.unified_diff(before["code"] if before else [], after["code"] if after else [],
                                                       fromfile="stock " + title, tofile="enhanced " + title, lineterm="")))
    for cls in sorted(landing):
        record = enhanced[cls]
        for key, method in record["methods"].items():
            texts.append("\n## " + cls + "->" + key + " [" + record["dex"] + "]\n" + "\n".join(method["code"]))
    field_changes = []
    for cls in sorted(landing & stock.keys()):
        sf, ef = stock[cls]["fields"], enhanced[cls]["fields"]
        if sf != ef:
            field_changes.append({"class": cls, "added": sorted(ef.keys() - sf.keys()), "removed": sorted(sf.keys() - ef.keys())})
    result = {"stock_class_count": len(stock), "enhanced_class_count": len(enhanced),
              "added_classes": [{"class": c, "dex": enhanced[c]["dex"]} for c in added], "removed_classes": removed,
              "changed_existing_class_count": len({x["class"] for x in changes}),
              "changed_or_added_method_count_in_existing_classes": len(changes), "changes": changes,
              "field_changes": field_changes,
              "added_class_methods": {c: list(enhanced[c]["methods"]) for c in added},
              "normalization": "All 3 DEX; compare symbolic instructions; omit pool indices, absolute addresses and debug positions. Branch offsets/registers/literals remain. Not a runtime verifier."}
    write_json("method-diff.json", result)
    (OUT / "changed-methods.diff").write_text("\n\n".join(diffs) + "\n", encoding="utf-8")
    (OUT / "landing-code.txt").write_text("\n".join(texts) + "\n", encoding="utf-8")
    return result


def normalize_path(path):
    parts = path.split("/")
    if parts[0] == "res" and len(parts) >= 3:
        parts[1] = re.sub(r"-v\d+(?=-|$)", "", parts[1])
    return "/".join(parts)


def audit_zip():
    import zipfile
    paths = [ROOT / "HozonMultiWindow-app-enhance/input/original.apk", TMP / "enhanced-payload.apk"]
    files = []
    for path in paths:
        with zipfile.ZipFile(path) as archive:
            files.append({x.filename: archive.read(x) for x in archive.infolist() if not x.is_dir()})
    a, b = files
    normalized_a = {normalize_path(n): n for n in a}
    normalized_b = {normalize_path(n): n for n in b}
    assert len(normalized_a) == len(a) and len(normalized_b) == len(b), "Resource path normalization collision"
    added = sorted(normalized_b.keys() - normalized_a.keys())
    removed = sorted(normalized_a.keys() - normalized_b.keys())
    same = []; changed = []
    for n in sorted(normalized_a.keys() & normalized_b.keys()):
        an, bn = normalized_a[n], normalized_b[n]
        (same if a[an] == b[bn] else changed).append(n)
    records = [{"normalized_path": n, "stock_path": normalized_a.get(n), "enhanced_path": normalized_b.get(n),
                "stock_size": len(a[normalized_a[n]]) if n in normalized_a else None,
                "enhanced_size": len(b[normalized_b[n]]) if n in normalized_b else None,
                "stock_sha256": digest(a[normalized_a[n]]) if n in normalized_a else None,
                "enhanced_sha256": digest(b[normalized_b[n]]) if n in normalized_b else None}
               for n in sorted(set(added + removed + changed))]
    write_json("zip-diff.json", {"stock_entries": len(a), "enhanced_entries": len(b),
               "raw_added": len(b.keys() - a.keys()), "raw_removed": len(a.keys() - b.keys()),
               "normalized_added": added, "normalized_removed": removed,
               "normalized_changed": changed, "normalized_identical_count": len(same), "records": records})
    native = "lib/arm64-v8a/libil2cpp.so"
    before, after = a[native], b[native]
    assert len(before) == len(after), "Native size change requires a different comparison"
    offsets = [i for i, (x, y) in enumerate(zip(before, after)) if x != y]
    groups = []
    for offset in offsets:
        if not groups or offset - groups[-1][-1] > 16:
            groups.append([offset])
        else:
            groups[-1].append(offset)
    patches = []
    for g in groups:
        start, end = (g[0] // 4) * 4, ((g[-1] // 4) + 1) * 4
        patches.append({"file_offset": hex(start), "end": hex(end), "changed_bytes": len(g),
                        "stock_hex": before[start:end].hex(), "enhanced_hex": after[start:end].hex()})
    write_json("native-diff.json", {"path": native, "size": len(before), "stock_sha256": digest(before),
                                  "enhanced_sha256": digest(after), "changed_bytes": len(offsets), "patch_groups": patches})
    for tag, payload in zip(["stock", "enhanced"], files):
        for name, value in payload.items():
            if name.startswith("res/") and normalize_path(name) in added + removed:
                # Added resources only: retain compact binary evidence by hash, not duplicate image files.
                pass
    return {"added": added, "removed": removed, "changed_count": len(changed), "native_changed_bytes": len(offsets), "native_groups": len(groups)}


def audit_aapt():
    output = {}
    for tag, apk in [("stock", ROOT / "HozonMultiWindow-app-enhance/input/original.apk"), ("enhanced", TMP / "enhanced-payload.apk")]:
        for name, args in [("manifest", ["dump", "xmltree", str(apk), "AndroidManifest.xml"]),
                           ("resources", ["dump", "--values", "resources", str(apk)]),
                           ("badging", ["dump", "badging", str(apk)])]:
            # aapt on Windows uses an ANSI path internally; feed repository-relative
            # paths so the Chinese workspace directory cannot corrupt the argument.
            args = [x if x not in (str(apk),) else str(apk.relative_to(ROOT)) for x in args]
            proc = subprocess.run([str(SDK / "aapt.exe"), *args], cwd=ROOT, capture_output=True, check=True)
            text = proc.stdout.decode("utf-8", errors="replace")
            (OUT / f"{tag}-{name}.txt").write_text(text, encoding="utf-8")
            output[tag + "-" + name] = text
    for name in ["manifest", "resources"]:
        (OUT / f"{name}.diff").write_text("\n".join(difflib.unified_diff(output["stock-" + name].splitlines(),
            output["enhanced-" + name].splitlines(), fromfile="stock", tofile="enhanced", lineterm="")) + "\n", encoding="utf-8")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    methods = audit_methods()
    inventory = audit_zip()
    audit_aapt()
    print(json.dumps({"class_counts": [methods["stock_class_count"], methods["enhanced_class_count"]],
                      "added_classes": len(methods["added_classes"]), "changed_existing_classes": methods["changed_existing_class_count"],
                      "method_changes": methods["changed_or_added_method_count_in_existing_classes"], "zip": inventory}, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
