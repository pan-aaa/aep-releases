"""Shared, fail-closed release-plan checks. This module never updates an allowlist."""
import ast
import hashlib
import json
import re
import stat
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.dont_write_bytecode = True
from snapshot_log_methods import parse_methods
from source_layout import java_sources, java_relative, layout_record, profile_record
from feature_profiles import canonical_profile, strict_json, load_contract

SR_SAMPLE_ID = "com.hozonauto.multiwindow.sr-sample"

# Finite deletion capabilities. No package-wide SR/classes2 allowance.
V234_RECORD_SHA256 = "07432b93a5aa4985ddb199bb2f30545f5ff0ea7044123aba53874dadc8027217"
# Stable music identity selected by the user/mainline on 2026-11-26.
# Identity binding does not approve generation, release, or VIN issuance.
APPROVED_MUSIC_ENHANCEMENT_ID = "com.hozonauto.multiwindow.music-enhancement"
MUSIC_MANUAL_REMOVALS = {'Lcom/hozonauto/multiwindow/roadtest/AdasToggleClickListener;': {'path': 'smali_classes2/com/hozonauto/multiwindow/roadtest/AdasToggleClickListener.smali', 'beforeSha256': '2554cf0d6a283c2b76b765116b41a922377753c430cb1711dc149b1b7de4e4ed'}, 'Lcom/hozonauto/multiwindow/roadtest/LccBandClickListener;': {'path': 'smali_classes2/com/hozonauto/multiwindow/roadtest/LccBandClickListener.smali', 'beforeSha256': 'bc69d8932a6a4f7f084f15f7e24a6ba9f35ed05828dedf43843f8fe2bdf066ec'}, 'Lcom/hozonauto/multiwindow/roadtest/NamingModeClickListener;': {'path': 'smali_classes2/com/hozonauto/multiwindow/roadtest/NamingModeClickListener.smali', 'beforeSha256': '542a481c28352b59b6338d17a69d7ede61e84c467a448761c68ddf2403fc1802'}, 'Lcom/hozonauto/multiwindow/roadtest/SwapClickListener;': {'path': 'smali_classes2/com/hozonauto/multiwindow/roadtest/SwapClickListener.smali', 'beforeSha256': 'aac351b854d632cc8ab0c677643b1636de7702dabd17474633b9eea7ba08e96f'}}
MUSIC_DELETED_METHODS = {'Lcom/hozonauto/sr/util/SrUnityHelper;': ['sendNnpStateOverride(Ljava/lang/String;)V'], 'Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;': ['ssNextNamingMode(Landroid/content/Context;)V', 'ssRefreshAdasIcons()V', 'ssSaveLccBand(Landroid/content/Context;Z)V', 'ssSaveNamingMode(Landroid/content/Context;I)V', 'ssSaveNnpIcon(Landroid/content/Context;Z)V', 'ssSaveState(Landroid/content/Context;Z)V'], 'Lcom/hozonauto/sr/unity/data/EnvironmentData;': ['computeBandC0AndStore()V', 'computeBandC123AndStore(II)V', 'interpDiY(F)F', 'makeDecisionPts()V', 'v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V'], 'Lcom/hozonauto/adas/view/AdasNnpView;': ['ssModeIcon(II)I', 'ssRefresh()V']}
MUSIC_EDIT_BINDINGS = {'target/decoded/smali_classes2/com/hozonauto/multiwindow/MainActivity.smali': {'beforeSha256': '9381e28ac7e7cb6f5f4671ab9127f096591c53fbb8cf611bba9fef57267df981', 'afterSha256': 'ad8279bc166ccd8d688cd42cdd80210e282dd9f2866503172b2233e8b9623a2b'}, 'target/decoded/smali_classes2/com/hozonauto/adas/DrivingStatusHelper.smali': {'beforeSha256': '85c9540937f8392f6f37fdd5546f6e9b515a314944a7d16ecfda48c23cc25714', 'afterSha256': '88f872902e7eee71acae22d88073dbc44237f76acafc6d927d7742c509a9985a'}, 'target/decoded/smali_classes3/com/hozonauto/sr/util/SrUnityHelper.smali': {'beforeSha256': '4e316b1071b5244e6007e1f9d2eaf0e143818736f8d75f08b9ff7498bb520850', 'afterSha256': '5dcf58c1898cee50d3aec40c0c3e9fad8ff4879307ed4e7457b1dca0e9b12805'}, 'target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali': {'beforeSha256': '298f6d3d70586ab79fac7866289e80c4aee440b1442bdce8c91958c07367e144', 'afterSha256': '57b14b123243ba9525ad2ec94b1d8378c87ca03d06572e522a925806b614e94f'}, 'target/decoded/smali_classes3/com/hozonauto/sr/util/SrUnityHelper$2.smali': {'beforeSha256': 'bcdb8446c8092e40cf78e6bfdb7c22374f6c5a74fcd3c78c7b0c986cfd4142b6', 'afterSha256': '082d76bd48c93d5f66b1a84a2c0321ff235258c9be39b13a2c2e5a1cb16700fa'}, 'target/decoded/smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali': {'beforeSha256': '797d9133d5f580a594304a287a8ba2b23dcafdf7bc3699f3e39db799c486302d', 'afterSha256': '5885f12f7c6bb5630466b4090570d13de73caa7fca319a279d6bed5155965cdb'}, 'target/decoded/smali_classes2/com/hozonauto/adas/AdasToSysUIDispatcher.smali': {'beforeSha256': '551d92ffbecb3f98a45c728e4f6652b36a6d839365b067c9229df60a99f0cf0c', 'afterSha256': '72139abde42a309014ee62fb3efd3aea634860691246864560b9ff70496a8eef'}, 'target/decoded/smali_classes2/com/hozonauto/adas/IntelligenceDrivingManager.smali': {'beforeSha256': 'edf6826bac05dea7b93a7ad0d38abc3ee544ed57c89e5a0d33da9d98516f4874', 'afterSha256': '35d15183d07868c8df6a34c47432552a26027736db1027928302b4dd69d77e61'}, 'target/decoded/smali_classes2/com/hozonauto/adas/IntelligenceDrivingManager$1.smali': {'beforeSha256': '707ae48f114e70a7e36022654f02fe1b669aea5f4be253846ad0bd6f681dbe56', 'afterSha256': '5dfca957bb2f177b8aab8308b575a766b71fdfaa2b1af66d292ca37daf352777'}, 'target/decoded/smali_classes2/com/hozonauto/adas/view/AdasAccView.smali': {'beforeSha256': '7166501652cac7a2c84f4c9da7f46efaa47ef2426034f4724c3fcff80e563cbf', 'afterSha256': '9e45e6498238951030d42f305a62f46006ea308bd39bdbb0e5a69ada52d52ae1'}, 'target/decoded/smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali': {'beforeSha256': '949fd25a23da133d6a9fe1457d20bf5d67f6b9d1157d5f01327a3442b3c9b873', 'afterSha256': '03c782ce417d3509a4e455ff501e01955f8ede7e10c37a2b19883861e6bab6e1'}, 'target/decoded/smali_classes2/com/hozonauto/multiwindow/manager/WidgetButtonManager.smali': {'beforeSha256': '7233da560908687bafa9a1ecf8fb77fa369a9c8e1393ee32550c02131c8a22af', 'afterSha256': '2bb493a56185d961d9d2d9f06844ea05ccf489da10cb4fd31aaf863a0a86b63e'}}
TIMING_ADDITIONS = {'src/sr/java/com/hozonauto/sr/util/SrWorkerTiming.java': 'fcd565f7bba590b921c9ed1499491eb02efd826525102b70458e569c680b2859', 'target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming.smali': '58b2dc9e17dd25f65c2b40d7afe7bdc9755695c02c3755be1af0ea3b999f4d0f', 'target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming$1.smali': '6dfb8eeb261e47126c319a8d98e60907f4934241a9965bd5322b8ca9e6f04cea'}
# Exact RESTORED_DISPLAY host amendment; package-cropping transaction stays at 41 operations.
MUSIC_RESTORED_HOST_BINDINGS = {'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4.smali': {'beforeSha256': '67cac89a002cddf86f111c2a493a2b1b382a673c3c6082348b0b2aa5d4894852', 'afterSha256': '72f890f4d5cd2a952ae48fe6e7ec17772bad684fc79bbb75c975c7d4eb9fc08e', 'beforeFile': 'metadata/release-preimages/multiwindow-05.33.33-20261124-172914321/smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$4.smali', 'methods': [{'signature': 'onProgressChanged(Landroid/widget/SeekBar;IZ)V', 'beforeSha256': '73be2e2b986c3cff5ab93df6766ac1ca07763ee416a7215cd024ff08ddbc6ea7', 'afterSha256': '8bd8d75317e866bc3fa5aaf54541ef40a0dc7ff59da59f45142ccfc625ba7fea'}], 'outsideMethodsBeforeSha256': 'fd42a2a5df8355478c24cd1f15a584f80963b8061233e2f4a30f915b8a730f09', 'outsideMethodsAfterSha256': 'fd42a2a5df8355478c24cd1f15a584f80963b8061233e2f4a30f915b8a730f09'}, 'target/decoded/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter.smali': {'beforeSha256': 'c851bb0ba579e6143ac475b0f0b2bb65d51dc5de5b46baadbbd4935bb6ef4fa0', 'afterSha256': 'b567292f19ca9bf993794b7e7516a23ac71b736836dd3b0a040cd0255e92eb52', 'beforeFile': 'metadata/release-preimages/multiwindow-05.33.33-20261124-172914321/smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewAdapter.smali', 'methods': [{'signature': 'lambda$onBindViewHolder$0(ILandroid/view/View;)V', 'beforeSha256': 'b492cbc76ccc98627791bed10599401e415fac63bb09cad271dffe0b83acc2e3', 'afterSha256': 'b45ebe17b8fab6e217e025cd8f9afefc42f3189bb74f7c859fbd9ff2ba42eea7'}, {'signature': 'onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V', 'beforeSha256': 'e12d83785b10440a5af91a0072616aa8be68ae1f252d76575d21e69162737ac2', 'afterSha256': '084b95cc88e15734c5570351bfcd4dd28fb15318b0260fccb8d88d386175d6b2'}], 'outsideMethodsBeforeSha256': 'bf107b53d8764aeefa8ffcde200e85e7f3924b041c0a4f1f192a0dd30ff89932', 'outsideMethodsAfterSha256': 'bf107b53d8764aeefa8ffcde200e85e7f3924b041c0a4f1f192a0dd30ff89932'}}
MUSIC_HOST_KEEP = {'res/layout/dock_card_item_media.xml': '33841b026221317649e656c5ae1888c18ff6863e88e0a57864e482e7846d109e', 'res/layout/dock_card_media_cover_or_lyric.xml': 'c9dfcdb3c60bf43860e1656100c2b98543ae9b1999a4abc297bf0cbff87ee7f7', 'smali_classes3/com/hozonauto/netahome/dockcard/cardlist/CardRouterManager.smali': 'e049bf19176d3def4d9414e0fcdd2b010b5b55dcccdf7dc78d51044b615e2623', 'smali_classes3/com/hozonauto/netahome/dockcard/media/CardMediaInfo.smali': 'bb706edcbd502e9fba29992a66e872f7ad1c68afbbe842cd0e650e890ff2ed71', 'smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2.smali': 'fad3619bf99c65a0905cb1860f4a89f8d6e410981f5b9d6ee5f7c1b11c420512', 'smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3.smali': 'ca5a41f3dd1a94886589b64beaed3c1339e92a175874d371b5aef9cb41590806', 'smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder$5.smali': '1229e49e20191a614c430c5469192e48e46f6b84c35dd083c4f55ece7308e821', 'smali_classes3/com/hozonauto/netahome/dockcard/media/DockCardMediaHolder.smali': '11625b4c31427d6968b9c1ef11a32bb025fc6d6ad57242de2705755126c972d1', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaManager.smali': '8d2ac9f83003ee5d05d2993f62f11cb101ed28de702f8132c88512438b82b19d', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$2.smali': 'a1b8097110f4348c8620f7973b3dc58d2e31a4219d5f0c9559546b70856162c6', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$3.smali': 'fa0e06061907a5ea4c313b57f263748fa508d905b425db7dfeac5bb53af2336a', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$4.smali': 'cb8b832e869d6080cc14bba18bf7a0e145788dec3d3a98b8ca776733db2bdbaf', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager$5.smali': '36365729e9cbf69e06542f1e7d673c2332516c9d47f7e46914c36d78dc38b62e', 'smali_classes3/com/hozonauto/netahome/dockcard/media/MediaStatusManager.smali': '69a184715712b0d50e84b0ec3c45dc31712ab95e082d548eddd94a2471b577ec', 'smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/-$$Lambda$SoundIconViewHelper$-PxrjilJysBbj5RnjTN8l_X0Cmw.smali': '098daf0800c5f52b82fcf3c5b9f688567d9f9600a10c86281ac42a7930ab1c9c', 'smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$2.smali': 'ed3ab96359b75c11bc6ef08c3ad805c5502b6ecb76f4b7cfe05c7c49fe02f30e', 'smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$3.smali': '18649fb097f1bbff4e42e9cb198179bfa818c4fcf735ba512457780267bb6e0f', 'smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper$DelayRunnable.smali': '69fd3d2dd07b53c791c2cd1458504501f3e535cc750f2353c49e06af6244afd7', 'smali_classes3/com/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper.smali': '767eb599727a41708262da63acb615e7867902b4d875495f805413f0a3144dcc', 'smali_classes3/of/mediaserver/hz/IAudioSourceInfoCallbackInterface$Stub.smali': '2feb88f61f85ff5a98936bc95706f276fdc925d9436814686e0aba5c29745242'}
MUSIC_NNP_PATH = "smali_classes2/com/hozonauto/adas/view/AdasNnpView.smali"
MUSIC_NNP_BEFORE = "949fd25a23da133d6a9fe1457d20bf5d67f6b9d1157d5f01327a3442b3c9b873"
MUSIC_NNP_AFTER = "03c782ce417d3509a4e455ff501e01955f8ede7e10c37a2b19883861e6bab6e1"
SHARED_DIAGNOSTIC_FAMILIES = {
    "Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics",
    "Lcom/hozonauto/sr/util/SrRoutingDiagnostics",
    "Lcom/hozonauto/sr/util/SrSurfacePositionDiagnostics",
}


def plan_profile(plan):
    return canonical_profile(plan.get("featureProfile"), allow_legacy_absent=True)


def check_plan_identity(plan, previous, ready):
    key = plan_profile(plan)
    if key == "full":
        require(plan.get("enhancementId", previous["aep"]["enhancementId"])
                == previous["aep"]["enhancementId"], "Full enhancement identity continuity failed")
    elif key == "sr-sample":
        require(plan["enhancementId"] == SR_SAMPLE_ID
                and plan["enhancementId"] != previous["aep"]["enhancementId"], "Unexpected SR sample identity")
        require(plan["previousRecord"]["sha256"] == V234_RECORD_SHA256,
                "SR sample needs its approved V234 comparison baseline")
        require(plan["runtimeVerified"] is False, "SR sample runtime has not been verified")
    else:
        require(plan["previousRecord"]["sha256"] == V234_RECORD_SHA256,
                "Music needs the approved V234 comparison baseline")
        if ready:
            require(isinstance(APPROVED_MUSIC_ENHANCEMENT_ID, str)
                    and APPROVED_MUSIC_ENHANCEMENT_ID
                    and plan.get("enhancementId") == APPROVED_MUSIC_ENHANCEMENT_ID
                    and plan["enhancementId"] != previous["aep"]["enhancementId"],
                    "Music release has no approved real stable identity mapping")
        elif "enhancementId" in plan:
            require(APPROVED_MUSIC_ENHANCEMENT_ID is not None
                    and plan["enhancementId"] == APPROVED_MUSIC_ENHANCEMENT_ID,
                    "Unapproved music identity in technical plan")
        require(plan["runtimeVerified"] is False, "Music runtime has not been verified")
    return key


def profile_baseline(plan):
    binding = plan["previousRecord"]
    path = located(binding["path"])
    require(sha(path) == binding["sha256"], "Profile baseline record changed")
    previous = read_json(path)
    require(previous["id"] == binding["buildId"], "Profile baseline build ID changed")
    if plan_profile(plan) != "full":
        require(binding["sha256"] == V234_RECORD_SHA256, "Profile omissions need the V234 baseline")
    return file_map(previous)


def family_of(owner, family):
    return owner == family + ";" or (owner.startswith(family + "$") and owner.endswith(";"))


def removal_inventory(profile, before, root=ROOT):
    """Derive exact owners from a pinned prior record/whole-before mapping.

    No decoded walk. All maintained sources are validated before family selection;
    common/F10 exceptions do not become deletable by physical package or module.
    """
    key = canonical_profile(profile)
    sources = java_sources("all", root)
    omitted = {}
    for source in sources:
        rel = source.relative_to(root).as_posix()
        module = source.relative_to(root).parts[1]
        family = "L" + java_relative(source, root).as_posix()[:-5]
        if key == "sr-sample" and module in ("music", "collection"):
            omitted[family] = module
        elif key == "music-enhancement" and (
                module == "collection" or rel == "src/sr/java/com/hozonauto/multiwindow/ui/ShortcutButtonIcons.java"):
            omitted[family] = module
    normalized = {}
    for path, h in before.items():
        name = path.replace("\\", "/")
        if name.startswith("target/decoded/"):
            name = name[len("target/decoded/"):]
        require(name not in normalized, "Ambiguous profile baseline path")
        normalized[name] = h
    denied, shared = {}, {}
    counts = {"music": 0, "collection": 0, "sr": 0, "manual": 0}
    for path, h in normalized.items():
        if not path.startswith("smali_classes3/") or not path.endswith(".smali"):
            continue
        owner = "L" + path[len("smali_classes3/"):-6] + ";"
        matches = [module for family, module in omitted.items() if family_of(owner, family)]
        require(len(matches) <= 1, "Ambiguous generated source family")
        if matches:
            module = matches[0]
            denied[owner] = {"path": path, "beforeSha256": h, "module": module}
            counts[module] += 1
        if any(family_of(owner, f) for f in SHARED_DIAGNOSTIC_FAMILIES):
            shared[owner] = {"path": path, "beforeSha256": h}
    if key == "sr-sample":
        require(counts == {"music": 215, "collection": 21, "sr": 0, "manual": 0},
                "Unexpected SR exact exclusion inventory")
    elif key == "music-enhancement":
        require(counts == {"music": 0, "collection": 21, "sr": 1, "manual": 0}
                and len(shared) == 21, "Unexpected music/shared diagnostic inventory")
        for owner, binding in MUSIC_MANUAL_REMOVALS.items():
            require(normalized.get(binding["path"]) == binding["beforeSha256"],
                    "Unapproved manual click-listener baseline: " + owner)
            denied[owner] = {**binding, "module": "sr"}
    require(not set(denied) & set(shared), "Shared F10 diagnostics cannot be omitted")
    return {"profileId": key, "removed": denied, "retainedShared": shared}


def validate_removal_rows(profile, rows, before, root=ROOT, transaction=False):
    policy = removal_inventory(profile, before, root)
    expected = policy["removed"]
    found = {}
    for row in rows:
        owner = row["owner"] if transaction else row["removedOwner"]
        require(owner not in found and owner in expected, "Owner outside exact omission inventory: " + owner)
        binding = expected[owner]
        path = row["path"].removeprefix("target/decoded/") if transaction else row["path"]
        require(path == binding["path"] and row["beforeSha256"] == binding["beforeSha256"],
                "Removal path/preimage differs: " + owner)
        if transaction:
            require(row["module"] == binding["module"], "Removal module differs")
        else:
            require(row["afterSha256"] is None, "Removal has after payload")
        found[owner] = row
    require(set(found) == set(expected), "Missing exact profile removals: " + str(sorted(set(expected)-set(found))))
    return found


def check_music_outside_edit(profile, path, before, after):
    if canonical_profile(profile) != "music-enhancement" or outside_methods(before) == outside_methods(after):
        return
    relative = path.removeprefix("target/decoded/")
    require(relative == MUSIC_NNP_PATH and digest(before) == MUSIC_NNP_BEFORE
            and digest(after) == MUSIC_NNP_AFTER,
            "Music class-outside change is not the exact approved Nnp private-field removal")



def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def sha(path):
    return digest(path.read_bytes())


def read_json(path):
    return strict_json(path.read_bytes())


def located(value, root=ROOT):
    require(isinstance(value, str) and value and "\\" not in value and ":" not in value,
            "Expected a project-relative POSIX path: " + str(value))
    require(all(p not in ("", ".", "..") for p in value.split("/")), "Unsafe path: " + value)
    path = root / value
    require(path.resolve().is_relative_to(root.resolve()), "Path escapes root: " + value)
    for part in (path, *path.parents):
        require(not part.is_symlink() and not getattr(part, "is_junction", lambda: False)(),
                "Linked path refused: " + str(part))
        if part == root:
            break
    return path


def previous_apk_relative(value, previous_apk):
    """Validate only the exact reviewed baseline-location prefixes; never search."""
    require(isinstance(value, str) and value and value.isascii()
            and all(0x21 <= ord(c) <= 0x7e for c in value)
            and not any(c in value for c in '\\:<>"|?*'),
            "Previous APK path must be canonical ASCII POSIX relative")
    parts = value.split("/")
    require(((len(parts) == 3 and tuple(parts[:2]) in (("input", "baselines"), ("out", "full")))
            or (len(parts) == 4 and tuple(parts[:3]) == ("out", "1.3.1", "full")))
            and all(p not in ("", ".", "..") and p.rstrip(" .") == p for p in parts),
            "Previous APK path is outside the reviewed baseline locations")
    require(isinstance(previous_apk, str) and previous_apk and previous_apk.isascii()
            and previous_apk.endswith(".apk") and parts[-1] == previous_apk,
            "Previous APK path basename differs from the bound baseline record")
    return value


def previous_apk_input(root, value, previous_apk):
    relative = previous_apk_relative(value, previous_apk)
    root = Path(root)
    require(root.is_absolute() and str(root).isascii(), "Previous APK reference root must be absolute ASCII")
    path = root / relative
    for item in (path, *path.parents):
        linked = item.is_symlink() or getattr(item, "is_junction", lambda: False)()
        require(not linked, "Linked previous APK path refused: " + str(item))
        if item.exists():
            require(not (getattr(item.lstat(), "st_file_attributes", 0)
                         & stat.FILE_ATTRIBUTE_REPARSE_POINT),
                    "Reparse previous APK path refused: " + str(item))
    resolved_root = root.resolve(strict=True)
    resolved = path.resolve(strict=True)
    require(stat.S_ISREG(path.stat().st_mode), "Previous APK must be an existing regular file")
    require(root.is_dir() and str(resolved_root).isascii() and str(resolved).isascii()
            and resolved.is_relative_to(resolved_root),
            "Previous APK path escapes its ASCII reference root")
    return path


def file_map(record):
    result = {k.replace("\\", "/"): v for k, v in record["inputFilesSha256"].items()}
    require(len(result) == len(record["inputFilesSha256"]), "Ambiguous input paths")
    return result


def current_inputs():
    decoded = ROOT / "target/decoded"
    return {p.relative_to(decoded).as_posix(): sha(p) for p in sorted(decoded.rglob("*"))
            if p.is_file() and not any(x in {"build", "dist", "__pycache__"}
                                      for x in p.relative_to(decoded).parts)}


def outside_methods(data):
    text = data.decode("utf-8")
    text = re.sub(r"(?ms)^\.method\s.*?^\.end method[^\n]*(?:\n|$)", "", text)
    return "\n".join(line.strip() for line in text.splitlines()
                     if line.strip() and not line.lstrip().startswith("#"))


def method_delta(before, after):
    old_owner, old = parse_methods(before)
    owner, new = parse_methods(after)
    require(old_owner == owner, "Host owner changed")
    changed = []
    for signature in sorted(old.keys() | new.keys()):
        left = old.get(signature, {}).get("sha256")
        right = new.get(signature, {}).get("sha256")
        if left != right:
            changed.append({"signature": signature, "beforeSha256": left, "afterSha256": right})
    return changed


def load_plan(value="metadata/release-plan.json", ready=True):
    path = located(value)
    plan = read_json(path)
    require(plan["schemaVersion"] == 1, "Unsupported release plan")
    if ready:
        require(plan["reviewed"] is True, "Release plan is not reviewed for current inputs; refresh generation/freeze and obtain review")
    previous_path = located(plan["previousRecord"]["path"])
    require(sha(previous_path) == plan["previousRecord"]["sha256"], "Previous record hash changed")
    previous = read_json(previous_path)
    require(previous["id"] == plan["previousRecord"]["buildId"], "Previous build ID changed")
    previous_apk_relative(plan["previousApkPath"], previous["apk"])
    require(plan["target"] == previous["target"] == "ep32-2.0.0", "Target continuity failed")
    require(plan["activationMode"] == "vin", "Activation mode continuity failed")
    check_plan_identity(plan, previous, ready)
    return path, plan, previous


def verify_versions(plan, meta):
    require(meta["offlineAepLabel"]["productVersion"] == plan["productVersion"], "Product version differs")
    require(meta["description"].splitlines()[0] == plan["productVersion"], "Description product version differs")
    require("【增强修订】" + plan["enhancementRevision"] in meta["description"], "Enhancement revision differs")


def check_music_host_scope(plan, old, current, actual, generated, removals):
    """Exact reviewed package hosts plus the two restored-display amendments."""
    for target, binding in MUSIC_EDIT_BINDINGS.items():
        path = target.removeprefix("target/decoded/")
        require(old.get(path) == binding["beforeSha256"], "Music host V234 preimage differs: " + path)
        require(current.get(path) == binding["afterSha256"] and path in actual,
                "Music host final result differs from reviewed binding: " + path)
    for path, expected in MUSIC_HOST_KEEP.items():
        require(old.get(path) == current.get(path) == expected,
                "Music retained current host/resource changed: " + path)
    declared = {item["path"]: item for item in plan["allowedChanges"]}
    for target, binding in MUSIC_RESTORED_HOST_BINDINGS.items():
        path = target.removeprefix("target/decoded/")
        require(old.get(path) == binding["beforeSha256"]
                and current.get(path) == binding["afterSha256"] and path in actual,
                "Restored music host baseline/final differs: " + path)
        row = declared.get(path)
        require(row is not None and all(row.get(k) == v for k, v in binding.items()),
                "Restored music host declaration differs from fixed method contract: " + path)
        before, after = located(binding["beforeFile"]).read_bytes(), located(target).read_bytes()
        require(digest(before) == binding["beforeSha256"] and digest(after) == binding["afterSha256"],
                "Restored music host actual bytes differ: " + path)
        require(method_delta(before, after) == binding["methods"]
                and digest(outside_methods(before).encode()) == binding["outsideMethodsBeforeSha256"]
                and digest(outside_methods(after).encode()) == binding["outsideMethodsAfterSha256"],
                "Restored music host actual method/fields differ: " + path)
    approved = {p.removeprefix("target/decoded/") for p in (*MUSIC_EDIT_BINDINGS, *MUSIC_RESTORED_HOST_BINDINGS)}
    approved |= {item["path"] for item in removals.values()} | set(generated)
    require(actual <= approved, "Music extra host/resource rewrite outside reviewed/generation bindings: "
            + str(sorted(actual - approved)))


def check_music_change_scope(plan, old, current, actual, removals):
    """Independently bind reviewed hosts; plan self-description is not authority.

    Generated differences may vary after the original reviewed generation gates,
    but only inside their exact selected source families and reported byte set.
    Identity/runtime output remains governed by the original final APK contract.
    """
    if plan_profile(plan) != "music-enhancement":
        return
    features = check_feature_generation(plan)
    logging = check_logging_generation(plan)
    selected = {"L" + java_relative(located(item["path"])).as_posix()[:-5]
                for item in features["sources"]}
    generated = {}
    for item in features["generated"]:
        path = item["path"].removeprefix("target/decoded/")
        owner = item["class"]
        require(path == "smali_classes3/" + owner[1:-1] + ".smali"
                and any(family_of(owner, f) for f in selected),
                "Generated report class is outside selected source families")
        require(path not in generated and current.get(path) == item["sha256"],
                "Generated music result differs")
        generated[path] = item["sha256"]
    dep = read_json(located("metadata/logging-generation-dependencies.json"))
    logger_paths = set()
    for item in dep["generated_smali"]:
        path = item["path"].removeprefix("target/decoded/")
        require(path.startswith("smali_classes2/"), "Logger partition differs")
        owner = "L" + path[len("smali_classes2/"):-6] + ";"
        require(any(family_of(owner, f) for f in (
            "Lcom/hozonauto/multiwindow/roadtest/RoadTestLog",
            "Lcom/hozonauto/multiwindow/roadtest/SrLogStore")), "Unknown logger family")
        generated_path = located(plan["loggingGeneration"]["directory"] + "/smali/classes/"
                                 + path[len("smali_classes2/"):])
        require(path not in logger_paths and current.get(path) == item["sha256"] == sha(generated_path),
                "Logger generated bytes differ")
        logger_paths.add(path)
        require(path not in generated, "Feature/logger collision")
        generated[path] = item["sha256"]
    require(len(logger_paths) == 5 and len(logging["dex_classes"]) == 5, "Expected exact five logger classes")
    check_music_host_scope(plan, old, current, actual, generated, removals)
    for target, expected in TIMING_ADDITIONS.items():
        if target.startswith("target/decoded/"):
            path = target.removeprefix("target/decoded/")
            require(current.get(path) == expected and path in generated,
                    "Music final Timing output differs from the approved two-class overlay")


def check_changes(plan, previous, current=None):
    old = file_map(previous)
    current = current_inputs() if current is None else current
    allowed = {item["path"]: item for item in plan["allowedChanges"]}
    require(len(allowed) == len(plan["allowedChanges"]), "Duplicate allowed path")
    actual = {p for p in old.keys() | current.keys() if old.get(p) != current.get(p)}
    require(actual == allowed.keys(), "Exact change allowlist mismatch: " + json.dumps({
        "unexpected": sorted(actual - allowed.keys()), "stale": sorted(allowed.keys() - actual)}))
    removals = removed_owners(plan)
    check_music_change_scope(plan, old, current, actual, removals)
    for relative, item in allowed.items():
        path = located(relative, ROOT / "target/decoded")
        require(item["beforeSha256"] == old.get(relative), "Untrusted before hash: " + relative)
        require(item["afterSha256"] == current.get(relative), "Unreviewed after hash: " + relative)
        if item["afterSha256"] is None:
            require(item.get("removedOwner") in removals and item["beforeSha256"] is not None,
                    "Unapproved deletion: " + relative)
            before = located(item["beforeFile"]).read_bytes()
            require(digest(before) == item["beforeSha256"] and parse_methods(before)[0] == item["removedOwner"],
                    "Removed class preimage differs: " + relative)
            continue
        if path.suffix == ".smali" and item["beforeSha256"] is not None:
            before_path = located(item["beforeFile"])
            before, after = before_path.read_bytes(), path.read_bytes()
            require(digest(before) == item["beforeSha256"], "Host preimage is not previous release input")
            require(method_delta(before, after) == item["methods"], "Exact method overlay differs: " + relative)
            check_music_outside_edit(plan_profile(plan), relative, before, after)
            require(digest(outside_methods(before).encode()) == item["outsideMethodsBeforeSha256"],
                    "Before host fields/annotations hash differs: " + relative)
            require(digest(outside_methods(after).encode()) == item["outsideMethodsAfterSha256"],
                    "After host fields/annotations hash differs: " + relative)
    return sorted(actual)


def removed_owners(plan):
    entries = [item for item in plan["allowedChanges"] if item["afterSha256"] is None]
    key = plan_profile(plan)
    if key == "full":
        require(not entries, "Full profile cannot delete feature owners")
        return {}
    return validate_removal_rows(key, entries, profile_baseline(plan), ROOT)


def compare_profile_classes(plan, classes, read_class):
    key = plan_profile(plan)
    denied = removed_owners(plan)
    require(not set(denied) & set(classes), "Excluded profile class definitions present")
    families = {name[1:-1].split("$", 1)[0] for name in denied}
    tokens = re.compile(rb"[A-Za-z_$][\w$]*(?:[/.][A-Za-z_$][\w$]*)+")
    markers = (b"nav-collection", b"nav_collection_v1", b"vehicle_properties_diag")
    simple_names = {name.rsplit("/", 1)[-1] for name in families}
    string_literals = re.compile(rb'const-string(?:/jumbo)?[^"\r\n]*"([^"\r\n]*)"')
    for owner, entry in classes.items():
        data = read_class(entry)
        if key != "full":
            require(not any(token in data for token in markers), "Research collection marker in " + owner)
        for token in tokens.findall(data):
            value = token.decode().replace(".", "/").split("$", 1)[0]
            require(value not in families and not (value.startswith("L") and value[1:] in families),
                    "Excluded class referenced by " + owner + ": " + value)
        for literal in string_literals.findall(data):
            require(literal.decode("utf-8").split("$", 1)[0] not in simple_names,
                    "Excluded simple class-name literal in " + owner)
        if key == "music-enhancement":
            for removed_owner, methods in MUSIC_DELETED_METHODS.items():
                for signature in methods:
                    require((removed_owner + "->" + signature).encode() not in data
                            and ('"' + signature.split("(", 1)[0] + '"').encode() not in data,
                            "Removed music method still referenced by " + owner)
    if key == "music-enhancement":
        retained = removal_inventory(key, profile_baseline(plan), ROOT)["retainedShared"]
        require(set(retained) <= set(classes), "Shared F10 diagnostic classes missing")
        for owner, signatures in MUSIC_DELETED_METHODS.items():
            require(owner in classes, "Required OEM host missing: " + owner)
            _, actual = parse_methods(read_class(classes[owner]))
            require(not set(signatures) & set(actual), "Removed enhancement methods still defined: " + owner)
    if key != "full":
        require({"Lcom/hozonauto/sr/util/SrWorkerTiming;", "Lcom/hozonauto/sr/util/SrWorkerTiming$1;"} <= set(classes),
                "Both approved Timing definitions are required in final DEX")
    worker_owner = ("Lcom/hozonauto/multiwindow/collection/NavCollector$3;" if key == "full"
                    else "Lcom/hozonauto/sr/util/SrWorkerTiming$1;")
    require(worker_owner in classes, "Required worker timing class missing")
    _, worker_methods = parse_methods(read_class(classes[worker_owner]))
    require("run()V" in worker_methods, "Worker runnable method missing")
    worker = worker_methods["run()V"]["text"].encode()
    require(all(token in worker for token in (b"->ssPerfWorker(JJ)J", b"->ssPerfWorkerEnd(JZ)V",
                                              b"Ljava/lang/Runnable;->run()V", b".catchall")),
            "Worker no longer brackets original Runnable with exceptional timing cleanup")
    bridge_owner = "Lcom/hozonauto/sr/util/SrUnityHelper$2;"
    require(bridge_owner in classes, "Required OEM SR callback bridge missing")
    bridge = read_class(classes[bridge_owner])
    if key == "full":
        require(b"Lcom/hozonauto/multiwindow/collection/NavCollector;->wrap(" in bridge,
                "Full lost its existing NavCollector wrapper")
        require("Lcom/hozonauto/sr/util/SrWorkerTiming;" not in classes
                and "Lcom/hozonauto/sr/util/SrWorkerTiming$1;" not in classes,
                "Full cannot include SR-only timing overlay")
    else:
        require(b"Lcom/hozonauto/sr/util/SrWorkerTiming;->wrap(" in bridge,
                "Profile callback lost approved timing wrapper")
    return {"profileId": key, "classesScanned": len(classes), "deniedClasses": len(denied),
            "references": [], "srWorkerPreserved": True,
            "sharedDiagnosticsRetained": 21 if key == "music-enhancement" else None}


def check_historical_hosts(plan):
    manifest_path = ROOT / "patches/logging-hosts/manifest.json"
    hosts = read_json(manifest_path)
    require(len(hosts["files"]) == 6, "Expected six historical hosts")
    protected = {str(manifest_path): sha(manifest_path)}
    profile_overlay = plan_profile(plan) != "full"
    selected_overlays = plan["historicalHostOverlays"] if profile_overlay else plan["allowedChanges"]
    changes = {i["path"]: i for i in selected_overlays}
    require(len(changes) == len(selected_overlays), "Duplicate historical overlay")
    overlays = []
    for item in hosts["files"]:
        snapshot = located(item["path"], ROOT / "patches/logging-hosts")
        current = located(item["path"], ROOT / "target/decoded")
        require(sha(snapshot) == item["sha256"], "Historical host snapshot changed")
        protected[str(snapshot)] = sha(snapshot)
        if sha(current) != item["sha256"]:
            overlay = changes.get(item["path"])
            require(overlay is not None and overlay["beforeSha256"] == item["sha256"],
                    "Historical host differs without explicit overlay: " + item["path"])
            require(method_delta(snapshot.read_bytes(), current.read_bytes()) == overlay["methods"],
                    "Historical method overlay differs")
            if profile_overlay:
                require(sha(current) == overlay["afterSha256"], "Historical host bytes changed")
            if plan_profile(plan) == "music-enhancement":
                require(digest(outside_methods(snapshot.read_bytes()).encode()) == overlay["outsideMethodsBeforeSha256"]
                        and digest(outside_methods(current.read_bytes()).encode()) == overlay["outsideMethodsAfterSha256"],
                        "Historical music outside-method binding differs")
            overlays.append(item["path"])
        protected[str(current)] = sha(current)
    snapshot = located(hosts["snapshot"]["path"])
    require(sha(snapshot) == hosts["snapshot"]["sha256"], "Historical method snapshot changed")
    # Replay the original snapshot check against preserved hosts, not overlaid target.
    import snapshot_log_methods
    original_root = snapshot_log_methods.ROOT
    try:
        snapshot_log_methods.ROOT = ROOT / "patches/logging-hosts"
        require(snapshot_log_methods.capture() == read_json(snapshot),
                "Historical snapshot methods/generator/selection no longer match")
    finally:
        snapshot_log_methods.ROOT = original_root
    protected[str(snapshot)] = sha(snapshot)
    if profile_overlay:
        require(set(overlays) == changes.keys(), "Stale or missing historical SR overlay")
    return protected, overlays


def check_generation_execution(report):
    """Past execution evidence is report-bound, never revalidated as current markers.

    Current references/authority are checked by the caller's new trusted phase
    gate; stage review must bind this complete report including its old gate.
    """
    gate = report.get("inputIsolation")
    if gate is None:
        return  # Historical non-isolated reports keep their original contract.
    execution = report.get("executionProtection", {})
    require(set(execution) == {"schemaVersion", "protected", "verifiedUnchanged"}
            and execution["schemaVersion"] == 1 and execution["verifiedUnchanged"] is True,
            "Generation execution protection not verified")
    require(isinstance(gate.get("protected"), dict) and gate["protected"]
            and execution["protected"] == gate["protected"], "Generation execution protection binding differs")
    require(gate.get("phase") == "generation" and gate.get("authority")
            and gate["protected"].get(gate["authority"]["path"]) == gate["authority"]["sha256"],
            "Generation execution authority binding differs")


def check_logging_generation(plan):
    """New layout needs fresh provenance; never relabel a historical generation."""
    record = plan["loggingGeneration"]
    path = located(record["directory"] + "/report.json")
    require(sha(path) == record["reportSha256"], "Logging generation report changed/unreviewed")
    report = read_json(path)
    check_generation_execution(report)
    require(report.get("sourceLayout") == layout_record(), "Logging source layout changed; regenerate and review new report")
    profile_contract = load_contract(ROOT)
    require(report.get("profileContract") == profile_contract["bindings"], "Logging profile contract provenance differs")
    scripts = report.get("generatorScripts", {})
    required = {"scripts/" + name for name in ("regenerate_logging.py", "snapshot_log_methods.py", "source_layout.py", "feature_profiles.py", "scope_source.py")}
    require(set(scripts) == required, "Logging generation script provenance missing")
    for script, expected in scripts.items():
        require(sha(located(script)) == expected, "Logging generation script changed: " + script)
    inputs = {}
    for item in report["inputs"]:
        absolute = Path(item["path"])
        require(absolute.is_absolute() and absolute.is_relative_to(ROOT), "Logging input escapes project")
        relative = absolute.relative_to(ROOT).as_posix()
        require(relative not in {".isolation-entry.json", ".isolation-receipt.json", "metadata/release-plan.json"}
                and relative.split('/')[0] not in {".work", "out"},
                "Phase control/output cannot be a stable logging input: " + relative)
        require(relative not in inputs, "Duplicate logging input")
        require(sha(located(relative)) == item["sha256"], "Logging generation input changed: " + relative)
        inputs[relative] = item["sha256"]
    required_inputs = {p.relative_to(ROOT).as_posix() for p in java_sources("logging")}
    required_inputs |= required | {"metadata/source-layout.json", "metadata/local-tools.json",
                                  "metadata/logging-generation-dependencies.json", "metadata/feature-generation.json"}
    required_inputs |= {item["path"] for item in profile_contract["bindings"].values()}
    require(required_inputs <= inputs.keys(), "Logging generation input provenance incomplete")
    return report


def check_profile_report(plan, cfg, report):
    key = plan_profile(plan)
    require(canonical_profile(cfg.get("featureProfile"), allow_legacy_absent=True) == key,
            "Feature profile differs from release plan")
    selected = java_sources("feature", ROOT, feature_profile=cfg.get("featureProfile"))
    expected = {p.relative_to(ROOT).as_posix() for p in selected}
    require(len(report["sources"]) == len(expected) and expected == {i["path"] for i in report["sources"]},
            "New Java source absent/duplicated in generation")
    require(report.get("featureProfileSelection") == profile_record(ROOT, cfg.get("featureProfile"), sources=selected),
            "Profile registry/resolver/inventory/source report binding differs")
    if key in ("sr-sample", "music-enhancement"):
        require(report["featureProfileSelection"]["overlaySources"] == [
            "src/sr/java/com/hozonauto/sr/util/SrWorkerTiming.java"],
            "Reviewed SR/music callback requires the approved Timing source overlay")
        require(len(selected) == (49 if key == "music-enhancement" else 5),
                "Reviewed callback requires maintained sources plus exact Timing overlay")
        actual = {i["class"] for i in report["generated"]}
        require({"Lcom/hozonauto/sr/util/SrWorkerTiming;", "Lcom/hozonauto/sr/util/SrWorkerTiming$1;"} <= actual,
                "Approved timing generated classes missing from report")
    return selected


def check_feature_generation(plan):
    record = plan["featureGeneration"]
    path = located(record["report"])
    require(sha(path) == record["sha256"], "Feature generation report changed/unreviewed")
    report = read_json(path)
    check_generation_execution(report)
    require(report.get("sourceLayout") == layout_record(), "Feature source layout changed; regenerate and review new report")
    require(report["schema"] == "feature-generation-report-v1" and report["status"] == "passed", "Feature generation failed")
    require(report["inputsUnchanged"] and not report["stubInDex"], "Feature generation inputs/stubs invalid")
    require(all(c["exitCode"] == 0 for c in report["commands"]), "Feature generation command failed")
    require(not report["closure"]["unresolvedClasses"] and not report["staticChecks"]["errors"], "Feature closure/static check failed")
    for item in report["sources"] + report["compileOnlyStubs"] + report["hostContracts"]:
        require(sha(located(item["path"])) == item["sha256"], "Generation input changed: " + item["path"])
    cfg = read_json(located(report["configuration"]["path"]))
    check_profile_report(plan, cfg, report)
    for item in report["generated"]:
        target = located(item["path"])
        generated = located(item["generatedPath"])
        require(sha(target) == sha(generated) == item["sha256"], "Generated smali differs: " + item["path"])
        require(target.parts[len(ROOT.parts) + 2] == "smali_classes3", "Unexpected feature DEX partition")
    require(set(report["dexClasses"]) == {i["class"] for i in report["generated"]}, "Feature class closure differs")
    require(sha(located(report["configuration"]["path"])) == report["configuration"]["sha256"], "Feature configuration changed")
    preserved = cfg.get("preservedHostClasses", [])
    require(preserved == report.get("preservedHostClasses", []), "Preserved host configuration differs")
    # Bind to the supplied plan, including when the caller selected a nondefault
    # release plan. Never reload the default plan to establish this baseline.
    previous_path = located(plan["previousRecord"]["path"])
    require(sha(previous_path) == plan["previousRecord"]["sha256"], "Preserved host baseline record changed")
    previous = read_json(previous_path)
    require(previous["id"] == plan["previousRecord"]["buildId"], "Preserved host baseline ID differs")
    old = file_map(previous)
    overlays = {item["path"]: item for item in plan["allowedChanges"]}
    host_paths, host_owners = set(), set()
    source_owners = {"L" + java_relative(located(item["path"])).as_posix()[:-5] for item in report["sources"]}
    for item in preserved:
        path = located(item["path"])
        require(path.is_relative_to(ROOT / "target/decoded" / cfg["dexPartition"]), "Preserved host partition differs")
        owner, _ = parse_methods(path.read_bytes())
        require(owner == item["class"] and any(owner.startswith("L" + p) for p in cfg["packagePrefixes"]), "Preserved host owner/scope differs")
        require(not any(owner == p + ";" or owner.startswith(p + "$") for p in source_owners), "Generated class family cannot be preserved")
        require(item["path"] not in host_paths and owner not in host_owners, "Duplicate preserved host")
        require(sha(path) == item["sha256"], "Preserved host bytes changed")
        relative = path.relative_to(ROOT / "target/decoded").as_posix()
        require(relative in old, "Preserved host absent from previous release")
        if old[relative] != item["sha256"]:
            overlay = overlays.get(relative)
            require(overlay is not None and overlay["beforeSha256"] == old[relative]
                    and overlay["afterSha256"] == item["sha256"], "Preserved host has unreviewed overlay")
        host_paths.add(item["path"]); host_owners.add(owner)
    generated_paths = {item["path"] for item in report["generated"]}
    require(not generated_paths & host_paths and not set(report["dexClasses"]) & host_owners, "Generated/host collision")
    destination = ROOT / "target/decoded" / cfg["dexPartition"]
    existing = {p.relative_to(ROOT).as_posix() for prefix in cfg["packagePrefixes"] for p in (destination / prefix).rglob("*.smali")}
    require(existing == generated_paths | host_paths, "Feature package inventory differs")
    require(sha(located(report["driver"]["path"])) == report["driver"]["sha256"], "Disassembly driver changed")
    for item in report["tools"].values():
        require(sha(Path(item["path"])) == item["sha256"], "Generation tool changed")
    require({"scripts/source_layout.py", "scripts/feature_profiles.py", "scripts/scope_source.py"} <= set(report["generatorScripts"]), "Source/profile resolver provenance missing")
    for script, expected in report["generatorScripts"].items():
        require(sha(located(script)) == expected, "Generation script changed; regenerate: " + script)
    return report


def load_normalizer(baseline, canonical_smali):
    node = next(n for n in ast.parse(baseline["normalizedSource"]).body
                if isinstance(n, ast.FunctionDef) and n.name == "normalized")
    namespace = {"re": re, "canonical_smali": canonical_smali}
    exec(compile(ast.Module(body=[node], type_ignores=[]), "historical-normalizer", "exec"), namespace)
    return namespace["normalized"]


def canonical_class(data, normalized, canonical_smali):
    owner, methods = parse_methods(data)
    outside = canonical_smali(outside_methods(data))
    return owner, outside, {s: normalized(m["text"], s)[0] for s, m in methods.items()}


def verify_archive_changes(plan, previous_apk, final_apk):
    import zipfile
    # Every non-DEX, non-signature payload entry is covered, including all resources,
    # assets, Manifest and native libraries. ZIP compression/timestamps do not count.
    def entries(path):
        with zipfile.ZipFile(path) as archive:
            names = archive.namelist()
            require(len(names) == len(set(names)), "Duplicate ZIP entry")
            return {n: digest(archive.read(n)) for n in names if not n.endswith("/")
                    and not re.fullmatch(r"classes\d*\.dex", n)
                    and not re.fullmatch(r"META-INF/(?:MANIFEST\.MF|[^/]+\.(?:SF|RSA|DSA|EC))", n, re.I)}
    before, after = entries(previous_apk), entries(final_apk)
    actual = {n for n in before.keys() | after.keys() if before.get(n) != after.get(n)}
    allowed = {i["path"]: i for i in plan["allowedArchiveChanges"]}
    require(len(allowed) == len(plan["allowedArchiveChanges"]) and actual == allowed.keys(),
            "Final APK payload/resources differ outside exact archive allowlist: " + str(sorted(actual)))
    for name, item in allowed.items():
        require(before.get(name) == item["beforeSha256"] and after.get(name) == item["afterSha256"],
                "Unreviewed APK entry hash: " + name)
    return sorted(actual)


def describe_changes(plan, previous):
    """Observation only. Never set reviewed=true or write release-plan.json."""
    old, current = file_map(previous), current_inputs()
    changes = []
    for relative in sorted(old.keys() | current.keys()):
        if old.get(relative) == current.get(relative):
            continue
        item = {"path": relative, "beforeSha256": old.get(relative), "afterSha256": current.get(relative)}
        if relative.endswith(".smali") and old.get(relative):
            candidates = [ROOT / "patches/logging-hosts" / relative,
                          ROOT / "metadata/release-preimages" / previous["id"] / relative]
            before = next((p for p in candidates if p.is_file() and sha(p) == old[relative]), None)
            if before:
                after = ROOT / "target/decoded" / relative
                item.update({"beforeFile": before.relative_to(ROOT).as_posix(),
                             "methods": method_delta(before.read_bytes(), after.read_bytes()),
                             "outsideMethodsBeforeSha256": digest(outside_methods(before.read_bytes()).encode()),
                             "outsideMethodsAfterSha256": digest(outside_methods(after.read_bytes()).encode())})
            else:
                item["requiresTrustedPreimage"] = True
        changes.append(item)
    return {"notice": "Observed differences only; coordinator must review and explicitly authorize each entry.",
            "previousRelease": previous["id"], "observedChanges": changes}


if __name__ == "__main__":
    import argparse
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--plan", default="metadata/release-plan.json")
    parser.add_argument("--describe-changes", action="store_true")
    args = parser.parse_args()
    try:
        require(not sys.flags.optimize, "Do not run with -O")
        config = read_json(ROOT / "metadata/local-tools.json")
        require(Path(sys.executable).resolve() == Path(config["python"]).resolve(), "Use fixed Python")
        _, plan, previous = load_plan(args.plan, ready=not args.describe_changes)
        if args.describe_changes:
            print(json.dumps(describe_changes(plan, previous), ensure_ascii=False, indent=2))
        else:
            changed = check_changes(plan, previous)
            _, overlays = check_historical_hosts(plan)
            features = check_feature_generation(plan)
            print(json.dumps({"exactAllowedChanges": changed, "historicalHostOverlays": overlays,
                              "featureClasses": features["dexClasses"]}, ensure_ascii=False, indent=2))
    except (OSError, ValueError, KeyError) as error:
        print("Stopped: " + str(error), file=sys.stderr)
        sys.exit(2)
