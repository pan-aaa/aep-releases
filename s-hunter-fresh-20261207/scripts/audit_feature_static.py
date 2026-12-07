"""Whole-target structural comparison against the OEM tree. Not behavioral tests."""
import hashlib
import argparse
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
REFERENCE = ROOT / "reference/decoded"
TARGET = ROOT / "target/decoded"
OUT = ROOT / "evidence/implementation-20261208"


def sha(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest().upper()


def inventory(root):
    return {p.relative_to(root).as_posix(): sha(p) for p in sorted(root.rglob("*")) if p.is_file()}


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--generated-manifest", required=True)
    parser.add_argument("--output-dir")
    args = parser.parse_args()
    if args.output_dir:
        OUT = Path(args.output_dir).resolve()
        if not OUT.is_relative_to(ROOT / ".work"):
            raise RuntimeError("output outside task staging")
    OUT.mkdir(parents=True, exist_ok=True)
    reference, target = inventory(REFERENCE), inventory(TARGET)
    changed = [p for p in reference if p in target and reference[p] != target[p]]
    added = sorted(set(target) - set(reference))
    removed = sorted(set(reference) - set(target))
    expected = sorted(["smali/com/hozonauto/adas/DrivingStatusHelper.smali",
        "smali/com/hozonauto/adas/view/AdasNnpView.smali", "res/layout/activity_main.xml",
        "res/layout/dock_card_media_play_panel.xml"])
    if sorted(changed) != expected or removed:
        raise RuntimeError("unexpected OEM changes/removals")
    generated = json.loads(Path(args.generated_manifest).read_text())
    if sorted("target/decoded/" + p for p in added) != sorted(p.replace("\\", "/") for p in generated):
        raise RuntimeError("unexpected added target files")
    for path, digest in generated.items():
        if sha(ROOT / path) != digest:
            raise RuntimeError("generated smali hash mismatch")
    marker = (b"\r\n    # Fresh display naming: raw input, before OEM normalization.\r\n"
        b"    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->onNnpRaw(I)V\r\n")
    rel = "smali/com/hozonauto/adas/DrivingStatusHelper.smali"
    data = (TARGET / rel).read_bytes()
    if data.count(marker) != 1 or data.replace(marker, b"", 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("producer delta exceeds one insertion")
    rel = "smali/com/hozonauto/adas/view/AdasNnpView.smali"
    old = b"    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V"
    new = b"    invoke-static {v0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->applyIndicator(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V"
    data = (TARGET / rel).read_bytes()
    if data.count(new) != 1 or data.replace(new, old, 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("indicator delta exceeds one substitution")
    rel = "res/layout/activity_main.xml"
    data = (TARGET / rel).read_bytes()
    button = [line for line in data.splitlines(keepends=True) if b'SrNaming$NamingButton' in line]
    if len(button) != 1 or data.replace(button[0], b"", 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("layout changes exceed one view")
    rel = "res/layout/dock_card_media_play_panel.xml"
    data = (TARGET / rel).read_bytes()
    manager = [line for line in data.splitlines(keepends=True) if b'MusicDirectory$ManageButton' in line]
    if len(manager) != 1 or data.replace(manager[0], b"", 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("music panel changes exceed one management view")
    ET.parse(TARGET / rel)
    rel = "res/layout/activity_main.xml"
    document = ET.parse(TARGET / rel)
    if len([node for node in document.iter() if node.attrib.get("class", "").endswith("$NamingButton")]) != 1:
        raise RuntimeError("missing naming view")
    descriptors, duplicates = {}, []
    for path in TARGET.glob("smali*/**/*.smali"):
        match = re.search(r"^\.class .* (L[^;]+;)$", path.read_text(encoding="utf-8"), re.M)
        if match:
            descriptor = match.group(1)
            if descriptor in descriptors:
                duplicates.append(descriptor)
            descriptors[descriptor] = path.relative_to(TARGET).as_posix()
    own_duplicates = [name for name in duplicates if name.startswith("Lcom/hozonauto/multiwindow/fresh/")]
    if own_duplicates:
        raise RuntimeError("duplicate generated class descriptors")
    own = TARGET / "smali_classes4/com/hozonauto/multiwindow/fresh"
    naming = (own / "SrNaming.smali").read_text(encoding="utf-8")
    button_class = (own / "SrNaming$NamingButton.smali").read_text(encoding="utf-8")
    for signature in [".method public static onNnpRaw(I)V",
                      ".method public static declared-synchronized applyIndicator(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V"]:
        if signature not in naming:
            raise RuntimeError("missing host target descriptor: " + signature)
    indicator_method = naming.split(".method public static declared-synchronized applyIndicator(", 1)[1].split(".end method", 1)[0]
    if "monitor-enter" not in indicator_method or "monitor-exit" not in indicator_method:
        raise RuntimeError("synchronized Java method lost DEX monitor implementation")
    if ".method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V" not in button_class:
        raise RuntimeError("XML inflation constructor missing")
    manager_class = (own / "MusicDirectory$ManageButton.smali").read_text(encoding="utf-8")
    if ".method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V" not in manager_class:
        raise RuntimeError("music management XML constructor missing")
    for layout in ["dock_card_item_media.xml", "dock_card_item_media_big.xml"]:
        if '@layout/dock_card_media_play_panel' not in (TARGET / "res/layout" / layout).read_text():
            raise RuntimeError("music entry absent from actual host layout")
    report = {"kind": "static structural audit, not behavioral verification", "exit": 0,
        "referenceFiles": len(reference), "targetFiles": len(target), "changed": changed,
        "added": added, "removed": removed, "duplicateOwnClasses": own_duplicates,
        "baselineDuplicateClassCount": len(duplicates), "classCount": len(descriptors),
        "exactHostDelta": True, "exactLayoutDelta": True, "xmlInflationConstructor": True,
        "generatedMatchesJavaPipeline": True, "manifestUnchanged": reference["AndroidManifest.xml"] == target["AndroidManifest.xml"],
        "changedPins": {p: {"before": reference[p], "after": target[p]} for p in changed},
        "dynamicScenariosExecuted": False, "unitTestsExecuted": False}
    (OUT / "target-tree.json").write_text(json.dumps(target, indent=2) + "\n", encoding="utf-8")
    (OUT / "reference-tree.json").write_text(json.dumps(reference, indent=2) + "\n", encoding="utf-8")
    (OUT / "static-audit.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: report[k] for k in ["exit", "referenceFiles", "targetFiles", "classCount", "changed", "removed"]}))
