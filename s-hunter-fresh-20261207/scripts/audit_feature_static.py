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
    parser.add_argument("--sr-batch")
    parser.add_argument("--ribbon-batch")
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
    sr_batch = None
    ribbon_leaves = set()
    if args.ribbon_batch:
        ribbon_batch = Path(args.ribbon_batch).resolve()
        if ribbon_batch != ROOT / ".work/ribbon-lcc-1210/implementation-r1/attempt2":
            raise RuntimeError("unreviewed ribbon batch")
        if sha(ribbon_batch / "manifest.json") != "C871FF2B8A9429F0ABE972430F5B875C6CDD56F5F9DBB9AD3133D0B4908BA99B":
            raise RuntimeError("ribbon baseline manifest pin mismatch")
        ribbon_leaves = {"smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali",
                         "smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali"}
        ribbon_methods = {
            ".method public inheritRibbonState(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V",
            ".method private static ribbonFinite(F)Z", ".method private ribbonPoly(F)F",
            ".method private static ribbonClamp5(F)F", ".method private ribbonDiag(I[F)V",
            ".method private ribbonChooseLane()V", ".method private ribbonDynamic()Z",
            ".method private ribbonStatic()Z", ".method private makeRibbonPoints()V",
            ".method public ribbonSnapshot(I)V"}
        ribbon_fields = {".field public ribbonFrame:J", ".field private ribbonC:[F",
                         ".field private ribbonLastZE:F", ".field private ribbonLastXE:F",
                         ".field private ribbonHold:I", ".field private ribbonStop:F",
                         ".field private ribbonHit:Z", ".field private ribbonSobHit:Z",
                         ".field private ribbonSobZE:F", ".field private ribbonSobXE:F"}
        hook = "    invoke-direct {p0}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->makeRibbonPoints()V\n\n"
        for relative in ribbon_leaves:
            original = (ribbon_batch / "before/target/decoded" / relative).read_text(encoding="utf-8")
            current = (TARGET / relative).read_text(encoding="utf-8")
            old_methods = {method.splitlines()[0]: method for method in re.findall(r"^\.method [^\n]+\n.*?^\.end method", original, re.M | re.S)}
            new_methods = {method.splitlines()[0]: method for method in re.findall(r"^\.method [^\n]+\n.*?^\.end method", current, re.M | re.S)}
            added_methods = set(new_methods) - set(old_methods)
            environment_host = relative.endswith("EnvironmentData.smali")
            if set(old_methods) - set(new_methods) or added_methods != (ribbon_methods if environment_host else set()):
                raise RuntimeError("ribbon method allowlist mismatch: " + relative)
            for signature, body in old_methods.items():
                actual = new_methods[signature]
                if environment_host and signature.startswith(".method public setEnvironmentData("):
                    if actual.count(hook) != 1:
                        raise RuntimeError("ribbon producer hook count")
                    actual = actual.replace(hook, "", 1)
                elif not environment_host and signature.startswith(".method public sendSRData("):
                    continue
                if actual != body:
                    raise RuntimeError("ribbon changed unrelated OEM method: " + signature)
            old_fields = set(re.findall(r"^\.field [^\n]+", original, re.M))
            new_fields = set(re.findall(r"^\.field [^\n]+", current, re.M))
            if old_fields - new_fields or new_fields - old_fields != (ribbon_fields if environment_host else set()):
                raise RuntimeError("ribbon field allowlist mismatch")
            restored = current
            for signature in added_methods:
                restored = restored.replace(new_methods[signature], "", 1)
            for field in new_fields - old_fields:
                restored = restored.replace(field, "", 1)
            for signature, body in old_methods.items():
                if new_methods[signature] != body:
                    restored = restored.replace(new_methods[signature], body, 1)
            if [line for line in restored.splitlines() if line.strip()] != [line for line in original.splitlines() if line.strip()]:
                raise RuntimeError("ribbon changed OEM content outside approved methods/fields")
            if not environment_host:
                sender = new_methods[".method public sendSRData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V"]
                for instruction in ["monitor-enter p0", "->inheritRibbonState(", "->setEnvironmentData(", "->ribbonSnapshot(I)V", '"ENVIRONMENT_DATA"', "->sendData2Unity("]:
                    if sender.count(instruction) != 1:
                        raise RuntimeError("ribbon snapshot/send invariant: " + instruction)
                if "if-nez v0, :cond_2" in sender or "if-nez p1, :cond_4" in sender:
                    raise RuntimeError("ribbon still reuses mutable frame objects")
    if args.sr_batch:
        sr_batch = Path(args.sr_batch).resolve()
        if sr_batch != ROOT / ".work/sr-buttons-1210/implementation-r1":
            raise RuntimeError("unreviewed SR audit batch")
        before_path = sr_batch / "target-before.json"
        if sha(before_path) != "4EF26954EF05E8C1DDD8AF8F0669F8DA21ED7AA2BC9530243DD5BE6F912AE1C0":
            raise RuntimeError("SR baseline target pin mismatch")
        before = {path.replace("\\", "/"): digest for path, digest in json.loads(
            before_path.read_text(encoding="utf-8")).items()}
        original_generated = json.loads((sr_batch / "generated-before.json").read_text(encoding="utf-8"))
        generated_leaves = {path.replace("\\", "/").removeprefix("target/decoded/") for path in original_generated}
        layout_leaves = {"res/layout/activity_main.xml", "res/layout/include_bottom_icon.xml"}
        for path, digest in before.items():
            if path not in generated_leaves | layout_leaves | ribbon_leaves and target.get(path) != digest:
                raise RuntimeError("unapproved baseline leaf change: " + path)
        expected = sorted(path for path in reference if path in before
                          and reference[path] != before[path] and path not in layout_leaves)
        expected += ["res/layout/include_bottom_icon.xml"]
        expected.sort()
    else:
        expected = sorted(["smali/com/hozonauto/adas/DrivingStatusHelper.smali",
            "smali/com/hozonauto/adas/view/AdasNnpView.smali", "res/layout/activity_main.xml",
            "res/layout/dock_card_media_play_panel.xml"])
    expected = sorted(set(expected) | ribbon_leaves)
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
    if sr_batch:
        if data != (REFERENCE / rel).read_bytes():
            raise RuntimeError("SR activity must exactly restore OEM layout")
        rel = "res/layout/include_bottom_icon.xml"
        data = (TARGET / rel).read_bytes()
        row = [line for line in data.splitlines(keepends=True) if b'com.hozonauto.multiwindow.fresh.SrButtonRow' in line]
        button = [line for line in data.splitlines(keepends=True) if b'SrNaming$NamingButton' in line]
        if len(row) != 2 or len(button) != 1:
            raise RuntimeError("SR requires exactly one internal row and one enhanced view")
        restored = data
        for line in row + button:
            restored = restored.replace(line, b"", 1)
        if restored != (REFERENCE / rel).read_bytes():
            raise RuntimeError("OEM bottom nodes/attributes changed")
    elif len(button) != 1 or data.replace(button[0], b"", 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("layout changes exceed one view")
    rel = "res/layout/dock_card_media_play_panel.xml"
    data = (TARGET / rel).read_bytes()
    manager = [line for line in data.splitlines(keepends=True) if b'MusicDirectory$ManageButton' in line]
    if len(manager) != 1 or data.replace(manager[0], b"", 1) != (REFERENCE / rel).read_bytes():
        raise RuntimeError("music panel changes exceed one management view")
    ET.parse(TARGET / rel)
    rel = "res/layout/include_bottom_icon.xml" if sr_batch else "res/layout/activity_main.xml"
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
        "generatedMatchesJavaPipeline": not bool(ribbon_leaves),
        "ribbonGeneratedTargetPending": bool(ribbon_leaves),
        "ribbonHostMethodAllowlist": sorted(ribbon_leaves),
        "manifestUnchanged": reference["AndroidManifest.xml"] == target["AndroidManifest.xml"],
        "changedPins": {p: {"before": reference[p], "after": target[p]} for p in changed},
        "dynamicScenariosExecuted": False, "unitTestsExecuted": False}
    (OUT / "target-tree.json").write_text(json.dumps(target, indent=2) + "\n", encoding="utf-8")
    (OUT / "reference-tree.json").write_text(json.dumps(reference, indent=2) + "\n", encoding="utf-8")
    (OUT / "static-audit.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: report[k] for k in ["exit", "referenceFiles", "targetFiles", "classCount", "changed", "removed"]}))
