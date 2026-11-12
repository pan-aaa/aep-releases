"""Read existing evidence only; all writes are confined to this report directory."""
from pathlib import Path
import collections
import datetime as dt
import hashlib
import json
import re
import shutil
import sys

ROOT = Path("E:/muwindown/HozonMultiWindow-app-enhance")
OUT = Path(__file__).resolve().parent
EVIDENCE = ROOT / ".work/car1-coldstart-2203-20261112"
R2 = ROOT / "patches/selected-observation-lifecycle-candidate-20261112-r2"
JAVA = Path("target/java/com/hozonauto/netahome/dockcard/media")
NAMES = ["SelectedObservationOwner.java", "SourceRuntime.java", "SourceAvailability.java",
         "SourceCatalog.java", "SourceDiscovery.java", "SourceDirectory.java",
         "PlaybackSourceFollower.java", "BrowserSession.java", "SelectionGuard.java",
         "StrictAppSelectionOwner.java", "OfflineMusicDiagnostics.java"]

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def write_json(p, data):
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

def snap(p, label):
    dest = OUT / "inputs" / label
    dest.parent.mkdir(parents=True, exist_ok=True)
    if dest.exists():
        if sha(dest) != sha(p):
            raise RuntimeError(f"Input changed after snapshot: {p}")
    else:
        shutil.copyfile(p, dest)
    return {"source": str(p), "snapshot": str(dest.relative_to(OUT)).replace("\\", "/"),
            "bytes": p.stat().st_size, "sha256": sha(dest)}

def collect():
    manifest_path = OUT / "INPUTS.json"
    old = json.loads(manifest_path.read_text(encoding="utf-8")) if manifest_path.exists() else []
    records = {r["snapshot"]: r for r in old}
    pairs = []
    for p in sorted(EVIDENCE.rglob("*")):
        if p.is_file() and p.suffix.lower() in {".txt", ".log", ".json", ".png", ".jpg"}:
            pairs.append((p, "car1/" + p.relative_to(EVIDENCE).as_posix()))
    for name in NAMES:
        p = ROOT / JAVA / ("sources/" if name != "OfflineMusicDiagnostics.java" else "") / name
        if p.exists():
            pairs.append((p, "current/" + name))
        matches = list((R2 / "candidate/project" / JAVA).rglob(name))
        for candidate in matches:
            pairs.append((candidate, "r2/" + candidate.relative_to(R2 / "candidate/project").as_posix()))
    for name in ["REPORT.md", "INTEGRATION.json", "MANIFEST.json", "SEAL.json", "SEAL-VERIFY.json", "CHANGES.json"]:
        p = R2 / name
        if p.exists(): pairs.append((p, "r2/" + name))
    for relative in ["out/multiwindow-05.33.33-20261112-162212652.json", "out/multiwindow-05.33.33-20261112-162212652.aep.json", "docs/media-v221-v214-comparison.md", "docs/app-enhance-work-log.md", "patches/neta-selected-observation-research-20261112/REPORT.md"]:
        p = ROOT / relative
        if p.exists(): pairs.append((p, "provenance/" + relative))
    for relative in ["patches/car1-coldstart-root-20261112/RECEIPT.json", "patches/car1-coldstart-root-20261112/REPORT.md"]:
        p=ROOT/relative
        if p.exists(): pairs.append((p,"provenance/"+relative))
    for p, label in pairs:
        record = snap(p, label)
        records[record["snapshot"]] = record
    write_json(manifest_path, sorted(records.values(), key=lambda r: r["snapshot"]))
    print(json.dumps({"snapshots": len(records), "bytes": sum(r["bytes"] for r in records.values())}))

def parse(path):
    rows = []
    for line_no, line in enumerate(path.read_text(encoding="utf-8-sig", errors="replace").splitlines(), 1):
        if "music_diag" not in line and "lyric_health" not in line: continue
        fields = dict(re.findall(r"(?:^|\s)([a-zA-Z_]+)=([^\s|]+)", line))
        stamp = re.search(r"\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3}", line)
        fields.update({"line": line_no, "envelope": stamp.group() if stamp else "", "raw": line})
        if "wall_ms" in fields:
            fields["observed_cst"] = dt.datetime.fromtimestamp(int(fields["wall_ms"]) / 1000, dt.timezone(dt.timedelta(hours=8))).isoformat(timespec="milliseconds")
        rows.append(fields)
    return rows

def analyze():
    sources = {
        "raw-events": OUT / "inputs/car1/raw-2230/lyrics/lyric-events-0.log",
        "raw-health": OUT / "inputs/car1/raw-2230/lyrics/lyric-health-0.log",
        "same-events": OUT / "inputs/car1/same-window/events.log",
        "same-health": OUT / "inputs/car1/same-window/health.log",
    }
    summary = {}
    snippets = []
    for name, path in sources.items():
        rows = parse(path)
        car = [r for r in rows if r.get("process") == "12047-98107504816"]
        selected = [r for r in car if r.get("source") == "app:io.neta.music"]
        identities = [r for r in selected if r.get("stage") == "selected_observation" and r.get("reason") == "identity"]
        near = [r for r in selected if "2026-11-12 21:55" <= r["envelope"] <= "2026-11-12 22:48"]
        summary[name] = {
            "physical_rows": len(rows), "process_rows": len(car), "selected_rows": len(selected),
            "first_process": car[0] if car else None, "last_process": car[-1] if car else None,
            "first_selected": selected[0] if selected else None, "last_selected": selected[-1] if selected else None,
            "identity_rows": len(identities), "first_identity": identities[0] if identities else None,
            "last_identity": identities[-1] if identities else None,
            "stage_reason_counts": dict(collections.Counter(r.get("stage", "?") + "/" + r.get("reason", "?") for r in selected)),
            "process_ids": dict(collections.Counter(r.get("process", "?") for r in rows)),
            "selected_identity_tuples": dict(collections.Counter("/".join(r.get(k, "-") for k in ["selection", "connection", "request", "desktop_epoch", "card_epoch", "observation_epoch", "observed_track_epoch", "intent_origin"]) for r in near)),
            "nul_bytes": path.read_bytes().count(b"\x00"),
            "selection12_first": next((r for r in selected if r.get("selection")=="12"), None),
            "selection12_first_identity": next((r for r in identities if r.get("selection")=="12"), None),
            "nearby_rows": len(near),
        }
        write_json(OUT / "analysis" / (name + "-selected.json"), selected)
        for r in near:
            snippets.append(f"{name}:{r['line']} | {r['raw']}\n")
    write_json(OUT / "analysis/log-summary.json", summary)
    (OUT / "analysis/retained-window-lines.txt").write_text("".join(snippets), encoding="utf-8")
    comparisons = []
    for name in NAMES:
        cur = OUT / "inputs/current" / name
        matches = list((OUT / "inputs/r2/target").rglob(name)) if (OUT / "inputs/r2/target").exists() else []
        comparisons.append({"name": name, "current_sha256": sha(cur) if cur.exists() else None,
                            "r2": [{"path": str(p.relative_to(OUT)), "sha256": sha(p), "equal": cur.exists() and sha(cur) == sha(p)} for p in matches]})
    write_json(OUT / "analysis/source-comparison.json", comparisons)
    for name, data in summary.items():
        print(name, json.dumps({k: data[k] for k in ["physical_rows", "process_rows", "identity_rows", "stage_reason_counts"]}, ensure_ascii=False))
        for key in ["first_process", "first_identity", "last_identity"]:
            r = data[key]
            print(key, r["line"] if r else None, r["envelope"] if r else None, r.get("mono_ms") if r else None, r.get("count") if r else None)

def follow():
    p=OUT/"inputs/car1/f10-music-follow.txt"
    rows=[]
    for n,line in enumerate(p.read_text(encoding="utf-8-sig",errors="replace").splitlines(),1):
        m=re.search(r"\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\.\d{3} \| music_follow \| ",line)
        if not m: continue
        fields=dict(re.findall(r"(?:^|\s)([a-zA-Z_]+)=([^\s|]+)",line[m.end():]))
        fields.update(line=n, envelope=m.group()[:23], original_prefix=line[:m.start()],raw=line)
        rows.append(fields)
    write_json(OUT/"analysis/f10-rows.json",rows)
    selected=[r for r in rows if r.get("pid")=="12047" and r["envelope"]>="2026-11-12 22:02"]
    report={"rows":len(rows),"since2202":len(selected),"first":rows[0] if rows else None,"last":rows[-1] if rows else None,
            "reasons_since2202":dict(collections.Counter(r.get("reason") for r in selected)),
            "source_ids":dict(collections.Counter(r.get("source") for r in selected)),
            "selections":dict(collections.Counter(r.get("selection")+"/"+r.get("connection") for r in selected)),
            "five_minute":{}}
    for r in selected:
        minute=r["envelope"][:14]+f"{int(r['envelope'][14:16])//5*5:02d}"
        report["five_minute"].setdefault(minute,collections.Counter())[r.get("reason")]+=1
    write_json(OUT/"analysis/f10-summary.json",report)
    for key in ["rows","since2202","reasons_since2202","source_ids","selections","five_minute"]: print(key,report[key])
    for r in selected:
        if r.get("reason") not in {"4","9"} or "2026-11-12 22:53"<=r["envelope"]<"2026-11-12 22:56":
            print(r["line"],r["raw"])

def seal():
    paths = [p for p in sorted(OUT.rglob("*")) if p.is_file() and p.name not in {"SEAL.json", "SEAL-VERIFY.json"}]
    write_json(OUT / "SEAL.json", [{"path": p.relative_to(OUT).as_posix(), "bytes": p.stat().st_size, "sha256": sha(p)} for p in paths])
    verify()

def verify():
    records = json.loads((OUT / "SEAL.json").read_text(encoding="utf-8"))
    failures = []
    for r in records:
        p = OUT / r["path"]
        if not p.is_file() or p.stat().st_size != r["bytes"] or sha(p) != r["sha256"]:
            failures.append(r["path"])
    for r in json.loads((OUT / "INPUTS.json").read_text(encoding="utf-8")):
        p = OUT / r["snapshot"]
        if not p.is_file() or sha(p) != r["sha256"]: failures.append(r["snapshot"])
    external_path = OUT / "RAW-MEDIA-REFERENCES.json"
    if external_path.exists():
        for r in json.loads(external_path.read_text(encoding="utf-8")):
            p = Path(r["source"])
            if not p.is_file() or sha(p) != r["sha256"]: failures.append("external:" + r["source"])
    expected = {r["path"] for r in records}
    actual = {p.relative_to(OUT).as_posix() for p in OUT.rglob("*")
              if p.is_file() and p.name not in {"SEAL.json", "SEAL-VERIFY.json"}}
    failures.extend("unexpected:" + p for p in sorted(actual - expected))
    result = {"checked_files": len(records), "seal_sha256": sha(OUT / "SEAL.json"), "failures": failures,
              "verified_at": dt.datetime.now(dt.timezone(dt.timedelta(hours=8))).isoformat()}
    write_json(OUT / "SEAL-VERIFY.json", result)
    print(json.dumps(result))
    if failures: raise SystemExit(1)

if __name__ == "__main__":
    {"collect": collect, "analyze": analyze, "follow":follow,"seal": seal, "verify": verify}[sys.argv[1]]()
