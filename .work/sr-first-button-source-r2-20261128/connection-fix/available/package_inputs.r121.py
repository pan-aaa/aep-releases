"""Exact old-music OEM assembly policy; no scan, copy, approval or build."""
import hashlib, json, re, sys
from pathlib import Path
from input_scope import checked, plain, relative, require

OLD='stock-30814-2bed85df'
STOCK='2bed85df75eb28ba3c5402871ae4badcf01a953550bc73218f5e047a52414c6e'
ID='com.hozonauto.multiwindow.music-enhancement'
P=Path('E:/muwindown/HozonMultiWindow-app-enhance')
V=Path('E:/muwindown/.work/version-portability')
FEATURE_ROOT=Path('E:/muwindown/.work/oldmusic/output/music-enhancement-workspace')
FEATURE_REPORT=FEATURE_ROOT/'.work/feature-generation-9v5zrqy9/report.json'
FEATURE_REPORT_SHA='c2ff4852812317d3fb2c3b643efceef5615ece815adc4da8caf77498b1aefefd'
GENERATED=Path('E:/muwindown/.work/oldmusic/control/feature-installed-targets.json')
GENERATED_SHA='ccf1826e637bb7435aa54ae1749932dcca4c1dc1e1dae2654d5a917240d8d730'
STOCK_APK=Path('E:/muwindown/HozonMultiWindow-app-121/com.hozonauto.multiwindow-3.08.14.1910.9231940.P-30814.apk.1')
OEM=V/'common/stock-30814-2bed85df-oem.json'
OEM_SHA='c1d1a4cf0d3e5d89003caf926fbc2c956bdaef6780c67a14ef1822a25c4c8cc3'
RECEPTION=Path('E:/muwindown/.work/旧版公共/control/OEM-MAINLINE-RECEPTION.json')
RECEPTION_SHA='55fafe56bee69a456eefb20700a3acad26bebe7c8b87738d1c5543d6c181e9bd'
VALIDATOR_SHA='c96b2be5f4ff073fe186f193d11d41658d4816d29694ebf0c42c6e7393e61bf4'
TOOL_NAMES={'scope_source.py','target_bases.py','isolation_workspace.py','input_scope.py','package_inputs.py','package_lifecycle.py','oem_comparison.py','logging_base_inputs.py'}

SR_PROFILE='sr-sample'
SR_ID='com.hozonauto.multiwindow.sr-sample'
SR_FEATURE_ROOT=Path('E:/muwindown/.work/oldsr/output/sr-sample-workspace')
SR_FEATURE_REPORT=SR_FEATURE_ROOT/'.work/feature-generation-ixjmwxkw/report.json'
SR_FEATURE_REPORT_SHA='c17e93c5c1976bc3f2f1d6c90bef978b91255eae2f1b8d2ffa8a95c8830cf464'
SR_GENERATED=Path('E:/muwindown/.work/oldsr/control/feature-installed-targets.json')
SR_GENERATED_SHA='17d4efeda77680b78ba4106246f7b2b2f1a91b7be4ada26b9b680d683d031ea3'
SR_COMPONENTS=V/'SR-PACKAGE-COMPONENTS.json'
SR_COMPONENTS_SHA='9be8a133475934cae9a7766a4b331cea2be5393671b8c0691f81e973195dba51'

FULL_PROFILE='full'
FULL_ID='com.hozonauto.multiwindow'
FULL_FEATURE_ROOT=Path('E:/muwindown/.work/oldfull/output/full-collection-workspace')
FULL_FEATURE_REPORT=FULL_FEATURE_ROOT/'.work/feature-generation-bzs7uz25/report.json'
FULL_FEATURE_REPORT_SHA='ed28eecb4875029158cd5a99303d34d9fef3710c0318d47492976c7a8904edc2'
FULL_GENERATED=Path('E:/muwindown/.work/oldfull/control/feature-installed-targets.json')
FULL_GENERATED_SHA='5fd0612e0747722d166007b41b69ab43d5b54d647fe3665eaca0159fc92eed66'
FULL_COMPONENTS=V/'full/FULL-PACKAGE-COMPONENTS.json'
FULL_COMPONENTS_SHA='e903e4e456d6ba7dbe746c47aca138d7b67b86a97c48768182cd2327ba4a3122'

# Source-only geometry successor: these actual data/review literals are not yet accepted.
_GEOMETRY_SLOT='full'
_GEOMETRY_PROFILE='full'
_GEOMETRY_ENTRY='metadata/full-package-managed-inputs/geometry-ready/entry.json'
_GEOMETRY_COMPONENTS=V/'metadata/full-package-managed-inputs/geometry-ready/COMPONENTS.json'
_GEOMETRY_COMPONENTS_SHA='9ba1b95e16b9033743401342776b18bd0d2e92160b59890ec0fdf66d4dd24dd8'
_GEOMETRY_CHANGES=V/'metadata/full-package-managed-inputs/geometry-ready/changes.json'
_GEOMETRY_CHANGES_SHA='3347c0cba8dc59448f69c75d7a55fee682516b6db2c63696c7697ec9e387ec68'
# Final source review must pin each actual independent review and its complete
# parsed record here; no caller-supplied status, review or callback is accepted.
_GEOMETRY_ACCEPTANCE_RECORDS=(('E:/muwindown/.work/version-portability/shared-geometry/INDEPENDENT-REVIEW.json','2749db5eee7efe82dc5e74c2e2f5fe9a1bf16e8993b7c2e406f0f97125a2f313',json.loads("{\n  \"checkCount\": 156,\n  \"checks\": [\n    \"fixed bytes build_aep.py\",\n    \"fixed bytes RECEIPT.json\",\n    \"fixed bytes PATCH.json\",\n    \"fixed bytes EnvironmentData.after.smali\",\n    \"fixed bytes EnvironmentData.smali\",\n    \"fixed bytes EnvironmentData.smali\",\n    \"fixed bytes baseline_patch.py\",\n    \"fixed bytes smali_static_checks.py\",\n    \"fixed bytes snapshot_log_methods.py\",\n    \"fixed bytes RoadTestLog.smali\",\n    \"fixed bytes RoadTestReceiver.smali\",\n    \"fixed bytes LogUtils.smali\",\n    \"fresh original module snapshot_log_methods\",\n    \"fresh original module independent_baseline\",\n    \"fresh original module independent_static\",\n    \"one shared target exact two profiles\",\n    \"original baseline geometry forward exact\",\n    \"original baseline formal reverse exact\",\n    \"12 OEM plus8 exact methods\",\n    \"patch exact8methods plus1setter\",\n    \"raw unchanged original method <clinit>()V\",\n    \"raw unchanged original method <init>()V\",\n    \"raw unchanged original method <init>(Landroid/os/Parcel;)V\",\n    \"raw unchanged original method describeContents()I\",\n    \"raw unchanged original method printDynamicObjs()V\",\n    \"raw unchanged original method printLanes()V\",\n    \"raw unchanged original method printLog()V\",\n    \"raw unchanged original method printSRLineObjs()V\",\n    \"raw unchanged original method printStaticObjs()V\",\n    \"raw unchanged original method readFromParcel(Landroid/os/Parcel;)V\",\n    \"raw unchanged original method writeToParcel(Landroid/os/Parcel;I)V\",\n    \"raw donor full method computeBandC0AndStore()V\",\n    \"raw donor full method computeBandC123AndStore(II)V\",\n    \"raw donor full method interpDiY(F)F\",\n    \"raw donor full method makeDecisionPts()V\",\n    \"raw donor full method v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V\",\n    \"raw donor full method debugSRD()V\",\n    \"raw donor full method ssLogDecisionPts(Ljava/lang/String;)V\",\n    \"raw donor full method ssLogGeom()V\",\n    \"setter exact inverse anchor decision-reset-and-unified-tail\",\n    \"setter exact inverse anchor missing-decision-branch-targets\",\n    \"setter exact inverse anchor copy-decision-y\",\n    \"setter exact inverse anchor copy-decision-x\",\n    \"setter exact inverse anchor allocate-decision-cache\",\n    \"setter exact inverse anchor cache-first-lane-c0\",\n    \"setter insert inverse OEM exact\",\n    \"exact19 additional fields\",\n    \"OEM field raw unchanged CREATOR:Landroid/os/Parcelable$Creator;\",\n    \"OEM field raw unchanged TAG:Ljava/lang/String;\",\n    \"OEM field raw unchanged brakeLightStatus:[B\",\n    \"OEM field raw unchanged carLightStatus:[B\",\n    \"OEM field raw unchanged heading:[F\",\n    \"OEM field raw unchanged height:[F\",\n    \"OEM field raw unchanged id:[I\",\n    \"OEM field raw unchanged isHighlight:[I\",\n    \"OEM field raw unchanged laneColor:[B\",\n    \"OEM field raw unchanged laneEndX:[F\",\n    \"OEM field raw unchanged laneEndY:[F\",\n    \"OEM field raw unchanged laneEquationC0:[F\",\n    \"OEM field raw unchanged laneEquationC1:[F\",\n    \"OEM field raw unchanged laneEquationC2:[F\",\n    \"OEM field raw unchanged laneEquationC3:[F\",\n    \"OEM field raw unchanged laneID:[B\",\n    \"OEM field raw unchanged laneLineWidth:[F\",\n    \"OEM field raw unchanged laneStartX:[F\",\n    \"OEM field raw unchanged laneStartY:[F\",\n    \"OEM field raw unchanged laneState:[B\",\n    \"OEM field raw unchanged laneType:[B\",\n    \"OEM field raw unchanged laneWidth:[F\",\n    \"OEM field raw unchanged length:[F\",\n    \"OEM field raw unchanged n_x:[F\",\n    \"OEM field raw unchanged n_y:[F\",\n    \"OEM field raw unchanged n_z:[F\",\n    \"OEM field raw unchanged s_id:[I\",\n    \"OEM field raw unchanged s_type:[B\",\n    \"OEM field raw unchanged s_x:[F\",\n    \"OEM field raw unchanged s_y:[F\",\n    \"OEM field raw unchanged s_z:[F\",\n    \"OEM field raw unchanged timestamp:J\",\n    \"OEM field raw unchanged type:[B\",\n    \"OEM field raw unchanged width:[F\",\n    \"OEM field raw unchanged x:[F\",\n    \"OEM field raw unchanged y:[F\",\n    \"OEM field raw unchanged z:[F\",\n    \"donor default static field exact sAvoidZE:F\",\n    \"donor default static field exact sBandC0:F\",\n    \"donor default static field exact sBandC1:F\",\n    \"donor default static field exact sBandC2:F\",\n    \"donor default static field exact sBandC3:F\",\n    \"donor default static field exact sDbgCnt:I\",\n    \"donor default static field exact sDiN:I\",\n    \"donor default static field exact sDiX:[F\",\n    \"donor default static field exact sDiY:[F\",\n    \"donor default static field exact sGridHi:I\",\n    \"donor default static field exact sGridLo:I\",\n    \"donor default static field exact sHoldCnt:I\",\n    \"donor default static field exact sLaneC0:F\",\n    \"donor default static field exact sLastXE:F\",\n    \"donor default static field exact sLastZE:F\",\n    \"donor default static field exact sSobHit:Z\",\n    \"donor default static field exact sSobXE:F\",\n    \"donor default static field exact sSobZE:F\",\n    \"donor default static field exact sUseDecisionInfo:Z\",\n    \"exact appended donor suffix\",\n    \"unique outside inverse anchors\",\n    \"complete class outside fields annotations and gaps inverse OEM exact\",\n    \"original class init unchanged\",\n    \"maintenance r3 normalized3 retained\",\n    \"both G05 if-lez guards retained\",\n    \"each G05 guard before exact diagnostic aget v6, v4, v5\",\n    \"each G05 guard before exact diagnostic aget-byte v6, v4, v5\",\n    \"setter real calls each once\",\n    \"hide and normal diagnostic calls contained inside migrated method\",\n    \"bounded original geometry static zero errors and unresolved\",\n    \"actual logger ABI ssTick(Ljava/lang/String;)Z\",\n    \"actual logger ABI ssLog(Ljava/lang/String;Ljava/lang/String;)V\",\n    \"actual Receiver ABI sPilotState:I\",\n    \"actual Receiver ABI sNnpState:I\",\n    \"actual Receiver ABI sLccBandOn:Z\",\n    \"actual Receiver ABI sNnpIconOn:Z\",\n    \"actual OEM LogUtils ABI\",\n    \"fixed bytes FULL-LOOPER-COMPOSITION-DELTA.json\",\n    \"fixed bytes F10-QUEUE-PATCHES.json\",\n    \"fixed bytes FULL-PACKAGE-COMPONENTS.json\",\n    \"fixed bytes TurnDiagnostics.smali\",\n    \"actual full generated TurnDiagnostics owner\",\n    \"actual full generated ABI present(Landroid/car/hardware/CarPropertyValue;ILjava/lang/Object;)V\",\n    \"actual full generated ABI event(Landroid/car/hardware/CarPropertyValue;II)V\",\n    \"fixed bytes LooperUnityThread.smali\",\n    \"fixed bytes f10-queue-LooperUnityThread.smali\",\n    \"original Looper forward exact Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"exact one original Looper target no new method Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;<init>()V\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;access$000(Lcom/hozonauto/sr/util/LooperUnityThread;)Z\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;access$100(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Lock;\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;access$200(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/Queue;\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;access$300(Lcom/hozonauto/sr/util/LooperUnityThread;)Ljava/util/concurrent/locks/Condition;\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread;start()V\",\n    \"all Looper outside bytes unchanged Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"Looper exact removable probe block 1/0\",\n    \"Looper exact removable probe block 1/1\",\n    \"sender exact declared local enlargement\",\n    \"Looper probe and local inverse entire raw OEM exact Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"no invented Looper formal reverse Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"Looper donor has no collection calls Lcom/hozonauto/sr/util/LooperUnityThread;\",\n    \"fixed bytes LooperUnityThread$1.smali\",\n    \"fixed bytes f10-queue-LooperUnityThread$1.smali\",\n    \"original Looper forward exact Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"exact one original Looper target no new method Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"other raw Looper method unchanged Lcom/hozonauto/sr/util/LooperUnityThread$1;<init>(Lcom/hozonauto/sr/util/LooperUnityThread;)V\",\n    \"all Looper outside bytes unchanged Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"Looper exact removable probe block 2/0\",\n    \"Looper probe and local inverse entire raw OEM exact Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"no invented Looper formal reverse Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"Looper donor has no collection calls Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n    \"bounded original two Looper method static zero errors and unresolved\"\n  ],\n  \"decision\": \"accepted-source-engineering-only\",\n  \"execution\": {\n    \"ART\": false,\n    \"JVM\": false,\n    \"assembly\": false,\n    \"build\": false,\n    \"consumer\": false,\n    \"generation\": false,\n    \"originalBaselineApply\": true,\n    \"originalFiniteStatic\": true,\n    \"originalNonblockingBuildLock\": true,\n    \"pid\": 19688,\n    \"runtimeVerified\": false,\n    \"unitTests\": false,\n    \"wholeProfileReady\": false,\n    \"workspaceWrite\": false\n  },\n  \"fixedInputs\": [\n    {\n      \"bytes\": 19661,\n      \"path\": \"E:\\\\muwindown\\\\HozonMultiWindow-app-enhance\\\\.tools\\\\app-enhance\\\\scripts\\\\build_aep.py\",\n      \"sha256\": \"74eb2515fa653e13064363cf94bddd318c6ef533da5e7f5ff70ea8d6d6f9fd9d\"\n    },\n    {\n      \"bytes\": 8506,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\RECEIPT.json\",\n      \"sha256\": \"01b80ef976e3d52281a0f8c66cbed5ab30e1cb71d92210f380b3727fd3d1b054\"\n    },\n    {\n      \"bytes\": 135218,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\PATCH.json\",\n      \"sha256\": \"5a6db8d5c53e54bd63b27a10741b57545f47f8b4425531069643abfec9446d83\"\n    },\n    {\n      \"bytes\": 111962,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\EnvironmentData.after.smali\",\n      \"sha256\": \"ab9c6bbcaa0c92081fda76c816abcce98816f37aa7ad9492923bef2ede77628a\"\n    },\n    {\n      \"bytes\": 152084,\n      \"path\": \"E:\\\\muwindown\\\\HozonMultiWindow-app-enhance\\\\target\\\\decoded\\\\smali_classes3\\\\com\\\\hozonauto\\\\sr\\\\unity\\\\data\\\\EnvironmentData.smali\",\n      \"sha256\": \"797d9133d5f580a594304a287a8ba2b23dcafdf7bc3699f3e39db799c486302d\"\n    },\n    {\n      \"bytes\": 72961,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\decoded\\\\smali_classes3\\\\com\\\\hozonauto\\\\sr\\\\unity\\\\data\\\\EnvironmentData.smali\",\n      \"sha256\": \"216d8af6565b4e4b770179ace36b97364f91033ee8e5db8169b17be5cd090d7e\"\n    },\n    {\n      \"bytes\": 7974,\n      \"path\": \"E:\\\\muwindown\\\\HozonMultiWindow-app-enhance\\\\scripts\\\\baseline_patch.py\",\n      \"sha256\": \"647abc208322fe65994e7235aa95c463cfe4fe4656f7b136f1ffe43887dacd5d\"\n    },\n    {\n      \"bytes\": 11767,\n      \"path\": \"E:\\\\muwindown\\\\HozonMultiWindow-app-enhance\\\\scripts\\\\smali_static_checks.py\",\n      \"sha256\": \"2f7482f078bb319c1f8097b31c6d0e93762088d7f79cfec761d95332bb7b25bc\"\n    },\n    {\n      \"bytes\": 11184,\n      \"path\": \"E:\\\\muwindown\\\\HozonMultiWindow-app-enhance\\\\scripts\\\\snapshot_log_methods.py\",\n      \"sha256\": \"7e82f68564be6dc9924922b4d876d19f10636297de262bee98fa4f113c009f0c\"\n    },\n    {\n      \"bytes\": 223337,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\旧版公共\\\\output\\\\music-enhancement-common-workspace\\\\.work\\\\logging-generation-y7vdm_ga\\\\smali\\\\classes\\\\com\\\\hozonauto\\\\multiwindow\\\\roadtest\\\\RoadTestLog.smali\",\n      \"sha256\": \"73e96b832462d7020b1d9b0f5cec846101750ee9fdedad350a2a3a1cade65d52\"\n    },\n    {\n      \"bytes\": 22046,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\oldfullpkg\\\\output\\\\full-collection-workspace\\\\target\\\\decoded\\\\smali_classes2\\\\com\\\\hozonauto\\\\multiwindow\\\\roadtest\\\\RoadTestReceiver.smali\",\n      \"sha256\": \"095bc265507f2e920eed677a8babe76a76b6b7f3406038256db00e281d5cffe8\"\n    },\n    {\n      \"bytes\": 12232,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\decoded\\\\smali_classes2\\\\com\\\\hozonauto\\\\commonbase\\\\log\\\\LogUtils.smali\",\n      \"sha256\": \"f288550edabcd5cf246631c61bfc98eb0421fbb968de79db2a54cdf7d186709d\"\n    },\n    {\n      \"bytes\": 14595,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\full\\\\FULL-LOOPER-COMPOSITION-DELTA.json\",\n      \"sha256\": \"bb482a2e0945d91f3ead882ce1cdf7d5b0fa416648d9e45f08b3add235db7f06\"\n    },\n    {\n      \"bytes\": 208778,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\F10-QUEUE-PATCHES.json\",\n      \"sha256\": \"25139458348a321ededebc0260a7daa0c9f253a6e4329c2b4dcee7262c47dbc2\"\n    },\n    {\n      \"bytes\": 1024034,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\full\\\\FULL-PACKAGE-COMPONENTS.json\",\n      \"sha256\": \"e903e4e456d6ba7dbe746c47aca138d7b67b86a97c48768182cd2327ba4a3122\"\n    },\n    {\n      \"bytes\": 80185,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\oldfull\\\\output\\\\full-collection-workspace\\\\target\\\\decoded\\\\smali_classes3\\\\com\\\\hozonauto\\\\multiwindow\\\\roadtest\\\\TurnDiagnostics.smali\",\n      \"sha256\": \"321a3b48dfbb7c898dcd06ffadfe1daa071356df52f515fee22137509e8a2e60\"\n    },\n    {\n      \"bytes\": 5266,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\decoded\\\\smali_classes3\\\\com\\\\hozonauto\\\\sr\\\\util\\\\LooperUnityThread.smali\",\n      \"sha256\": \"7c620aa9bfcbdb04c329242728e2814098e76ee148d5c7b95868feb7e56a2079\"\n    },\n    {\n      \"bytes\": 5669,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\f10-queue-LooperUnityThread.smali\",\n      \"sha256\": \"7f8f454a91226e5ea55ce66b882990d4e7ff684d67a3e3ecdb4f612083dbbf75\"\n    },\n    {\n      \"bytes\": 5010,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\decoded\\\\smali_classes3\\\\com\\\\hozonauto\\\\sr\\\\util\\\\LooperUnityThread$1.smali\",\n      \"sha256\": \"5002644c6ae07df76269cea6b790c4530dab7696615b192ca96814fcafaa513c\"\n    },\n    {\n      \"bytes\": 5215,\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\f10-queue-LooperUnityThread$1.smali\",\n      \"sha256\": \"633b9c0dab9f0809d3f7959cffa3b3d97317380329604e3d20e4cb4a49249692\"\n    }\n  ],\n  \"fullLooper\": {\n    \"operations\": [\n      {\n        \"afterSha256\": \"7f8f454a91226e5ea55ce66b882990d4e7ff684d67a3e3ecdb4f612083dbbf75\",\n        \"beforeSha256\": \"7c620aa9bfcbdb04c329242728e2814098e76ee148d5c7b95868feb7e56a2079\",\n        \"editedMethod\": \"sendMessage(Landroid/car/hardware/CarPropertyValue;)V\",\n        \"formalReversePatchExists\": false,\n        \"forwardExact\": true,\n        \"insertionInverseExact\": true,\n        \"owner\": \"Lcom/hozonauto/sr/util/LooperUnityThread;\",\n        \"target\": \"target/decoded/smali_classes3/com/hozonauto/sr/util/LooperUnityThread.smali\"\n      },\n      {\n        \"afterSha256\": \"633b9c0dab9f0809d3f7959cffa3b3d97317380329604e3d20e4cb4a49249692\",\n        \"beforeSha256\": \"5002644c6ae07df76269cea6b790c4530dab7696615b192ca96814fcafaa513c\",\n        \"editedMethod\": \"run()V\",\n        \"formalReversePatchExists\": false,\n        \"forwardExact\": true,\n        \"insertionInverseExact\": true,\n        \"owner\": \"Lcom/hozonauto/sr/util/LooperUnityThread$1;\",\n        \"target\": \"target/decoded/smali_classes3/com/hozonauto/sr/util/LooperUnityThread$1.smali\"\n      }\n    ],\n    \"originalWfullReportDoesNotValidateLaterPackagePostStates\": true,\n    \"static\": {\n      \"boundary\": \"G7 frame/range and G8 field type checks; invoke word slots, wide pairs, local method visibility and result kind. No complete dataflow/receiver-type/protected receiver/ART verification; reflection/JNI/platform ABI are outside these checks.\",\n      \"counts\": {\n        \"booleanFields\": 0,\n        \"invoke\": 27,\n        \"localMembers\": 9,\n        \"methods\": 2,\n        \"wideOperands\": 0\n      },\n      \"errors\": [],\n      \"unresolvedInheritedMembers\": []\n    }\n  },\n  \"geometry\": {\n    \"G05Retained\": true,\n    \"addedFields\": [\n      \"sAvoidZE:F\",\n      \"sBandC0:F\",\n      \"sBandC1:F\",\n      \"sBandC2:F\",\n      \"sBandC3:F\",\n      \"sDbgCnt:I\",\n      \"sDiN:I\",\n      \"sDiX:[F\",\n      \"sDiY:[F\",\n      \"sGridHi:I\",\n      \"sGridLo:I\",\n      \"sHoldCnt:I\",\n      \"sLaneC0:F\",\n      \"sLastXE:F\",\n      \"sLastZE:F\",\n      \"sSobHit:Z\",\n      \"sSobXE:F\",\n      \"sSobZE:F\",\n      \"sUseDecisionInfo:Z\"\n    ],\n    \"addedMethods\": [\n      \"computeBandC0AndStore()V\",\n      \"computeBandC123AndStore(II)V\",\n      \"interpDiY(F)F\",\n      \"makeDecisionPts()V\",\n      \"v19GridClip(Lcom/hozonauto/sr/unity/data/EnvironmentData;)V\",\n      \"debugSRD()V\",\n      \"ssLogDecisionPts(Ljava/lang/String;)V\",\n      \"ssLogGeom()V\"\n    ],\n    \"clinitUnchanged\": true,\n    \"donorRawMethodsExact\": true,\n    \"formalReverseExact\": true,\n    \"forwardExact\": true,\n    \"normalizedNNPr3Retained\": true,\n    \"originalMethods\": 12,\n    \"outsideInverseExact\": true,\n    \"profiles\": [\n      \"full-collection\",\n      \"sr-sample\"\n    ],\n    \"setter\": \"setEnvironmentData(Lap_datatype_package/datatypes/ics/IDT_ADAS_Dataproperties_Struct;)V\",\n    \"setterInsertionInverseExact\": true,\n    \"static\": {\n      \"boundary\": \"G7 frame/range and G8 field type checks; invoke word slots, wide pairs, local method visibility and result kind. No complete dataflow/receiver-type/protected receiver/ART verification; reflection/JNI/platform ABI are outside these checks.\",\n      \"counts\": {\n        \"booleanFields\": 10,\n        \"invoke\": 143,\n        \"localMembers\": 16,\n        \"methods\": 9,\n        \"wideOperands\": 5\n      },\n      \"errors\": [],\n      \"unresolvedInheritedMembers\": []\n    },\n    \"target\": \"target/decoded/smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali\",\n    \"unchangedOriginalMethods\": 11\n  },\n  \"issues\": [],\n  \"kind\": \"independent-shared-geometry-and-full-looper-source-review\",\n  \"pending\": [\n    \"Exact component union/finite permit/package post-state bindings and explicit transactional installation\",\n    \"Original assembly, final DEX and same-artifact verification\",\n    \"Known algorithm and runtime limitations remain open\"\n  ],\n  \"reviewHarnessCorrection\": {\n    \"priorAttemptStoppedBeforeWritingReview\": true,\n    \"reason\": \"An overly narrow review assertion expected array-length adjacent to both if-lez; first accepted donor guard retains append(length) between them. Actual guard before each matching aget is now checked, donor bytes remained exact. No candidate was changed.\"\n  },\n  \"reviewerId\": \"full_entry_review\",\n  \"schemaVersion\": 1,\n  \"scope\": \"Faithful maintenance donor migration only; known ticket07 algorithm defects remain unchanged and open. Shared smali composition is common to both profiles without claiming a new Java algorithm. Passive Looper observations add no collection calls.\",\n  \"subjects\": {\n    \"fullLooperDelta\": {\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\full\\\\FULL-LOOPER-COMPOSITION-DELTA.json\",\n      \"sha256\": \"bb482a2e0945d91f3ead882ce1cdf7d5b0fa416648d9e45f08b3add235db7f06\"\n    },\n    \"geometryAfter\": {\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\EnvironmentData.after.smali\",\n      \"sha256\": \"ab9c6bbcaa0c92081fda76c816abcce98816f37aa7ad9492923bef2ede77628a\"\n    },\n    \"geometryPatch\": {\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\PATCH.json\",\n      \"sha256\": \"5a6db8d5c53e54bd63b27a10741b57545f47f8b4425531069643abfec9446d83\"\n    },\n    \"geometryReceipt\": {\n      \"path\": \"E:\\\\muwindown\\\\.work\\\\version-portability\\\\shared-geometry\\\\RECEIPT.json\",\n      \"sha256\": \"01b80ef976e3d52281a0f8c66cbed5ab30e1cb71d92210f380b3727fd3d1b054\"\n    }\n  }\n}\n")),)
_GEOMETRY_PATCH=V/'shared-geometry/PATCH.json'
_GEOMETRY_PATCH_SHA='5a6db8d5c53e54bd63b27a10741b57545f47f8b4425531069643abfec9446d83'
_GEOMETRY_RECEIPT=V/'shared-geometry/RECEIPT.json'
_GEOMETRY_RECEIPT_SHA='01b80ef976e3d52281a0f8c66cbed5ab30e1cb71d92210f380b3727fd3d1b054'
_GEOMETRY_TARGET='target/decoded/smali_classes3/com/hozonauto/sr/unity/data/EnvironmentData.smali'
_GEOMETRY_BEFORE='216d8af6565b4e4b770179ace36b97364f91033ee8e5db8169b17be5cd090d7e'
_GEOMETRY_AFTER='ab9c6bbcaa0c92081fda76c816abcce98816f37aa7ad9492923bef2ede77628a'

def sha(raw):return hashlib.sha256(raw).hexdigest()

def parse(raw):
    def unique(items):
        out={}
        for k,v in items:require(k not in out,'Duplicate package input key');out[k]=v
        return out
    return json.loads(raw,object_pairs_hook=unique)

def read_binding(roots,item):
    require(isinstance(item,dict) and set(item)=={'root','path','sha256'} and item['root'] in roots,'Exact package input binding required')
    require(isinstance(item['sha256'],str) and re.fullmatch('[0-9a-f]{64}',item['sha256']),'Invalid package input digest')
    raw=checked(Path(roots[item['root']]),item['path']).read_bytes()
    require(sha(raw)==item['sha256'],'Package input changed: '+item['path'])
    return raw

def source_role(path):return 'host' if path.startswith(('smali/','smali_classes')) and path.endswith('.smali') else 'resource'

def evidence_rows(spec,item):
    rows=[row for row in spec['files'] if row['root']==item['root'] and row['path']==item['path']]
    require(rows==[{**item,'role':'evidence','phases':['assembly'],'action':'read','destination':None}],
            'Package evidence requires exactly one assembly read')

def load_stock(spec,contract):
    if _r121_contract(contract):
        return _r121_load_stock(spec,contract)
    sr=contract.get('profileId')==SR_PROFILE if isinstance(contract,dict) else False
    full=contract.get('profileId')==FULL_PROFILE if isinstance(contract,dict) else False
    require(isinstance(contract,dict) and set(contract)==({'schemaVersion','purpose','targetBase','stockApkSha256','profileId','enhancementId',
            'root','inventory','reception','validator','changes','tools','featureReport','generatedTargets','stockOriginal'} | ({'components'} if sr or full else set())),'Exact stock decoded policy fields differ')
    require(contract['schemaVersion']==1 and contract['purpose']=='package-assembly' and contract['targetBase']==OLD
            and contract['stockApkSha256']==STOCK and (contract['profileId'],contract['enhancementId']) in (('music-enhancement',ID),(SR_PROFILE,SR_ID),(FULL_PROFILE,FULL_ID)),
            'Only exact old music OEM assembly supported')
    require(spec['scopeId']==contract['profileId'] and contract['root'] in spec['roots'],'Stock root/scope differs')
    stock_root=plain(Path(spec['roots'][contract['root']]))
    require(stock_root.is_absolute() and stock_root.resolve()==(V/'decoded').resolve() and stock_root.is_dir(),'Exact original decoded root required')
    roots={P.resolve(),V.resolve(),(V/'decoded').resolve(),RECEPTION.parent.resolve(),(FULL_FEATURE_ROOT if full else SR_FEATURE_ROOT if sr else FEATURE_ROOT).resolve(),(FULL_GENERATED if full else SR_GENERATED if sr else GENERATED).parent.resolve(),STOCK_APK.parent.resolve()}
    require(all(plain(Path(path)).resolve() in roots for path in spec['roots'].values()
                if Path(path).resolve()!=Path(spec['roots'].get('control','')).resolve()),'Unknown package input root')
    original=contract['stockOriginal'];require(set(original)=={'root','path','sha256'} and original['sha256']==STOCK,'Exact stock original reference required')
    require(checked(Path(spec['roots'][original['root']]),original['path']).resolve()==STOCK_APK.resolve(),
            'Original APK must be the fixed old stock; author/signature reference root stays separate')
    evidence_rows(spec,original)  # Original resolver, not this policy, hashes the APK.
    refs=[('inventory',OEM,OEM_SHA),('reception',RECEPTION,RECEPTION_SHA),('validator',V/'oem_comparison.py',VALIDATOR_SHA)]
    loaded={}
    for key,path,expected in refs:
        item=contract[key]
        require(item['sha256']==expected and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==path.resolve(),
                'Stock evidence source differs: '+key)
        evidence_rows(spec,item);loaded[key]=read_binding(spec['roots'],item)
    receipt=parse(loaded['reception'])
    require(receipt.get('status')=='accepted-original-complete-first-oem-comparison-record','Original OEM producer reception missing')
    import oem_comparison
    require(sha(Path(oem_comparison.__file__).read_bytes())==VALIDATOR_SHA,'Original typed OEM validator changed')
    files=oem_comparison.validate_oem_record(parse(loaded['inventory']),{})
    require(len({relative(k).casefold() for k in files})==len(files),'OEM paths collide on Windows')
    require(isinstance(contract['tools'],dict) and set(contract['tools'])==TOOL_NAMES,'Exact original-entry tool set required')
    for name,item in contract['tools'].items():
        raw=read_binding(spec['roots'],item)
        if name in ('scope_source.py','target_bases.py','isolation_workspace.py','input_scope.py','package_inputs.py','oem_comparison.py','logging_base_inputs.py'):
            module=sys.modules.get(Path(name).stem)
            require((module is None and name in ('scope_source.py','target_bases.py'))
                    or (module is not None and Path(module.__file__).read_bytes()==raw),
                    'Prepare and materializer entry modules differ: '+name)
    return files

def _geometry_evidence(spec,path,digest):
    require(isinstance(digest,str) and re.fullmatch('[0-9a-f]{64}',digest),
            'Actual independently accepted geometry evidence pin is still missing')
    require(path.is_absolute() and path.resolve().is_relative_to(V.resolve()),
            'Geometry evidence must stay in the exact external version root')
    rows=[row for row in spec['files']
          if checked(Path(spec['roots'][row['root']]),row['path']).resolve()==path.resolve()]
    require(len(rows)==1,'Geometry evidence needs one exact provider: '+str(path))
    item={key:rows[0][key] for key in ('root','path','sha256')}
    require(item['sha256']==digest,'Geometry evidence provider digest differs')
    evidence_rows(spec,item)
    return parse(read_binding(spec['roots'],item))

def _geometry_components(spec,contract,out,report):
    require(contract['profileId']==_GEOMETRY_PROFILE and spec['scopeId']==_GEOMETRY_PROFILE
            and contract['targetBase']==OLD and contract['stockApkSha256']==STOCK,
            'Geometry component branch is restricted to the selected exact old profile')
    require(isinstance(_GEOMETRY_COMPONENTS_SHA,str)
            and re.fullmatch('[0-9a-f]{64}',_GEOMETRY_COMPONENTS_SHA)
            and isinstance(_GEOMETRY_ACCEPTANCE_RECORDS,tuple) and _GEOMETRY_ACCEPTANCE_RECORDS,
            'Geometry data and actual independent review bindings are pending; execution refused')
    # Each fixed parsed review is a source literal populated only after independent
    # acceptance. Matching a self-authored proposal or a runtime flag cannot pass.
    for path,digest,expected in _GEOMETRY_ACCEPTANCE_RECORDS:
        require(isinstance(expected,dict) and type(expected.get('schemaVersion')) is int
                and expected['schemaVersion']==1
                and expected.get('kind')=='independent-shared-geometry-and-full-looper-source-review'
                and expected.get('decision')=='accepted-source-engineering-only'
                and expected.get('reviewerId')=='full_entry_review'
                and expected.get('checkCount')==156 and expected.get('issues')==[],
                'Fixed geometry independent review record must have no issues')
        require(_geometry_evidence(spec,Path(path),digest)==expected,
                'Actual geometry independent review record differs')
    changes=contract['changes']
    require(changes['sha256']==_GEOMETRY_CHANGES_SHA
            and checked(Path(spec['roots'][changes['root']]),changes['path']).resolve()==_GEOMETRY_CHANGES.resolve(),
            'Geometry union must use its exact separately pinned changes input')
    full=_GEOMETRY_SLOT=='full'
    parent_path=FULL_COMPONENTS if full else SR_COMPONENTS
    parent_sha=FULL_COMPONENTS_SHA if full else SR_COMPONENTS_SHA
    parent=_geometry_evidence(spec,parent_path,parent_sha)
    item=contract['components']
    require(item['sha256']==_GEOMETRY_COMPONENTS_SHA
            and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==_GEOMETRY_COMPONENTS.resolve(),
            'Only the exact new geometry component union is supported')
    component=_geometry_evidence(spec,_GEOMETRY_COMPONENTS,_GEOMETRY_COMPONENTS_SHA)
    require(component['targetBase']==OLD and component['profile']==_GEOMETRY_PROFILE
            and component['stockApkSha256']==STOCK,'Geometry union identity differs')
    for family in ('generated','sourceOnlyOperations','packageEntryOperations'):
        require(component[family]==parent[family],'Geometry must retain every original '+family+' object')
    previous=parent['decodedOperations']
    require(component['decodedOperations'][:len(previous)]==previous,
            'Geometry must preserve every original decoded operation in its original order')
    additions=component['decodedOperations'][len(previous):]
    expected_additions={_GEOMETRY_TARGET:(_GEOMETRY_BEFORE,_GEOMETRY_AFTER)}
    patches=_geometry_evidence(spec,_GEOMETRY_PATCH,_GEOMETRY_PATCH_SHA)
    receipt=_geometry_evidence(spec,_GEOMETRY_RECEIPT,_GEOMETRY_RECEIPT_SHA)
    require(type(patches['schemaVersion']) is int and patches['schemaVersion']==1
            and patches['kind']=='shared-oldstock-geometry-exact-patches'
            and patches['target']==_GEOMETRY_TARGET and patches['profiles']==['full-collection','sr-sample'],
            'Fixed shared geometry patch identity differs')
    require(patches['forward']['schemaVersion']==1 and patches['forward']['kind']=='smali'
            and patches['forward']['beforeSha256']==_GEOMETRY_BEFORE
            and patches['forward']['afterSha256']==_GEOMETRY_AFTER
            and patches['reverse']['beforeSha256']==_GEOMETRY_AFTER
            and patches['reverse']['afterSha256']==_GEOMETRY_BEFORE
            and receipt['after']['sha256']==_GEOMETRY_AFTER
            and receipt['patch']['sha256']==_GEOMETRY_PATCH_SHA,
            'Fixed shared geometry source/reverse binding differs')
    require(out[_GEOMETRY_TARGET.casefold()]['patch']==patches['forward'],
            'Geometry operation must use the original exact forward patch once')
    if full:
        donor=_geometry_evidence(spec,V/'F10-QUEUE-PATCHES.json',
                                '25139458348a321ededebc0260a7daa0c9f253a6e4329c2b4dcee7262c47dbc2')
        looper=_geometry_evidence(spec,V/'full/FULL-LOOPER-COMPOSITION-DELTA.json',
                                 'bb482a2e0945d91f3ead882ce1cdf7d5b0fa416648d9e45f08b3add235db7f06')
        selected=(
            ('target/decoded/smali_classes3/com/hozonauto/sr/util/LooperUnityThread.smali',
             '7c620aa9bfcbdb04c329242728e2814098e76ee148d5c7b95868feb7e56a2079',
             '7f8f454a91226e5ea55ce66b882990d4e7ff684d67a3e3ecdb4f612083dbbf75',1),
            ('target/decoded/smali_classes3/com/hozonauto/sr/util/LooperUnityThread$1.smali',
             '5002644c6ae07df76269cea6b790c4530dab7696615b192ca96814fcafaa513c',
             '633b9c0dab9f0809d3f7959cffa3b3d97317380329604e3d20e4cb4a49249692',2))
        require(len(looper['changes'])==2,'Full shared Looper authority differs')
        for index,(path,before,after,pointer) in enumerate(selected):
            source=donor['changes'][pointer];bound=looper['changes'][index]
            require(source['path']==bound['path']==path
                    and source['beforeSha256']==bound['beforeSha256']==before
                    and source['afterSha256']==bound['afterSha256']==after
                    and out[path.casefold()]['patch']==source['patch'],
                    'Full Looper addition must use the original reviewed shared patch once')
            expected_additions[path]=(before,after)
    require(len(additions)==len(expected_additions)
            and len({row['path'] for row in additions})==len(additions)
            and {row['path']:(row['beforeSha256'],row['afterSha256']) for row in additions}==expected_additions
            and all(row['action']=='edit' for row in additions),
            'Only the exact new geometry and selected shared Looper edits may be appended')
    families=(component['decodedOperations']+component['generated']+component['sourceOnlyOperations']
              if full else component['decodedOperations']+component['packageEntryOperations']
              +component['generated']+component['sourceOnlyOperations'])
    expected={}
    for row in families:
        key=relative(row['path']).casefold()
        require(key not in expected,'Geometry union paths collide')
        expected[key]=(row['action'],row['beforeSha256'],row['afterSha256'])
    decoded={key:value for key,value in expected.items() if key.startswith('target/decoded/')}
    require(len(expected)==(323 if full else 66) and len(decoded)==(322 if full else 65)
            and sum(value[0]=='edit' for value in decoded.values())==(33 if full else 18)
            and sum(value[0]=='add' for value in decoded.values())==(289 if full else 47),
            'Geometry exact finite union/count/action authority differs')
    require({key:(row['action'],row.get('beforeSha256'),row['afterSha256']) for key,row in out.items()}==expected,
            'Geometry changes differ from the independently accepted exact component union')
    if full:
        require(len(component['decodedOperations'])==56 and len(component['generated'])==266
                and len(component['sourceOnlyOperations'])==1 and len(component['packageEntryOperations'])==2,
                'Full geometry component families differ')
        source='src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java'.casefold()
        require({key for key in expected if key.startswith('src/')}=={source}
                and expected[source][0]=='edit','Full source repair authority differs')
        for alias in component['packageEntryOperations']:
            key=relative(alias['path']).casefold()
            require(alias.get('extraDecodedOperation') is False and alias.get('alreadyInFullGenerationInput') is True
                    and key in decoded and decoded[key]==(alias['action'],alias['beforeSha256'],alias['afterSha256']),
                    'Full package entry must still alias an existing selected decoded operation')
        require(len(report['sources'])==54 and len(report['adapterSources'])==2
                and len(report['preservedHostClasses'])==90
                and report['featureProfileSelection']['profileId']==FULL_PROFILE
                and report['featureProfileSelection']['overlaySources']==[],
                'Original Full generation evidence must remain 54+2/266/90 without Timing')
    else:
        require(len(component['decodedOperations'])==39 and len(component['generated'])==24
                and len(component['sourceOnlyOperations'])==1 and len(component['packageEntryOperations'])==2,
                'SR geometry component families differ')

def change_map(spec,contract,files):
    if _r121_contract(contract):
        return _r121_change_map(spec,contract,files)
    data=parse(read_binding(spec['roots'],contract['changes']))
    require(data.get('profileId')==contract['profileId'] and isinstance(data.get('changes'),list) and data['changes'],
            'Exact nonempty old music enhancement operations required')
    out={}
    for row in data['changes']:
        path=relative(row['path']);require(path.startswith(('target/decoded/','src/')),'Package operation outside source/decoded')
        require(path.casefold() not in out and row['action'] in ('edit','add'),'Duplicate/remove package operation refused')
        require(re.fullmatch('[0-9a-f]{64}',row.get('afterSha256','')),'Package operation after digest missing')
        if path.startswith('target/decoded/'):
            old=files.get(path[len('target/decoded/'):])
            require(row.get('beforeSha256')==old and (row['action']=='add')==(old is None),'Package operation OEM preimage differs')
        out[path.casefold()]=row
    sr=contract['profileId']==SR_PROFILE
    full=contract['profileId']==FULL_PROFILE
    evidence=([('featureReport',FULL_FEATURE_REPORT,FULL_FEATURE_REPORT_SHA),('generatedTargets',FULL_GENERATED,FULL_GENERATED_SHA)] if full else [('featureReport',SR_FEATURE_REPORT,SR_FEATURE_REPORT_SHA),('generatedTargets',SR_GENERATED,SR_GENERATED_SHA)] if sr else [('featureReport',FEATURE_REPORT,FEATURE_REPORT_SHA),('generatedTargets',GENERATED,GENERATED_SHA)])
    for name,path,digest in evidence:
        ref=contract[name]
        require(ref['sha256']==digest and checked(Path(spec['roots'][ref['root']]),ref['path']).resolve()==path.resolve(),
                'Only actual fixed first feature evidence supported: '+name)
        evidence_rows(spec,ref)
    report=parse(read_binding(spec['roots'],contract['featureReport']))
    generated=parse(read_binding(spec['roots'],contract['generatedTargets']))
    require(report.get('schema')=='feature-generation-report-v1' and report.get('status')=='passed','Actual feature report not passed')
    require(isinstance(generated,dict) and len(generated)==(266 if full else 24 if sr else 246),'Exact first feature generated family required')
    for path,digest in generated.items():
        key=relative(path).casefold();require(path.startswith('target/decoded/') and re.fullmatch('[0-9a-f]{64}',digest),'Invalid generated target map')
        require(key in out and out[key]['afterSha256']==digest,'Package must include every exact installed generated output')
    item=contract.get('components')
    geometry=(contract['profileId']==_GEOMETRY_PROFILE and isinstance(item,dict)
              and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==_GEOMETRY_COMPONENTS.resolve())
    if geometry:_geometry_components(spec,contract,out,report)
    if sr and not geometry:
        item=contract['components']
        require(item['sha256']==SR_COMPONENTS_SHA and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==SR_COMPONENTS.resolve(),
                'SR assembly requires exact accepted finite component source')
        evidence_rows(spec,item)
        component=parse(read_binding(spec['roots'],item));expected={}
        for row in component['decodedOperations']+component['packageEntryOperations']+component['generated']+component['sourceOnlyOperations']:
            key=relative(row['path']).casefold()
            require(key not in expected,'SR component paths collide')
            expected[key]=(row['action'],row['beforeSha256'],row['afterSha256'])
        require(len(expected)==65 and len([p for p in expected if p.startswith('target/decoded/')])==64,
                'SR exact 64 decoded plus one Timing source component required')
        require({key:(row['action'],row.get('beforeSha256'),row['afterSha256']) for key,row in out.items()}==expected,
                'SR package operations differ from fixed 64 decoded and one source finite authority')
    if full and not geometry:
        item=contract['components']
        require(item['sha256']==FULL_COMPONENTS_SHA and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==FULL_COMPONENTS.resolve(),
                'Full assembly requires exact accepted finite component source')
        evidence_rows(spec,item)
        component=parse(read_binding(spec['roots'],item));expected={}
        require(component['targetBase']==OLD and component['profile']==FULL_PROFILE and component['stockApkSha256']==STOCK,
                'Full finite component base/profile differs')
        for row in component['decodedOperations']+component['generated']+component['sourceOnlyOperations']:
            key=relative(row['path']).casefold()
            require(key not in expected,'Full component paths collide')
            expected[key]=(row['action'],row['beforeSha256'],row['afterSha256'])
        decoded={key:value for key,value in expected.items() if key.startswith('target/decoded/')}
        sources={key:value for key,value in expected.items() if key.startswith('src/')}
        require(len(expected)==320 and len(decoded)==319
                and sum(value[0]=='edit' for value in decoded.values())==30
                and sum(value[0]=='add' for value in decoded.values())==289,
                'Full exact 319 decoded finite component union required')
        source='src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java'.casefold()
        require(set(sources)=={source} and sources[source][0]=='edit',
                'Full only permits the received SourceCard source repair')
        require(len(component['decodedOperations'])==53 and len(component['generated'])==266
                and len(component['sourceOnlyOperations'])==1 and len(component['packageEntryOperations'])==2,
                'Full finite component families differ')
        for alias in component['packageEntryOperations']:
            key=relative(alias['path']).casefold()
            require(alias.get('extraDecodedOperation') is False and alias.get('alreadyInFullGenerationInput') is True
                    and key in decoded and decoded[key]==(alias['action'],alias['beforeSha256'],alias['afterSha256']),
                    'Full package entry must alias an already selected decoded operation')
        require({key:(row['action'],row.get('beforeSha256'),row['afterSha256']) for key,row in out.items()}==expected,
                'Full package operations differ from received 319 decoded and SourceCard source authority')
        require(len(report['sources'])==54 and len(report['adapterSources'])==2 and len(report['preservedHostClasses'])==90
                and report['featureProfileSelection']['profileId']==FULL_PROFILE
                and report['featureProfileSelection']['overlaySources']==[],
                'Full actual 54+2 feature sources, 90 preserved hosts and no Timing required')
    return out

def validate_stock_rows(spec,contract,files,changes,prepared):
    """Pure map checks; the original resolver/materializer alone hashes OEM payloads."""
    root=contract['root'];rows=[row for row in spec['files'] if row['root']==root]
    require(len(rows)==len(files),'Complete stock inventory provider count differs')
    seen=set();allowed=set();targets={}
    for row in spec['files']:
        if row['action']=='copy':
            key=row['destination'].casefold();require(key not in targets,'Duplicate assembled destination');targets[key]=row
    for row in rows:
        path=relative(row['path']);key=path.casefold();require(path in files and key not in seen,'Extra/missing/repeated stock path')
        seen.add(key);dest='target/decoded/'+path;op=changes.get(dest.casefold())
        require(row['sha256']==files[path] and row['role']==source_role(path) and row['phases']==['assembly'],'Stock hash/role/phase differs')
        if prepared and op:
            require(row['action']=='read' and row['destination'] is None,'Changed stock input must remain a read reference')
            after=targets.get(dest.casefold())
            require(after is not None and after['sha256']==op['afterSha256'],'Exact changed stock target missing')
        else:
            require(row['action']=='copy' and row['destination']==dest,'Stock copy must keep exact decoded suffix')
            allowed.add(path)
    require(seen=={p.casefold() for p in files},'Stock inventory coverage incomplete')
    if prepared:
        for key,row in targets.items():
            if key.startswith('target/decoded/') and row['root']!=root:
                op=changes.get(key);require(op is not None and row['sha256']==op['afterSha256'],'Unapproved decoded override/addition')
        for key,op in changes.items():
            require(key in targets and targets[key]['sha256']==op['afterSha256'],'Approved enhancement output absent')
    return allowed

def trusted_stock(spec,policy):
    if _r121_contract(policy.get('exactStockDecoded')):
        _r121_trusted(spec,policy)
    c=policy['exactStockDecoded'];files=load_stock(spec,c)
    require(all(row['phases']==['assembly'] for row in spec['files']),'Package purpose is assembly-only')
    rule=policy['roots'].get(c['root'])
    require(rule is not None and rule['role']=='frozen-project' and rule['workProjectException'] is True,'Stock root privilege differs')
    changes=change_map(spec,c,files)
    allowed=validate_stock_rows(spec,c,files,changes,True)
    for name,item in c['tools'].items():
        rows=[row for row in spec['files'] if row['root']==item['root'] and row['path']==item['path']]
        require(rows==[{**item,'role':'tool','phases':['assembly'],'action':'read','destination':None}],
                'Entry tool needs one exact assembly read')
        copies=[row for row in spec['files'] if row['action']=='copy' and row['destination']=='scripts/'+name]
        require(len(copies)==1 and copies[0]['sha256']==item['sha256'] and copies[0]['role']=='tool','Exact future entry tool provider missing')
    return {c['root']:allowed}

def prepare_selection(root,target_base,slot,*,catalog_root,catalog_path,catalog_sha256):
    if _r121_prepare_requested(slot,catalog_root,catalog_path):
        return _r121_prepare_selection(root,target_base,slot,catalog_root=catalog_root,catalog_path=catalog_path,catalog_sha256=catalog_sha256)
    import target_bases as b
    require(slot in ('music','sr','full') and target_base==OLD,'Package assembly supports only exact old music')
    require(all(v is not None for v in (catalog_root,catalog_path,catalog_sha256)),'Explicit package catalog required')
    external=plain(Path(catalog_root));root=plain(Path(root))
    require(external.is_absolute() and external.resolve()==V.resolve() and external.is_dir() and external.resolve()!=root.resolve(),
            'Exact external package catalog root required')
    require(Path(__file__).resolve().is_relative_to(external.resolve()),'External package helper escaped root')
    require(catalog_path==('metadata/full-package-base-catalog.json' if slot=='full' else 'metadata/sr-package-base-catalog.json' if slot=='sr' else 'metadata/package-base-catalog.json') and re.fullmatch('[0-9a-f]{64}',catalog_sha256),'Exact package catalog binding required')
    cat=checked(external,catalog_path);raw=cat.read_bytes();require(sha(raw)==catalog_sha256,'Package catalog changed')
    selection=b.select_base(cat,target_base,slot,for_prepare=False);catalog=b.record(raw);base=catalog['bases'][OLD]
    require(base['prepareReady'][slot] is False and selection['stockApkSha256']==STOCK,'Assembly cannot declare whole music ready')
    binding=base.get('managedEntryContracts',{}).get('package-assembly',{}).get(slot)
    require(isinstance(binding,dict) and set(binding)=={'path','sha256'} and relative(binding['path']).startswith('metadata/full-package-managed-inputs/' if slot=='full' else 'metadata/sr-package-managed-inputs/' if slot=='sr' else 'metadata/package-managed-inputs/'),
            'Pinned package input contract missing')
    if slot==_GEOMETRY_SLOT:
        require(binding['path']==_GEOMETRY_ENTRY,'Geometry successor requires its exact new managed entry')
    entry=checked(external,binding['path']).read_bytes();require(sha(entry)==binding['sha256'],'Package entry changed')
    c=b.record(entry)
    require(set(c)=={'schemaVersion','targetBase','stockApkSha256','profileId','enhancementId','adapterRevision','purpose','ready','target','inputRoots','profileInputs','catalogs','snapshotInputs'},
            'Package entry fields differ')
    require(c['schemaVersion']==1 and c['purpose']=='package-assembly' and c['ready'] is True,'Package assembly inputs not ready')
    for field in ('targetBase','stockApkSha256','profileId','enhancementId','adapterRevision'):require(c[field]==selection[field],'Package base identity differs')
    roots=c['inputRoots'];require(isinstance(roots,dict) and 'project' in roots and 'control' not in roots,'Package exact input roots missing')
    for name,rule in roots.items():
        require(re.fullmatch('[a-z][a-z0-9-]{0,31}',name) and set(rule)=={'path','role','workProjectException'},'Invalid package root rule')
        path=plain(Path(rule['path']));work='.work' in {p.casefold() for p in path.parts}
        require(path.is_absolute() and path.is_dir() and type(rule['workProjectException']) is bool
                and rule['workProjectException']==work and rule['role']==('frozen-project' if work else 'maintenance-project'),'Package root privilege differs')
    require(Path(roots['project']['path']).resolve()==root.resolve(),'Package maintenance root differs')
    names=[name for name,rule in roots.items() if Path(rule['path']).resolve()==external.resolve()]
    require(len(names)==1 and names[0]!='project','Unique external package root required');name=names[0]
    require(set(c['profileInputs'])=={'descriptor','scopeSource','plan','config','aep','changes'} and set(c['catalogs'])=={'sources','adapter','partition','packageInputs'},'Exact package declarations differ')
    selection.update(purpose='package-assembly',target=c['target'],allowedPhases=['assembly'],inputRoots=roots,profileInputs=c['profileInputs'],contracts=c['catalogs'],snapshotInputs=c['snapshotInputs'],
                     entryContract={'root':name,**binding},catalog={'root':name,'path':catalog_path,'sha256':catalog_sha256},externalCatalog={'root':name,'manualOnly':True})
    for item in [*selection['profileInputs'].values(),*selection['contracts'].values()]:
        if item is not None:b.input_bytes(selection,item)
    require(slot!='sr' or selection['contracts']['adapter'] is None,'SR assembly cannot select music adapters')
    package=b.record(b.input_bytes(selection,selection['contracts']['packageInputs']))
    require(set(package)=={'schemaVersion','purpose','ready','targetBase','stockApkSha256','profile','changesSha256','stockDecoded','featureReport','generatedTargets','buildBaseline','stockOriginal'},'Package purpose fields differ')
    require(package['schemaVersion']==1 and package['purpose']=='package-assembly' and package['ready'] is True
            and package['targetBase']==OLD and package['stockApkSha256']==STOCK and package['profile']==selection['profileId']
            and package['changesSha256']==selection['profileInputs']['changes']['sha256'],'Package exact purpose differs')
    require(package['stockDecoded']['changes']==selection['profileInputs']['changes'],'Package changes policy differs')
    require(all(package['stockDecoded'][key]==package[key] for key in ('featureReport','generatedTargets','stockOriginal')),'Package evidence bindings differ')
    for key in ('featureReport','generatedTargets','buildBaseline'):b.input_bytes(selection,package[key])
    selection['stockDecoded']=package['stockDecoded']
    require(isinstance(selection['snapshotInputs'],list) and len(selection['snapshotInputs'])<=64,'Package only permits finite small entry snapshots')
    total=0;seen=set()
    for item in selection['snapshotInputs']:
        require(set(item)=={'source','destination','role'} and item['role']=='tool','Package snapshots are entry tools only')
        path=relative(item['destination']);require(path.startswith('scripts/') and path.casefold() not in seen,'Package tool destination differs');seen.add(path.casefold())
        data=b.input_bytes(selection,item['source']);total+=len(data)
        require(len(data)<=2097152 and total<=8388608,'Package tool snapshot budget exceeded')
    require(sha(cat.read_bytes())==catalog_sha256,'Package catalog changed while reading')
    return selection

def validate_profile(selection,descriptor,plan,config,meta,changes,template):
    import target_bases as b
    # Reuse all original profile identity/config/provider checks, without turning
    # this purpose into a ready whole profile or invoking managed lifecycle.
    b.validate_profile({**selection,'purpose':'profile'},descriptor,plan,config,meta,changes,template)
    require(plan.get('reviewed') is False and plan.get('releaseReady') is False and plan.get('runtimeVerified') is False,'Package draft cannot authorize release/runtime')
    spec={**template,'roots':{name:rule['path'] for name,rule in selection['inputRoots'].items()},'scopeId':selection['profileId']};spec.pop('rootSlots')
    files=load_stock(spec,selection['stockDecoded']);ops=change_map(spec,selection['stockDecoded'],files)
    validate_stock_rows(spec,selection['stockDecoded'],files,ops,False)
    from baseline_patch import apply
    for row in changes['changes']:
        path=relative(row['path']);providers=[r for r in template['files'] if r['action']=='copy' and r['destination']==path]
        if row['action']=='edit':
            require(len(providers)==1 and providers[0]['sha256']==row['beforeSha256'],'Package edit exact preimage missing')
            require(sha(apply(read_binding(spec['roots'],{key:providers[0][key] for key in ('root','path','sha256')}),row['patch']))==row['afterSha256'],'Package exact patch differs')
        else:
            require(not providers and row.get('beforeSha256') is None,'Package addition already exists')
            source={'root':row['source'].get('root','project'),'path':row['source']['path'],'sha256':row['source']['sha256']}
            require(sha(read_binding(spec['roots'],source))==row['afterSha256'],'Package addition source differs')
            require(any(r=={**source,'role':r['role'],'phases':['assembly'],'action':'read','destination':None} for r in template['files']),'Package addition exact assembly read absent')
    package=b.record(b.input_bytes(selection,selection['contracts']['packageInputs']))
    for key in ('featureReport','generatedTargets'):evidence_rows(spec,package[key])
    baseline=b.record(b.input_bytes(selection,package['buildBaseline']))
    require(baseline['preflight']['compatibility']==meta['compatibility'] and meta['compatibility']['stockApkSha256']==STOCK,
            'Actual old build baseline and metadata compatibility must agree')
    item=package['buildBaseline']
    providers=[r for r in template['files'] if r['action']=='copy' and r['destination']=='metadata/build-baseline.json']
    require(len(providers)==1 and all(providers[0][k]==item[k] for k in ('root','path','sha256'))
            and providers[0]['role']=='configuration' and providers[0]['phases']==['assembly'],
            'One exact old build-baseline provider required')

# Exact r121 official assembly successor; no producer or release permission.
# Exact SR passive-diagnostic successor. Original branches remain below/above.
_DIAG_WORKSPACE = Path('E:/muwindown/.work/sr-diagnostic/package-output/sr-sample-workspace')
_DIAG_CONTROL = Path('E:/muwindown/.work/sr-diagnostic/package-control')
_DIAG_CATALOG_ROOT = Path('E:/muwindown/.work/sr-diagnostic/entry/package-next')
_DIAG_GENERATION_CONTROL = Path('E:/muwindown/.work/sr-diagnostic/control')
_DIAG_ASSEMBLY_DATA_ROOT = Path('E:/muwindown/.work/sr-diagnostic/control/assembly-data')
_DIAG_GENERATION_ROOT = Path('E:/muwindown/.work/sr-diagnostic/output/sr-sample-workspace')
_DIAG_SOURCE_ROOT = Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/package-source-r2-20261129')
_DIAG_COMPONENT_ROOT = Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/package-wiring-r1-20261129')
_DIAG_COMPONENT = _DIAG_COMPONENT_ROOT / 'COMPONENTS.candidate.json'
_DIAG_COMPONENT_SHA = '421ffd07bcf8e48840daacd252cc6996ce402a12559b219f4142ab3c37b2d424'
_DIAG_CHANGES_PATH = 'metadata/package-managed-inputs/sr-diagnostic/changes.json'
_DIAG_CHANGES = _DIAG_ASSEMBLY_DATA_ROOT / _DIAG_CHANGES_PATH
_DIAG_AUTHORED_CHANGES = _DIAG_SOURCE_ROOT / 'changes.candidate.json'
_DIAG_CHANGES_SHA = '6473ce0d8f4a42bd198dd51fb4907fa22137e4a5547a478c1fd5450af1050e42'
_DIAG_REPORT = _DIAG_GENERATION_ROOT / '.work/feature-generation-gs7e33xt/report.json'
_DIAG_REPORT_SHA = 'b7ce3a777438bfafeebe4a4f615984be95bfb5541e2750d7a11228aaae45fbcf'
_DIAG_MAP = _DIAG_GENERATION_CONTROL / 'feature-generation.generated-target-map.json'
_DIAG_MAP_SHA = '1ead1bc2979277fd4cef8335a5253c67099400178b98fb9185a436fb2a11b545'
_DIAG_OUTPUT_REVIEW = _DIAG_GENERATION_CONTROL / 'FEATURE-GENERATION-OUTPUT-INDEPENDENT-REVIEW.json'
_DIAG_OUTPUT_REVIEW_SHA = '8ddf0e10d3670b30097e94c4a7d90879705cfbbd367cc36d74add259c5f278a0'
_CONNECT_SOURCE = Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available')
_CONNECT_DATA = Path('E:/muwindown/.work/sr-diagnostic/control')
_CONNECT_WORKSPACE = Path('E:/muwindown/.work/r121/sr-sample-workspace')
_CONNECT_CONTROL = Path('E:/muwindown/.work/r121-control-sr')
_CONNECT_COMPONENT = 'connection-fix.components.json'
_CONNECT_CHANGES = 'metadata/package-managed-inputs/r121-sr/changes.json'
_CONNECT_MAP = 'connection-fix.generated-target-map.json'
_CONNECT_HOSTS = _CONNECT_SOURCE/'host-patches.raw-bound.json'
_CONNECT_HOSTS_SHA = 'a5421057a95c6c96ff4da5d55d617c5187d8167748e132a741887f8e4541224f'
_CONNECT_FAMILY = _CONNECT_SOURCE/'family-generation/generation.json'
_CONNECT_FAMILY_SHA = '2b4e9634edfa1064c439a30ba6264e82b17d613b67a8c8384fa9c1a73bf70f06'
_CONNECT_JAVA = _CONNECT_SOURCE/'LegacySrUiConnection.raw-bound.java'
_CONNECT_JAVA_SHA = 'de0df08739d26cd122033ee567665e6a1afcc13097c1c128c25eaf79039844c7'

def _connect_requested(contract):
    return (isinstance(contract,dict) and contract.get('profileId')==SR_PROFILE
            and isinstance(contract.get('components'),dict)
            and contract['components'].get('path')==_CONNECT_COMPONENT)

def _connect_roots(spec):
    return _r121_roots(spec,SR_PROFILE)

def _connect_fixed(spec,path,digest,*,json_value=True):
    target=str(path.absolute()).casefold()
    rows=[r for r in spec['files'] if str((Path(spec['roots'][r['root']])/r['path']).absolute()).casefold()==target]
    require(len(rows)==1,'One exact connection evidence provider required: '+str(path))
    item={k:rows[0][k] for k in ('root','path','sha256')}
    require(item['sha256']==digest and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==path.resolve(),
            'Connection evidence path/SHA differs')
    evidence_rows(spec,item)
    raw=read_binding(spec['roots'],item)
    return parse(raw) if json_value else raw

def _connect_bound(spec,item,path):
    require(checked(Path(spec['roots'][item['root']]),item['path']).resolve()==path.resolve(), 'Connection data path differs')
    evidence_rows(spec,item)
    return parse(read_binding(spec['roots'],item))

def _connect_change_map(spec,contract,out,files):
    _connect_roots(spec)
    # Preserve the independently received complete 68-operation baseline, including Timing.
    parent=_connect_fixed(spec,_DIAG_AUTHORED_CHANGES,_DIAG_CHANGES_SHA)
    require(parent['profileId']==SR_PROFILE and len(parent['changes'])==68,'Connection parent operation union differs')
    expected={relative(r['path']).casefold():(r['action'],r.get('beforeSha256'),r['afterSha256']) for r in parent['changes']}
    require(len(expected)==68,'Duplicate parent operation')
    hosts=_connect_fixed(spec,_CONNECT_HOSTS,_CONNECT_HOSTS_SHA)
    java=_connect_fixed(spec,_CONNECT_JAVA,_CONNECT_JAVA_SHA,json_value=False)
    require(java.startswith(b'package com.hozonauto.multiwindow.roadtest;'),'Connection Java owner differs')
    family=_connect_fixed(spec,_CONNECT_FAMILY,_CONNECT_FAMILY_SHA)
    require(family['classCount']==family['outputOwnerCount']==17 and family['compiledDexOwnerClosureEqual'] is True
            and family['compileOnlyStubInDex'] is False and family['minApi']==28,'Actual connection family generation differs')
    targets={
      'AdasToSysUIDispatcher':'smali/com/hozonauto/adas/AdasToSysUIDispatcher.smali',
      'RoadTestReceiver':'smali_classes2/com/hozonauto/multiwindow/roadtest/RoadTestReceiver.smali',
      'AdasToggleClickListener':'smali_classes2/com/hozonauto/multiwindow/roadtest/AdasToggleClickListener.smali',
      'DrivingStatusHelper':'smali/com/hozonauto/adas/DrivingStatusHelper.smali',
      'IntelligenceDrivingManager':'smali/com/hozonauto/adas/IntelligenceDrivingManager.smali',
      'IntelligenceDrivingManagerCallback':'smali/com/hozonauto/adas/IntelligenceDrivingManager$4.smali'}
    require(len(hosts['rows'])==6 and {r['name'] for r in hosts['rows']}==set(targets)
            and sum(len(r['methods']) for r in hosts['rows'])==16,'Connection six-host method scope differs')
    for row in hosts['rows']:
        target='target/decoded/'+targets[row['name']];key=target.casefold();old=expected.get(key)
        require(row['beforeSha256']==(old[2] if old else files[targets[row['name']]]), 'Connection received host preimage differs')
        require(row['inverseBytesEqual'] is True and row['nonTargetMethodsUnchanged'] is True
                and row['nonMethodBytesUnchanged'] is True,'Connection host proof differs')
        raw=_connect_fixed(spec,Path(row['candidatePath']),row['afterSha256'],json_value=False)
        text=raw.decode('utf-8')
        for m in row['methods']:
            require(text.count(m['after'])==1,'Connection exact method postimage differs')
            text=text.replace(m['after'],m['before'],1)
        require(sha(text.encode('utf-8'))==row['beforeSha256'],'Connection source inverse differs')
        expected[key]=(old[0],old[1],row['afterSha256']) if old else ('edit',files[targets[row['name']]],row['afterSha256'])
    base_map=_connect_fixed(spec,_DIAG_MAP,_DIAG_MAP_SHA)
    report=_connect_fixed(spec,_DIAG_REPORT,_DIAG_REPORT_SHA)
    require(report['schema']=='feature-generation-report-v1' and report['status']=='passed'
            and report['installed'] is True and report['inputsUnchanged'] is True and report['stubInDex'] is False
            and len(report['sources'])==6 and len(report['preservedHostClasses'])==90
            and {r['path']:r['sha256'] for r in report['generated']}==base_map and len(base_map)==25,
            'Received original 25 generated classes differ')
    generated=dict(base_map);owners=set()
    require(len(family['outputs'])==17,'Connection family count differs')
    for row in family['outputs']:
        target=relative(row['targetPath']);owner=row['owner'];key=target.casefold()
        require(re.fullmatch(r'target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/LegacySrUiConnection(?:\$[A-Za-z0-9_$]+)?\.smali',target)
                and owner=='L'+target.split('smali_classes2/',1)[1][:-6]+';' and owner not in owners,
                'Connection generated owner/partition differs')
        owners.add(owner)
        require(key not in expected and target not in generated and target[len('target/decoded/'):] not in files,
                'Connection generated class collides with original input')
        generated[target]=row['sha256'];expected[key]=('add',None,row['sha256'])
    require(len(owners)==17 and len(generated)==42,'Connection exact new family closure differs')
    mapping=_connect_bound(spec,contract['generatedTargets'],_CONNECT_DATA/_CONNECT_MAP)
    require(mapping==generated,'Connection generated map must be exact old25 plus real17')
    component=_connect_bound(spec,contract['components'],_CONNECT_DATA/_CONNECT_COMPONENT)
    require(component['profile']==SR_PROFILE and component['targetBase']==OLD and component['stockApkSha256']==STOCK,
            'Connection component identity differs')
    families=('decodedOperations','packageEntryOperations','generated','sourceOnlyOperations')
    require(tuple(len(component[k]) for k in families)==(42,2,42,1),'Connection exact component families differ')
    triples={}
    for name in families:
        for row in component[name]:
            key=relative(row['path']).casefold();require(key not in triples,'Connection component duplicate')
            triples[key]=(row['action'],row.get('beforeSha256'),row['afterSha256'])
    actual={k:(r['action'],r.get('beforeSha256'),r['afterSha256']) for k,r in out.items()}
    require(actual==triples==expected and len(expected)==87
            and sum(k.startswith('target/decoded/') for k in expected)==86,
            'Connection stock-to-final operation authority differs')
    require(checked(Path(spec['roots'][contract['changes']['root']]),contract['changes']['path']).resolve()
            ==(_CONNECT_DATA/_CONNECT_CHANGES).resolve(),'Connection changes file differs')
    # validate_profile still calls original baseline_patch.apply against every stock preimage.
    return out
REVISION_ROOT=Path('E:/muwindown/.work/music-revision')
REVISION_ENTRY=REVISION_ROOT/'entry/package-next'
REVISION_DATA=REVISION_ROOT/'control/assembly-data'
REVISION_FEATURE=REVISION_ROOT/'output/music-enhancement-workspace'
REVISION_ENGINE='779ebfef25612f529bb8fb2cec3975b2c633a090b929305cd9bfdfb482cc27ea'
# Populated only by a separately reviewed descendant after real generation/reception.
# This source candidate cannot consume predecessor 248 or predict a new class count.
REVISION_REVIEW_ROOT=Path('E:/muwindown/.work/music-generation-independent-20261129')
REVISION_FACTS={
    'featureReport':{'path':'E:/muwindown/.work/music-revision/output/music-enhancement-workspace/.work/feature-generation-i94pmdl9/report.json','sha256':'a7d4df64a81ace6d4fef328f93082c64e33e19a8af50562747d8355e93a26741'},
    'generatedTargets':{'path':'E:/muwindown/.work/music-revision/control/feature-generation-clock-fixed.generated-target-map.json','sha256':'86b04b53ce7b70601e4749fce7b452739e239bc243b32b4a24cf484ba4b61597'},
    'featureResult':{'path':'E:/muwindown/.work/music-revision/control/feature-generation-clock-fixed-once-result.json','sha256':'16cc1abcb5a81a0d2620a9a1f38563be9c3dcb48558eaac8c3cdc2ea96b96209'},
    'featureReception':{'path':'E:/muwindown/.work/music-generation-independent-20261129/CLOCK-GENERATION-RESULT-INDEPENDENT-REVIEW.json','sha256':'0abcd5c73686e8319a5a55f8c80ccf60be375d6c7cec98fc36fbca6150280bf6'},
    'configurationSha256':'d994e6a0a1e82e3669d62a0d2b87077dbe6f7e4b9eaf33eeb5455e0da3e20653',
    'generatedCount':248,
}

def _revision(spec):
    return any(Path(p).resolve()==REVISION_ENTRY.resolve() for p in spec['roots'].values())

def _revision_facts(spec,contract):
    facts=REVISION_FACTS
    require(isinstance(facts,dict) and set(facts)=={'featureReport','generatedTargets','featureResult','featureReception','configurationSha256','generatedCount'},
            'Actual reviewed music revision generation facts are required')
    require(type(facts['generatedCount']) is int and 0<facts['generatedCount']<=1024,
            'Actual music revision class count required')
    require(isinstance(facts['configurationSha256'],str) and re.fullmatch('[0-9a-f]{64}',facts['configurationSha256']),
            'Actual music revision configuration pin required')
    loaded={}
    for name in ('featureReport','generatedTargets','featureResult','featureReception'):
        fixed=facts[name]
        require(isinstance(fixed,dict) and set(fixed)=={'path','sha256'} and Path(fixed['path']).is_absolute()
                and re.fullmatch('[0-9a-f]{64}',fixed['sha256']), 'Exact actual revision evidence pair required')
        path=plain(Path(fixed['path']))
        required_root=(REVISION_FEATURE if name=='featureReport' else REVISION_REVIEW_ROOT if name=='featureReception' else REVISION_ROOT/'control')
        require(path.resolve().is_relative_to(required_root.resolve()), 'Revision evidence escaped its fixed narrow root')
        if name in ('featureReport','generatedTargets'):
            ref=contract[name]
            require(checked(Path(spec['roots'][ref['root']]),ref['path']).resolve()==path.resolve()
                    and ref['sha256']==fixed['sha256'], 'Actual revision evidence differs: '+name)
            evidence_rows(spec,ref)
        else:
            rows=[r for r in spec['files'] if r['role']=='evidence' and r['action']=='read'
                  and checked(Path(spec['roots'][r['root']]),r['path']).resolve()==path.resolve()]
            require(len(rows)==1, 'Revision reception needs one exact declared evidence read')
            row=rows[0];ref={k:row[k] for k in ('root','path','sha256')}
            require(ref['sha256']==fixed['sha256'], 'Actual revision reception pin differs')
            evidence_rows(spec,ref);loaded[name]=parse(read_binding(spec['roots'],ref))
    review=loaded['featureReception'];result=loaded['featureResult']
    require(type(review.get('schemaVersion')) is int and review['schemaVersion']==1
            and review.get('kind')=='independent-actual-clock-music-generation-result-review'
            and review.get('reviewerId')=='/root/independent_acceptance'
            and review.get('decision')=='accepted-current-generation-result-for-downstream-package-inputs'
            and review.get('issues')==[] and review.get('buildAuthorized') is False
            and review.get('runtimeVerified') is False, 'Current actual revision output reception is not accepted')
    for key,fixed_name in (('result','featureResult'),('report','featureReport'),('targetMap','generatedTargets')):
        ref=review[key];fixed=facts[fixed_name]
        require(set(ref)=={'path','sha256'} and ref['sha256']==fixed['sha256']
                and plain(Path(ref['path'])).resolve()==plain(Path(fixed['path'])).resolve(),
                'Revision reception does not bind the actual result/report/map')
    require(review['actualMcLyricEngine']=={'path':'src/music/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java','sha256':REVISION_ENGINE}
            and review['generatedAndInstalledHashesMatched']==facts['generatedCount']
            and review['allCommandsExit0'] is True and review['stubInDex'] is False
            and review['staticErrors']==0 and review['unresolvedClasses']==0,
            'Revision independent output acceptance differs')
    require(result.get('status')=='original-feature-generation-exit0-installed-awaiting-independent-review'
            and result.get('entryExitCode')==0 and result.get('lockReleased') is True
            and result.get('generatorInvoked') is True and result.get('buildInvoked') is False
            and result.get('installed') is True and result.get('inputsUnchanged') is True
            and result.get('generatedClassCount')==facts['generatedCount'], 'Original revision generator result differs')
    for key,fixed_name in (('report','featureReport'),('generatedTargetMap','generatedTargets')):
        ref=result[key];fixed=facts[fixed_name]
        require(ref['sha256']==fixed['sha256'] and plain(Path(ref['path'])).resolve()==plain(Path(fixed['path'])).resolve(),
                'Original revision result report/map binding differs')
    return facts

def _revision_generated(spec,contract,out):
    facts=_revision_facts(spec,contract)
    report=parse(read_binding(spec['roots'],contract['featureReport']))
    generated=parse(read_binding(spec['roots'],contract['generatedTargets']))
    require(report.get('schema')=='feature-generation-report-v1' and report.get('status')=='passed'
            and report.get('installed') is True and report.get('inputsUnchanged') is True and report.get('stubInDex') is False,
            'Actual installed revision feature report did not pass')
    require(report['configuration']['sha256']==facts['configurationSha256']
            and report['featureProfileSelection']['profileId']=='music-enhancement'
            and report['executionProtection']['verifiedUnchanged'] is True,
            'Actual revision feature realm/configuration differs')
    engine=[r for r in report['sources'] if r.get('path')=='src/music/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java']
    require(engine==[{'path':'src/music/java/com/hozonauto/netahome/dockcard/media/McLyricEngine.java','sha256':REVISION_ENGINE}],
            'Revision report must contain the actual 779e engine source')
    require(isinstance(generated,dict) and len(generated)==facts['generatedCount'], 'Actual revision target count differs')
    rows=report.get('generated');require(isinstance(rows,list) and len(rows)==len(generated), 'Revision report target rows differ')
    report_map={}
    for row in rows:
        path=relative(row['path']);require(path not in report_map, 'Duplicate revision report target')
        report_map[path]=row['sha256']
    require(report_map==generated, 'Actual revision report and installed-target map disagree')
    for path,digest in generated.items():
        key=relative(path).casefold()
        require(path.startswith('target/decoded/') and re.fullmatch('[0-9a-f]{64}',digest), 'Invalid revision generated target')
        require(key in out and out[key]['afterSha256']==digest, 'Every actual revision generated target must be included')
    decoded=[r for k,r in out.items() if k.startswith('target/decoded/')]
    sources={r['path']:r for k,r in out.items() if k.startswith('src/')}
    require(len(out)==280 and len(decoded)==278 and all(r['path'].endswith('.smali') for r in decoded),
            'Revision assembly permits exactly278 smali operations and no XML/resource write')
    expected_sources={
        'src/music/java/com/hozonauto/netahome/dockcard/media/sources/SourceCard.java':
            ('edit','910885045f6def683d2f2f72c0459c8274faa68e77d3be8fd3f49eeab01bbb05','ab6a0c579f801a2358e19ae0b0de0ff8dce0f645cdebeb75fcdd86c39dc75c7d'),
        'src/sr/java/com/hozonauto/sr/util/SrWorkerTiming.java':
            ('add',None,'fcd565f7bba590b921c9ed1499491eb02efd826525102b70458e569c680b2859'),
    }
    require(set(sources)==set(expected_sources) and all(
            (sources[path]['action'],sources[path].get('beforeSha256'),sources[path]['afterSha256'])==expected
            for path,expected in expected_sources.items()), 'Exact two revision source-only operations required')
    layout='target/decoded/res/layout/dock_card_item_media.xml'
    stock_rows=[r for r in spec['files'] if r.get('destination')==layout]
    require(len(stock_rows)==1 and stock_rows[0]['role']=='resource' and stock_rows[0]['phases']==['assembly']
            and stock_rows[0]['action']=='copy'
            and stock_rows[0]['sha256']=='655a0d4d2dfb08791b088cdb37d105d15c0df071dd33f852b737499330ca2b83',
            'Assembly must retain the original decoded layout source')
    stock_ref={k:stock_rows[0][k] for k in ('root','path','sha256')}
    require(len(read_binding(spec['roots'],stock_ref))==5046, 'Original decoded layout source size differs')
    provider_path=REVISION_ROOT/'input/target/decoded/res/layout/dock_card_item_media.xml'
    providers=[r for r in spec['files'] if r['role']=='resource' and r['action']=='read'
               and checked(Path(spec['roots'][r['root']]),r['path']).resolve()==provider_path.resolve()]
    require(len(providers)==1, 'Exactly one read-only revision layout source provider required')
    provider=providers[0];provider_ref={k:provider[k] for k in ('root','path','sha256')}
    require(provider=={**provider_ref,'role':'resource','phases':['assembly'],'action':'read','destination':None}
            and provider_ref['sha256']=='c3fccc783d1f014c29789fc57059cacf55963268ff38957e1e0b354da8697c44'
            and len(read_binding(spec['roots'],provider_ref))==5537,
            'Revision layout source provider is not a copy or compiled-member permission')
    evidence_path=REVISION_DATA/'metadata/package-managed-inputs/resource-source-edit.json'
    evidence=[r for r in spec['files'] if r['role']=='evidence' and r['action']=='read'
              and checked(Path(spec['roots'][r['root']]),r['path']).resolve()==evidence_path.resolve()]
    require(len(evidence)==1, 'One separately declared resource source-edit evidence is required')
    edit_ref={k:evidence[0][k] for k in ('root','path','sha256')}
    require(edit_ref['sha256']=='4fc071a6bc6359a221a7ed2e33d78b78c0afb7f8b5028621e80950b5971f0d2d',
            'Exact source-edit evidence pin differs')
    evidence_rows(spec,edit_ref);source_edit=parse(read_binding(spec['roots'],edit_ref))
    require(type(source_edit.get('schemaVersion')) is int and source_edit['schemaVersion']==1
            and source_edit.get('kind')=='external-resource-source-edit-evidence-not-assembly-operation'
            and type(source_edit.get('assemblyWrites')) is int and source_edit['assemblyWrites']==0
            and source_edit.get('candidateAction')=='read' and source_edit.get('candidateRole')=='resource'
            and source_edit.get('executed') is False, 'Resource edit evidence cannot authorize assembly writes')
    edit=source_edit['resourceSourceEdit']
    require(edit['path']==layout and edit['action']=='edit'
            and edit['beforeSha256']==stock_ref['sha256'] and edit['afterSha256']==provider_ref['sha256']
            and source_edit['source']=={**provider_ref,'bytes':5537}
            and source_edit['stockDecodedBefore']=={**stock_ref,'bytes':5046}
            and source_edit['stockCompiledMemberSha256']=='818d79cbc019e5fbe4e24060d0f4bc69c30a9c4ef8de308bef251496c3283be8',
            'Decoded source and compiled-member roles must remain separate')
    return out
_R121_SOURCE=Path('E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available')
_R121_TOOLS=Path('E:/muwindown/.work/sr-diagnostic/entry/package-next')
_R121_MR=Path('E:/muwindown/.work/music-revision')
_R121_D=Path('E:/muwindown/.work/sr-diagnostic/control')
_R121={
 'music':{'profile':'music-enhancement','workspace':'E:/muwindown/.work/r121/music-enhancement-workspace','control':'E:/muwindown/.work/r121-control-music','catalogRoot':str(_R121_MR/'entry/package-next'),'catalog':'metadata/package-base-catalog.r121.json','entry':'metadata/package-managed-inputs/entry.r121.json','changes':'metadata/package-managed-inputs/r121-music/changes.json'},
 'sr':{'profile':'sr-sample','workspace':'E:/muwindown/.work/r121/sr-sample-workspace','control':'E:/muwindown/.work/r121-control-sr','catalogRoot':str(_R121_D),'catalog':'connection-fix.catalog.r121.json','entry':'connection-fix.entry.r121.json','changes':'metadata/package-managed-inputs/r121-sr/changes.json'},
 'full':{'profile':'full','workspace':'E:/muwindown/.work/r121/full-workspace','control':'E:/muwindown/.work/r121-control-full','catalogRoot':str(V),'catalog':'metadata/full-package-base-catalog.r121.json','entry':'metadata/full-package-managed-inputs/r121/entry.json','changes':'metadata/full-package-managed-inputs/r121/changes.json'},
}
_R121_ALLOWED={"music":["E:/muwindown/.work/music-generation-independent-20261129","E:/muwindown/.work/music-revision/control","E:/muwindown/.work/music-revision/control/assembly-data","E:/muwindown/.work/music-revision/entry/package-next","E:/muwindown/.work/music-revision/input","E:/muwindown/.work/music-revision/output/music-enhancement-workspace","E:/muwindown/.work/sr-diagnostic/entry/package-next","E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available","E:\\muwindown\\.work\\旧版公共\\control","E:\\muwindown\\.work\\version-portability","E:\\muwindown\\.work\\version-portability\\decoded","E:\\muwindown\\HozonMultiWindow-app-121","E:\\muwindown\\HozonMultiWindow-app-enhance"],"sr":["E:/muwindown/.work/旧版公共/control","E:/muwindown/.work/oldsr/control","E:/muwindown/.work/oldsr/output/sr-sample-workspace","E:/muwindown/.work/sr-diagnostic/control","E:/muwindown/.work/sr-diagnostic/control/assembly-data","E:/muwindown/.work/sr-diagnostic/entry/package-next","E:/muwindown/.work/sr-diagnostic/output/sr-sample-workspace","E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available","E:/muwindown/.work/sr-first-button-source-r2-20261128/package-source-r2-20261129","E:/muwindown/.work/sr-first-button-source-r2-20261128/package-wiring-r1-20261129","E:/muwindown/.work/version-portability","E:/muwindown/.work/version-portability/decoded","E:/muwindown/HozonMultiWindow-app-121","E:/muwindown/HozonMultiWindow-app-enhance"],"full":["E:/muwindown/.work/旧版公共/control","E:/muwindown/.work/music-generation-independent-20261129","E:/muwindown/.work/music-revision/control","E:/muwindown/.work/music-revision/control/assembly-data","E:/muwindown/.work/music-revision/entry/package-next","E:/muwindown/.work/music-revision/input","E:/muwindown/.work/music-revision/output/music-enhancement-workspace","E:/muwindown/.work/oldfull/control","E:/muwindown/.work/oldfull/output/full-collection-workspace","E:/muwindown/.work/oldsr/control","E:/muwindown/.work/oldsr/output/sr-sample-workspace","E:/muwindown/.work/sr-diagnostic/control","E:/muwindown/.work/sr-diagnostic/control/assembly-data","E:/muwindown/.work/sr-diagnostic/entry/package-next","E:/muwindown/.work/sr-diagnostic/output/sr-sample-workspace","E:/muwindown/.work/sr-first-button-source-r2-20261128/connection-fix/available","E:/muwindown/.work/sr-first-button-source-r2-20261128/package-source-r2-20261129","E:/muwindown/.work/sr-first-button-source-r2-20261128/package-wiring-r1-20261129","E:/muwindown/.work/version-portability","E:/muwindown/.work/version-portability/decoded","E:/muwindown/HozonMultiWindow-app-121","E:/muwindown/HozonMultiWindow-app-enhance","E:\\muwindown\\.work\\旧版公共\\control","E:\\muwindown\\.work\\version-portability","E:\\muwindown\\.work\\version-portability\\decoded","E:\\muwindown\\HozonMultiWindow-app-121","E:\\muwindown\\HozonMultiWindow-app-enhance"]}
def _r121_cfg(profile):
    found=[(slot,cfg) for slot,cfg in _R121.items() if cfg['profile']==profile]
    require(len(found)==1,'Unknown r121 profile')
    return found[0]

def _r121_contract(contract):
    if not isinstance(contract,dict):return False
    profile=contract.get('profileId')
    found=[cfg for cfg in _R121.values() if cfg['profile']==profile]
    return len(found)==1 and isinstance(contract.get('changes'),dict) and contract['changes'].get('path')==found[0]['changes']

def _r121_prepare_requested(slot,catalog_root,catalog_path):
    return slot in _R121 and catalog_root is not None and Path(catalog_root).resolve()==Path(_R121[slot]['catalogRoot']).resolve() and catalog_path==_R121[slot]['catalog']

def _r121_roots(spec,profile):
    slot,cfg=_r121_cfg(profile)
    allowed={plain(Path(p)).resolve() for p in _R121_ALLOWED[slot]}
    require(spec['scopeId']==profile,'r121 scope profile differs')
    require(all(plain(Path(p)).resolve() in allowed for name,p in spec['roots'].items() if name!='control'),'Unknown r121 input root')
    if 'control' in spec['roots']:
        require(plain(Path(spec['roots']['control'])).resolve()==Path(cfg['control']).resolve(),'r121 prepare control differs')
    require(sum(plain(Path(p)).resolve()==_R121_SOURCE.resolve() for name,p in spec['roots'].items() if name!='control')==1,'Unique r121 author source required')
    return allowed

def _r121_trusted(spec,policy):
    _,cfg=_r121_cfg(policy['exactStockDecoded']['profileId'])
    _r121_roots(spec,policy['exactStockDecoded']['profileId'])
    require(plain(Path(policy['outputRoot'])).resolve()==Path(cfg['workspace']).parent.resolve(),'r121 output parent differs')

def _r121_ref(spec,path,digest=None):
    path=plain(Path(path))
    rows=[r for r in spec['files'] if checked(Path(spec['roots'][r['root']]),r['path']).resolve()==path.resolve()]
    require(len(rows)==1,'One exact r121 evidence provider required: '+str(path))
    ref={k:rows[0][k] for k in ('root','path','sha256')}
    if digest is not None:require(ref['sha256']==digest,'r121 evidence digest differs')
    evidence_rows(spec,ref)
    return ref

def _r121_fixed(spec,path,digest):
    return parse(read_binding(spec['roots'],_r121_ref(spec,path,digest)))

def _r121_triples(rows):
    result={}
    for row in rows:
        key=relative(row['path']).casefold()
        require(key not in result,'Repeated r121 component path')
        result[key]=(row['action'],row.get('beforeSha256'),row['afterSha256'])
    return result

def _r121_bound(spec,item,path,digest=None):
    require(checked(Path(spec['roots'][item['root']]),item['path']).resolve()==Path(path).resolve(),'r121 binding path differs')
    if digest is not None:require(item['sha256']==digest,'r121 binding digest differs')
    evidence_rows(spec,item)
    return parse(read_binding(spec['roots'],item))

def _r121_full_expected(spec,files):
    parent=_r121_fixed(spec,V/'metadata/full-package-managed-inputs/geometry-ready/changes.json','3347c0cba8dc59448f69c75d7a55fee682516b6db2c63696c7697ec9e387ec68')
    require(parent['profileId']=='full' and len(parent['changes'])==323,'Exact received Full geometry parent required')
    expected=_r121_triples(parent['changes'])
    full_map=_r121_fixed(spec,FULL_GENERATED,FULL_GENERATED_SHA)
    require(len(full_map)==266,'Received Full generated map differs')
    report=_r121_fixed(spec,FULL_FEATURE_REPORT,FULL_FEATURE_REPORT_SHA)
    require(report['status']=='passed' and {r['path']:r['sha256'] for r in report['generated']}==full_map,'Received Full generation evidence differs')
    music=_r121_fixed(spec,REVISION_DATA/'metadata/package-managed-inputs/changes.fresh-layout.json','b3cf6c737449408849e50fd5bbca97ac1fc726fd1dcce03ae8ac02330a1cf183')
    old_music=_r121_fixed(spec,V/'MUSIC-PACKAGE-COMPONENTS.json','42217a3f164c2ddb abcd4186dac0cd370c9602ba48ef2ab8a28d5eb1def46758'.replace(' ',''))
    old_hosts=_r121_triples(old_music['decodedOperations']+old_music['sourceOnlyOperations'])
    music_map=_r121_fixed(spec,REVISION_ROOT/'control/feature-generation-clock-fixed.generated-target-map.json',REVISION_FACTS['generatedTargets']['sha256'])
    music_contract={'featureReport':_r121_ref(spec,REVISION_FACTS['featureReport']['path'],REVISION_FACTS['featureReport']['sha256']),'generatedTargets':_r121_ref(spec,REVISION_FACTS['generatedTargets']['path'],REVISION_FACTS['generatedTargets']['sha256'])}
    _revision_facts(spec,music_contract)
    music_report=parse(read_binding(spec['roots'],music_contract['featureReport']))
    require(music_report['status']=='passed' and music_report['installed'] is True and music_report['stubInDex'] is False
            and {r['path']:r['sha256'] for r in music_report['generated']}==music_map and len(music_map)==248,'Actual music generated family differs')
    sound='target/decoded/smali_classes2/com/hozonauto/netahome/dockcard/media/voiceanim/soundiconviewhelper.smali'
    for row in music['changes']:
        key=relative(row['path']).casefold()
        if row['path'] in music_map:continue
        triple=(row['action'],row.get('beforeSha256'),row['afterSha256'])
        require(key in old_hosts,'Unknown music non-generated operation')
        if key==sound:
            require(expected[key]==old_hosts[key] and triple[0:2]==old_hosts[key][0:2] and triple[2]=='8b18d34184ee9ad0698cfbacbe180b88c0cf141254822fe924616e0951efc3b5','Exact music helper revision required')
            expected[key]=triple
        else:require(triple==old_hosts[key],'Music shared host changed beyond received revision')
    excluded={'target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming.smali','target/decoded/smali_classes3/com/hozonauto/sr/util/SrWorkerTiming$1.smali'}
    generated=dict(full_map)
    for target,value in music_map.items():
        if target in excluded:continue
        digest=value if isinstance(value,str) else value['sha256']
        key=target.casefold()
        if key in expected:require(expected[key][0:2]==('add',None),'Music generated owner collides with a host')
        generated[target]=digest;expected[key]=('add',None,digest)
    hosts=_r121_fixed(spec,_R121_SOURCE/'host-patches.r121-full.json','9160174d5c242c03fb91350e4b171493ff754b8ee908ae900118c367f76898f9')
    require(len(hosts['rows'])==6 and sum(len(r['methods']) for r in hosts['rows'])==16,'Full connection host scope differs')
    for row in hosts['rows']:
        target=relative(row['targetPath']);key=target.casefold();old=expected.get(key)
        require(row['beforeSha256']==(old[2] if old else files[target[len('target/decoded/'):]]),'Full connection host parent differs')
        ref=_r121_ref(spec,row['candidatePath'],row['afterSha256']);raw=read_binding(spec['roots'],ref)
        text=raw.decode('utf-8')
        for method in row['methods']:
            require(text.count(method['after'])==1,'Full connection method postimage differs')
            text=text.replace(method['after'],method['before'],1)
        require(sha(text.encode('utf-8'))==row['beforeSha256'] and row['originalCollectionPreserved'] is True,'Full connection inverse differs')
        expected[key]=(old[0],old[1],row['afterSha256']) if old else ('edit',files[target[len('target/decoded/'):]],row['afterSha256'])
    family=_r121_fixed(spec,_CONNECT_FAMILY,_CONNECT_FAMILY_SHA)
    require(family['classCount']==family['outputOwnerCount']==17 and family['compiledDexOwnerClosureEqual'] is True and family['compileOnlyStubInDex'] is False,'Actual legacy family differs')
    owners=set()
    for row in family['outputs']:
        target=relative(row['targetPath']);key=target.casefold()
        require(re.fullmatch(r'target/decoded/smali_classes2/com/hozonauto/multiwindow/roadtest/LegacySrUiConnection(?:\$[A-Za-z0-9_$]+)?\.smali',target)
                and row['owner']=='L'+target.split('smali_classes2/',1)[1][:-6]+';' and row['owner'] not in owners
                and key not in expected and target[len('target/decoded/'):] not in files,'Legacy family owner/partition collision')
        owners.add(row['owner']);generated[target]=row['sha256'];expected[key]=('add',None,row['sha256'])
    require(len(owners)==17 and len(generated)==285 and len(expected)==344 and sum(k.startswith('target/decoded/') for k in expected)==343,'Full actual finite composition differs')
    return expected,generated

def _r121_change_map(spec,contract,files):
    _r121_roots(spec,contract['profileId'])
    _,cfg=_r121_cfg(contract['profileId'])
    data=parse(read_binding(spec['roots'],contract['changes']))
    require(data.get('profileId')==contract['profileId'] and isinstance(data.get('changes'),list) and data['changes'],'Exact r121 operations required')
    out={}
    for row in data['changes']:
        path=relative(row['path']);key=path.casefold()
        require(path.startswith(('target/decoded/','src/')) and key not in out and row['action'] in ('edit','add') and re.fullmatch('[0-9a-f]{64}',row.get('afterSha256','')),'Invalid r121 operation')
        if path.startswith('target/decoded/'):
            old=files.get(path[len('target/decoded/'):])
            require(row.get('beforeSha256')==old and (row['action']=='add')==(old is None),'r121 stock preimage differs')
        out[key]=row
    if contract['profileId']=='sr-sample':
        _r121_bound(spec,contract['featureReport'],_DIAG_REPORT,_DIAG_REPORT_SHA)
        return _connect_change_map(spec,contract,out,files)
    if contract['profileId']=='music-enhancement':
        parent=_r121_fixed(spec,REVISION_DATA/'metadata/package-managed-inputs/changes.fresh-layout.json','b3cf6c737449408849e50fd5bbca97ac1fc726fd1dcce03ae8ac02330a1cf183')
        require(_r121_triples(data['changes'])==_r121_triples(parent['changes']),'Music formal operations differ from received 050000')
        component=_r121_bound(spec,contract['components'],REVISION_DATA/'metadata/package-managed-inputs/COMPONENTS.fresh-layout.json','47a1de0b0ca1e007ce4d97aa47a107c682f3970168ba07aa51177b2fad6aba45')
        require(_r121_triples(component['decodedOperations']+component['generated']+component['sourceOnlyOperations'])==_r121_triples(data['changes']),'Music component selection differs')
        return _revision_generated(spec,contract,out)
    expected,generated=_r121_full_expected(spec,files)
    require(_r121_triples(data['changes'])==expected,'Full formal operations differ from exact received union')
    _r121_bound(spec,contract['featureReport'],FULL_FEATURE_REPORT,FULL_FEATURE_REPORT_SHA)
    actual=_r121_bound(spec,contract['generatedTargets'],V/'metadata/full-package-managed-inputs/r121/generated-target-map.json')
    require(actual==generated,'Full formal generated selection differs')
    component=_r121_bound(spec,contract['components'],V/'metadata/full-package-managed-inputs/r121/COMPONENTS.json')
    require(component['profile']=='full' and component['targetBase']==OLD and component['stockApkSha256']==STOCK
            and _r121_triples(component['decodedOperations']+component['generated']+component['sourceOnlyOperations'])==expected,'Full component selection differs')
    require(len(component['packageEntryOperations'])==2,'Original Full entry aliases required')
    for row in component['packageEntryOperations']:
        require(row.get('extraDecodedOperation') is False and expected.get(row['path'].casefold())==(row['action'],row.get('beforeSha256'),row['afterSha256']),'Full entry alias differs')
    return out
def _r121_load_stock(spec,contract):
    sr=contract.get('profileId')==SR_PROFILE if isinstance(contract,dict) else False
    full=contract.get('profileId')==FULL_PROFILE if isinstance(contract,dict) else False
    require(isinstance(contract,dict) and set(contract)==({'schemaVersion','purpose','targetBase','stockApkSha256','profileId','enhancementId',
            'root','inventory','reception','validator','changes','tools','featureReport','generatedTargets','stockOriginal'} | {'components'}),'Exact stock decoded policy fields differ')
    require(contract['schemaVersion']==1 and contract['purpose']=='package-assembly' and contract['targetBase']==OLD
            and contract['stockApkSha256']==STOCK and (contract['profileId'],contract['enhancementId']) in (('music-enhancement',ID),(SR_PROFILE,SR_ID),(FULL_PROFILE,FULL_ID)),
            'Only exact old music OEM assembly supported')
    require(spec['scopeId']==contract['profileId'] and contract['root'] in spec['roots'],'Stock root/scope differs')
    stock_root=plain(Path(spec['roots'][contract['root']]))
    require(stock_root.is_absolute() and stock_root.resolve()==(V/'decoded').resolve() and stock_root.is_dir(),'Exact original decoded root required')
    _r121_roots(spec,contract['profileId'])
    original=contract['stockOriginal'];require(set(original)=={'root','path','sha256'} and original['sha256']==STOCK,'Exact stock original reference required')
    require(checked(Path(spec['roots'][original['root']]),original['path']).resolve()==STOCK_APK.resolve(),
            'Original APK must be the fixed old stock; author/signature reference root stays separate')
    evidence_rows(spec,original)  # Original resolver, not this policy, hashes the APK.
    refs=[('inventory',OEM,OEM_SHA),('reception',RECEPTION,RECEPTION_SHA),('validator',V/'oem_comparison.py',VALIDATOR_SHA)]
    loaded={}
    for key,path,expected in refs:
        item=contract[key]
        require(item['sha256']==expected and checked(Path(spec['roots'][item['root']]),item['path']).resolve()==path.resolve(),
                'Stock evidence source differs: '+key)
        evidence_rows(spec,item);loaded[key]=read_binding(spec['roots'],item)
    receipt=parse(loaded['reception'])
    require(receipt.get('status')=='accepted-original-complete-first-oem-comparison-record','Original OEM producer reception missing')
    import oem_comparison
    require(sha(Path(oem_comparison.__file__).read_bytes())==VALIDATOR_SHA,'Original typed OEM validator changed')
    files=oem_comparison.validate_oem_record(parse(loaded['inventory']),{})
    require(len({relative(k).casefold() for k in files})==len(files),'OEM paths collide on Windows')
    require(isinstance(contract['tools'],dict) and set(contract['tools'])==TOOL_NAMES,'Exact original-entry tool set required')
    for name,item in contract['tools'].items():
        raw=read_binding(spec['roots'],item)
        if name in ('scope_source.py','target_bases.py','isolation_workspace.py','input_scope.py','package_inputs.py','oem_comparison.py','logging_base_inputs.py'):
            module=sys.modules.get(Path(name).stem)
            require((module is None and name in ('scope_source.py','target_bases.py'))
                    or (module is not None and Path(module.__file__).read_bytes()==raw),
                    'Prepare and materializer entry modules differ: '+name)
    return files

def _r121_prepare_selection(root,target_base,slot,*,catalog_root,catalog_path,catalog_sha256):
    import target_bases as b
    cfg=_R121[slot]
    require(target_base==OLD and plain(Path(root)).resolve()==P.resolve(), 'Exact r121 maintenance root/base required')
    require(isinstance(catalog_sha256,str) and re.fullmatch('[0-9a-f]{64}',catalog_sha256), 'Exact r121 catalog digest required')
    external=plain(Path(catalog_root));root=plain(Path(root))
    require(external.resolve()==Path(cfg['catalogRoot']).resolve() and catalog_path==cfg['catalog'], 'Exact r121 data catalog required')
    require(Path(__file__).resolve() in {(_R121_SOURCE/'package_inputs.r121.py').resolve(),(Path(cfg['workspace'])/'scripts/package_inputs.py').resolve()}, 'Exact r121 consumer source required')
    cat=checked(external,catalog_path);raw=cat.read_bytes();require(sha(raw)==catalog_sha256,'Package catalog changed')
    selection=b.select_base(cat,target_base,slot,for_prepare=False);catalog=b.record(raw);base=catalog['bases'][OLD]
    require(base['prepareReady'][slot] is False and selection['stockApkSha256']==STOCK,'Assembly cannot declare whole music ready')
    binding=base.get('managedEntryContracts',{}).get('package-assembly',{}).get(slot)
    require(isinstance(binding,dict) and set(binding)=={'path','sha256'} and binding['path']==cfg['entry'] and re.fullmatch('[0-9a-f]{64}',binding['sha256']),
            'Pinned package input contract missing')
    if slot==_GEOMETRY_SLOT:
        require(binding['path']==cfg['entry'],'Geometry successor requires its exact new managed entry')
    entry=checked(external,binding['path']).read_bytes();require(sha(entry)==binding['sha256'],'Package entry changed')
    c=b.record(entry)
    require(set(c)=={'schemaVersion','targetBase','stockApkSha256','profileId','enhancementId','adapterRevision','purpose','ready','target','inputRoots','profileInputs','catalogs','snapshotInputs'},
            'Package entry fields differ')
    require(c['schemaVersion']==1 and c['purpose']=='package-assembly' and c['ready'] is True,'Package assembly inputs not ready')
    for field in ('targetBase','stockApkSha256','profileId','enhancementId','adapterRevision'):require(c[field]==selection[field],'Package base identity differs')
    roots=c['inputRoots'];require(isinstance(roots,dict) and 'project' in roots and 'control' not in roots,'Package exact input roots missing')
    for name,rule in roots.items():
        require(re.fullmatch('[a-z][a-z0-9-]{0,31}',name) and set(rule)=={'path','role','workProjectException'},'Invalid package root rule')
        path=plain(Path(rule['path']));work='.work' in {p.casefold() for p in path.parts}
        require(path.is_absolute() and path.is_dir() and type(rule['workProjectException']) is bool
                and rule['workProjectException']==work and rule['role']==('frozen-project' if work else 'maintenance-project'),'Package root privilege differs')
    require(Path(roots['project']['path']).resolve()==root.resolve(),'Package maintenance root differs')
    names=[name for name,rule in roots.items() if Path(rule['path']).resolve()==external.resolve()]
    require(len(names)==1 and names[0]!='project','Unique external package root required');name=names[0]
    require(set(c['profileInputs'])=={'descriptor','scopeSource','plan','config','aep','changes'} and set(c['catalogs'])=={'sources','adapter','partition','packageInputs'},'Exact package declarations differ')
    selection.update(purpose='package-assembly',target=c['target'],allowedPhases=['assembly'],inputRoots=roots,profileInputs=c['profileInputs'],contracts=c['catalogs'],snapshotInputs=c['snapshotInputs'],
                     entryContract={'root':name,**binding},catalog={'root':name,'path':catalog_path,'sha256':catalog_sha256},externalCatalog={'root':name,'manualOnly':True})
    for item in [*selection['profileInputs'].values(),*selection['contracts'].values()]:
        if item is not None:b.input_bytes(selection,item)
    require(slot!='sr' or selection['contracts']['adapter'] is None,'SR assembly cannot select music adapters')
    package=b.record(b.input_bytes(selection,selection['contracts']['packageInputs']))
    require(set(package)=={'schemaVersion','purpose','ready','targetBase','stockApkSha256','profile','changesSha256','stockDecoded','featureReport','generatedTargets','buildBaseline','stockOriginal'},'Package purpose fields differ')
    require(package['schemaVersion']==1 and package['purpose']=='package-assembly' and package['ready'] is True
            and package['targetBase']==OLD and package['stockApkSha256']==STOCK and package['profile']==selection['profileId']
            and package['changesSha256']==selection['profileInputs']['changes']['sha256'],'Package exact purpose differs')
    require(package['stockDecoded']['changes']==selection['profileInputs']['changes'],'Package changes policy differs')
    require(all(package['stockDecoded'][key]==package[key] for key in ('featureReport','generatedTargets','stockOriginal')),'Package evidence bindings differ')
    for key in ('featureReport','generatedTargets','buildBaseline'):b.input_bytes(selection,package[key])
    selection['stockDecoded']=package['stockDecoded']
    require(isinstance(selection['snapshotInputs'],list) and len(selection['snapshotInputs'])<=64,'Package only permits finite small entry snapshots')
    total=0;seen=set()
    for item in selection['snapshotInputs']:
        require(set(item)=={'source','destination','role'} and item['role']=='tool','Package snapshots are entry tools only')
        path=relative(item['destination']);require(path.startswith('scripts/') and path.casefold() not in seen,'Package tool destination differs');seen.add(path.casefold())
        data=b.input_bytes(selection,item['source']);total+=len(data)
        require(len(data)<=2097152 and total<=8388608,'Package tool snapshot budget exceeded')
    require(sha(cat.read_bytes())==catalog_sha256,'Package catalog changed while reading')
    # Catalog bytes remain bound to D/control. This field identifies the actual
    # existing manual-entry tool provider checked by original target_bases.
    tool_roots=[key for key,rule in roots.items() if plain(Path(rule['path'])).resolve()==_R121_TOOLS.resolve()]
    require(len(tool_roots)==1,'One exact original manual-entry tool root required')
    selection['externalCatalog']={'root':tool_roots[0],'manualOnly':True}
    return selection

