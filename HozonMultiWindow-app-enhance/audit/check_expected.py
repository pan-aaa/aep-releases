# -*- coding: utf-8 -*-
"""Expected-manifest reconciliation for the EP32 rebuild (spec ep32-enhancement-rebuild).

Reads evidence/*.json produced by audit_package.py / complete_audit.py /
classify_artifacts.py and checks them against the expected change manifest:
  - F1-F7 ported from reference V1.3.1 (42 existing-class method changes + 5 new classes)
  - F10 unified rolling log (new: RoadTestLog class + ssLogGeom + wiring deltas)
  - native: ZERO changes (ticket 08 decision: no il2cpp patch this round)
  - resources: +13 IDs / 0 removed / 0 functional value changes
  - manifest: semantically identical (components/permissions/process) — line numbers
    and permission order are re-serialization noise, same as the V1.3.1 precedent
Prints a PASS/FAIL checklist. Exit code 0 only if every expectation holds.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

OUT = Path(__file__).resolve().parent / "evidence"
results = []


def check(name, ok, detail=""):
    results.append((name, ok, detail))


# ---------- method diff ----------
md = json.loads((OUT / "method-diff.json").read_text(encoding="utf-8"))
ref = json.loads((OUT / "ref-method-diff.json").read_text(encoding="utf-8"))

added = {x["class"]: x["dex"] for x in md["added_classes"]}
ref_added = {x["class"] for x in ref["added_classes"]}
expected_added = ref_added | {"Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;",
                              "Lcom/netamade/aep/RuntimeInjector;"}
check("added_classes == ref 5 + RoadTestLog + RuntimeInjector",
      set(added) == expected_added,
      f"got {sorted(added)}")
check("business added classes in classes2.dex, runtime in classes.dex",
      all(v == "classes2.dex" for k, v in added.items() if "roadtest" in k)
      and added.get("Lcom/netamade/aep/RuntimeInjector;") == "classes.dex",
      str(added))
check("removed_classes == 0", md["removed_classes"] == [], str(md["removed_classes"]))

# Existing-class method changes = ref 42 + ssLogGeom (F10) + BaseApplication.attachBaseContext (runtime entry)
env = "Lcom/hozonauto/sr/unity/data/EnvironmentData;"
base_app = "Lcom/hozonauto/commonbase/base/BaseApplication;"
got_keys = {(c["class"], c["method"]) for c in md["changes"]}
ref_keys = {(c["class"], c["method"]) for c in ref["changes"]}
check("existing-class method change set == ref 42 + ssLogGeom + attachBaseContext",
      got_keys == ref_keys | {(env, "ssLogGeom()V"), (base_app, "attachBaseContext(Landroid/content/Context;)V")},
      f"extra={sorted(got_keys - ref_keys)} missing={sorted(ref_keys - got_keys)}")

# EnvironmentData added methods (kind=added inside changes) = ref 11 + ssLogGeom
env_added = {c["method"] for c in md["changes"] if c["class"] == env and c["kind"] == "added"}
ref_env_added = {c["method"] for c in ref["changes"] if c["class"] == env and c["kind"] == "added"}
check("EnvironmentData added methods == ref 11 + ssLogGeom()V",
      env_added == ref_env_added | {"ssLogGeom()V"},
      f"extra={sorted(env_added - ref_env_added)} missing={sorted(ref_env_added - env_added)}")

rtl = set(md["added_class_methods"].get("Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;", []))
expected_rtl = {"<clinit>()V", "<init>()V", "ssLog(Ljava/lang/String;Ljava/lang/String;)V",
                "ssLogBroadcast(Ljava/lang/String;)V", "ssLogGate(Ljava/lang/String;)V",
                "ssLogIcons(Z)V", "ssLogNaming(I)V", "ssLogSR(Ljava/lang/String;J)V",
                "ssLogSwap(Z)V", "ssLogSwitch(Ljava/lang/String;Z)V", "ssLogSwitchInt(Ljava/lang/String;I)V"}
check("RoadTestLog methods == expected 11 (incl. generated <clinit>)", rtl == expected_rtl, f"got {sorted(rtl)}")

fc = {(x["class"], tuple(x["added"]), tuple(x["removed"])) for x in md["field_changes"]}
fc_ref = {(x["class"], tuple(x["added"]), tuple(x["removed"])) for x in ref["field_changes"]}
check("field_changes == reference (AdasNnpView +sInstance; EnvironmentData +21)", fc == fc_ref,
      f"got={fc} ref={fc_ref}")

# ---------- native ----------
nd = json.loads((OUT / "native-diff.json").read_text(encoding="utf-8"))
check("libil2cpp.so zero byte changes (native not patched this round)",
      nd["changed_bytes"] == 0 and nd["stock_sha256"] == nd["enhanced_sha256"],
      f"changed_bytes={nd['changed_bytes']}")

# ---------- resources ----------
rd = json.loads((OUT / "resource-semantic-diff.json").read_text(encoding="utf-8"))
added_ids = {k: v["name"].split(":")[-1].split("/")[-1] for k, v in rd["added_ids"].items()}
expected_names = {f"adas_icon_nnp_{m}_{s}" for m in ("nca", "noa", "mmp")
                  for s in ("active", "standby", "suspend")} | {"ss_acc_on", "ss_acc_off", "lcc_band_on", "lcc_band_off"}
check("resources: +13 IDs with expected names", len(added_ids) == 13 and set(added_ids.values()) == expected_names,
      f"got {sorted(added_ids.values())}")
check("resources: 0 removed IDs", rd["removed_ids"] == {}, str(rd["removed_ids"]))
# flags: aapt2 marks every resource PUBLIC (0x40000000) — same count as the accepted V1.3.1 (11953)
check("resources: flags changed only by aapt2 PUBLIC marking (== ref count 11953)",
      rd["flags_changed_count"] == 11953, str(rd["flags_changed_count"]))

art = json.loads((OUT / "build-tool-artifacts.json").read_text(encoding="utf-8"))
vc = art["resource_value_changes"]
check("resource value changes: 1084 color-tag value-preserving + 1 attr advisory mask, 0 functional",
      vc["total"] == 1085 and vc["color-tag"] == 1084 and vc["unexplained"] == [],
      json.dumps({k: v for k, v in vc.items() if k != "unexplained"}, ensure_ascii=False))
xc = art["xml_semantic_changes"]
check("xml semantic changes: 328 alias-ref + 5 color-tag, 0 functional",
      xc["total"] == 333 and xc["unexplained"] == [],
      json.dumps({k: v for k, v in xc.items() if k != "unexplained"}, ensure_ascii=False))

xd = json.loads((OUT / "xml-semantic-diff.json").read_text(encoding="utf-8"))
check("xml: added xml files are exactly the 9 new adas_icon_nnp drawables",
      len(xd["added_xml"]) == 9 and all("adas_icon_nnp" in k for k in xd["added_xml"]),
      f"got {sorted(xd['added_xml'])}")

fp = art["full_png_layer_vs_V131"]
check("png layer: rebuilt APK byte-identical to accepted V1.3.1 payload on every PNG entry",
      fp["differing"] == [] and fp["identical_to_V131"] == fp["rebuilt_png_entries"],
      json.dumps(fp, ensure_ascii=False))

# ---------- manifest (semantic; line numbers + permission order are serialization noise) ----------
def parse_manifest(text):
    comps, perms, app_attrs, proc = set(), set(), set(), []
    cur = None
    for line in text.splitlines():
        el = re.match(r"\s*E: (\S[\w.-]*) \(line=", line)
        if el:
            cur = el.group(1)
        name = re.search(r'A: http://schemas.android.com/apk/res/android:name[^=]*="([^"]+)"', line)
        if cur == "uses-permission" and name:
            perms.add(name.group(1))
        if cur in ("application",) and re.match(r"\s*A: http", line):
            app_attrs.add(re.sub(r"\(line=\d+\)|\(Raw: [^)]*\)", "", line).strip())
        if cur in ("activity", "activity-alias", "service", "receiver", "provider") and name:
            comps.add((cur, name.group(1)))
        if "android:process" in line:
            proc.append(line.strip())
    return comps, perms, app_attrs, proc


sm, em = parse_manifest((OUT / "stock-manifest.txt").read_text(encoding="utf-8", errors="replace")), \
    parse_manifest((OUT / "enhanced-manifest.txt").read_text(encoding="utf-8", errors="replace"))
check("manifest: component set identical (0 new/removed, receiver count 0)",
      sm[0] == em[0] and not any(c[0] == "receiver" for c in em[0]),
      f"extra={em[0] - sm[0]} missing={sm[0] - em[0]}")
check("manifest: uses-permission set identical", sm[1] == em[1],
      f"extra={em[1] - sm[1]} missing={sm[1] - em[1]}")
check("manifest: application attributes identical", sm[2] == em[2],
      f"extra={sorted(em[2] - sm[2])[:3]} missing={sorted(sm[2] - em[2])[:3]}")
check("manifest: no android:process introduced", em[3] == sm[3], f"{em[3]}")

sb = (OUT / "stock-badging.txt").read_text(encoding="utf-8", errors="replace")
eb = (OUT / "enhanced-badging.txt").read_text(encoding="utf-8", errors="replace")
def ver(t):
    return [x for x in t.splitlines() if x.startswith("package:")]
check("badging: package/version identity unchanged", ver(sb) == ver(eb), f"{ver(sb)} vs {ver(eb)}")

# ---------- zip ----------
zd = json.loads((OUT / "zip-diff.json").read_text(encoding="utf-8"))
native_changed = [x for x in zd["normalized_changed"] if x.startswith("lib/")]
check("zip: no lib/ entry changed at byte level", native_changed == [], str(native_changed))
removed = zd["normalized_removed"]
added_res = set(zd["normalized_added"])
alias_removed = [x for x in removed if x.startswith("res/") and
                 re.sub(r"/\$", "/ss_", x) in added_res]
meta_removed = [x for x in removed if x.startswith("META-INF/")]
check("zip: removed entries only META-INF signing files + $ -> ss_ alias renames",
      len(alias_removed) + len(meta_removed) == len(removed),
      f"unexplained={sorted(set(removed) - set(alias_removed) - set(meta_removed))}")
non_res_added = [x for x in zd["normalized_added"] if not x.startswith("res/")]
check("zip: non-res added entries only META-INF signing files + runtime libaep.so",
      all(x.startswith("META-INF/") or x == "lib/arm64-v8a/libaep.so" for x in non_res_added),
      str(non_res_added))
res_added = [x for x in zd["normalized_added"] if x.startswith("res/")]
new13 = [x for x in res_added if "adas_icon_nnp" in x or "ss_acc_" in x or "lcc_band_" in x]
aliases = [x for x in res_added if x not in new13 and x.rsplit("/", 1)[1].startswith("ss_")]
check("zip: res added = 13 new + ss_ alias renames only",
      len(new13) == 13 and len(new13) + len(aliases) == len(res_added),
      f"new13={len(new13)} aliases={len(aliases)} other={[x for x in res_added if x not in new13 and x not in aliases]}")

# ---------- summary ----------
fails = [r for r in results if not r[1]]
for name, ok, detail in results:
    print(("PASS " if ok else "FAIL ") + name + (("  | " + detail) if (detail and not ok) else ""))
print(f"\n{len(results) - len(fails)}/{len(results)} checks passed")
sys.exit(1 if fails else 0)
