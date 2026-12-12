.class public final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;,
        Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$LyricSink;
    }
.end annotation


# static fields
.field public static final ALBUM_TIE:I = 0x39

.field public static final ARTIST_MISMATCH:I = 0x20

.field public static final AVAILABILITY:I = 0x13

.field private static final BOOL_VALUES:[Ljava/lang/String;

.field public static final BROWSER_CLOSE:I = 0x15

.field public static final BROWSER_CONNECT:I = 0x14

.field public static final CALLBACK_DROP:I = 0x16

.field public static final CANCELLED:I = 0x10

.field public static final CANDIDATE_AMBIGUOUS:I = 0x15

.field public static final CANDIDATE_INVALID:I = 0x1f

.field public static final CANDIDATE_MISMATCH:I = 0x14

.field public static final CAPABILITY:I = 0x18

.field public static final CARD_OBSERVATION_HANDOFF:I = 0x2d

.field public static final CLEAR:I = 0x17

.field private static final COUNTS:[[[J

.field public static final DESKTOP_OWNER_CLOSED:I = 0x2a

.field public static final DESKTOP_OWNER_CREATED:I = 0x29

.field public static final DESTROYED:I = 0x9

.field public static final DISABLED:I = 0xc

.field private static final DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final DURATION_MISMATCH:I = 0x21

.field private static final DYNAMIC_LIMIT:I = 0x40

.field public static final EXTERNAL_METADATA:I = 0x1d

.field public static final EXTERNAL_PLAYBACK:I = 0x1e

.field public static final FAILED:I = 0xf

.field private static final FAILURES:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

.field private static final FIXED_KEYS:[Ljava/lang/String;

.field private static final FIXED_PACKAGES:[Ljava/lang/String;

.field public static final FLAG_MISSING:I = 0x22

.field public static final FLAG_ONE:I = 0x24

.field public static final FLAG_OTHER:I = 0x25

.field private static final FLAG_VALUES:[Ljava/lang/String;

.field public static final FLAG_ZERO:I = 0x23

.field public static final GEOMETRY_DISC:I = 0x1c

.field public static final GEOMETRY_HEIGHT:I = 0x1b

.field public static final GEOMETRY_WIDTH:I = 0x1a

.field public static final HELPER_DISABLED:I = 0x27

.field public static final HELPER_ENABLED:I = 0x26

.field public static final IDENTITY:I = 0x4

.field private static final IDS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final KEYS:[Ljava/lang/String;

.field private static final LAST:[[[J

.field private static final LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private static final LATEST_FAILURE:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

.field public static final LAUNCH:I = 0xd

.field private static final LYRIC_API_ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LYRIC_API_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final LYRIC_BUSINESS:I = 0x2d

.field private static final LYRIC_DROP:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final LYRIC_FORMAT:I = 0x2c

.field public static final LYRIC_FRAME_CLOCK:I = 0x35

.field public static final LYRIC_FRAME_DOCUMENT:I = 0x34

.field public static final LYRIC_FRAME_DRAW:I = 0x38

.field public static final LYRIC_FRAME_HOST:I = 0x36

.field public static final LYRIC_FRAME_SUBMIT:I = 0x37

.field private static final LYRIC_PHASES:[Ljava/lang/String;

.field public static final LYRIC_PLAIN:I = 0x2f

.field private static final LYRIC_PROVIDERS:[Ljava/lang/String;

.field public static final LYRIC_RATE_LIMIT:I = 0x2e

.field private static final LYRIC_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

.field public static final LYRIC_UNCOLLECTED:I = 0x2b

.field public static final MANUAL_VETO_RETIRED:I = 0x24

.field public static final METADATA:I = 0x19

.field public static final METADATA_CHANGED:I = 0x11

.field public static final METADATA_MISSING:I = 0x12

.field public static final NATIVE_PAUSE_RECEIPT:I = 0x26

.field public static final NETEASE_DIRECTORY:I = 0x22

.field public static final NETEASE_FLAG_CHANGE:I = 0x20

.field public static final NETEASE_FLAG_INIT:I = 0x1f

.field public static final NETEASE_HELPER:I = 0x21

.field private static final NETEASE_LAST_STATE:[I

.field public static final NETWORK:I = 0x16

.field public static final NO_LYRICS:I = 0xe

.field public static final OBSERVED:I = 0x0

.field public static final OK:I = 0x1

.field private static final OWNERS:[Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/lang/ref/WeakReference<",
            "*>;"
        }
    .end annotation
.end field

.field private static final PACKAGES:[Ljava/lang/String;

.field public static final PACKAGE_CHANGE:I = 0x1b

.field public static final PAUSE_BOUNDARY:I = 0x3a

.field public static final PAUSE_DISPLAY_INVALIDATED:I = 0x28

.field public static final PAUSE_DOCUMENT_RETIRE:I = 0x27

.field public static final PERMISSION:I = 0x3

.field public static final PLAYBACK:I = 0x1a

.field public static final PLAYBACK_MISSING:I = 0x13

.field private static final PROCESS:Ljava/lang/String;

.field public static final QUEUE_BUSY:I = 0x17

.field private static final REASONS:[Ljava/lang/String;

.field public static final REFUSED:I = 0x7

.field private static final RETAINED_AT:[[[J

.field private static final RETAINED_SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final RETAINED_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field public static final SEARCH_CANDIDATES:I = 0x2e

.field public static final SEARCH_DIAGNOSTIC:I = 0x23

.field public static final SEARCH_EMPTY:I = 0x1d

.field private static final SEARCH_FIELDS:[Ljava/lang/String;

.field public static final SELECT:I = 0x12

.field public static final SELECTED_OBSERVATION:I = 0x2b

.field public static final SELECTED_OBSERVATION_INVALIDATED:I = 0x2c

.field public static final SELECTED_RECOVERY:I = 0x25

.field public static final SERVICE:I = 0x6

.field public static final SESSION_AMBIGUOUS:I = 0x18

.field public static final SESSION_COMPAT:I = 0x1c

.field public static final SESSION_MISSING:I = 0x19

.field public static final SIGNER:I = 0x5

.field public static final SOURCE8_FLAG_FILTERED:I = 0x29

.field public static final SOURCE8_MISSING:I = 0x2a

.field public static final SOURCE8_PRESENT:I = 0x28

.field private static final STAGES:[Ljava/lang/String;

.field public static final STALE:I = 0xa

.field public static final STRICT_OWNER_BEGIN:I = 0x2f

.field public static final STRICT_OWNER_BOUNDARY:I = 0x33

.field public static final STRICT_OWNER_ISSUED:I = 0x31

.field public static final STRICT_OWNER_REJECTED:I = 0x30

.field public static final STRICT_OWNER_RETIRED:I = 0x32

.field public static final SUSPENDED:I = 0x8

.field public static final TIMEOUT:I = 0x2

.field public static final TITLE_MISMATCH:I = 0x1e

.field private static final TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field public static final UNAVAILABLE:I = 0xb

.field private static volatile lyricBuild:Ljava/lang/String;

.field private static lyricIdentityQueued:Z

.field private static volatile lyricPackageProfile:Ljava/lang/String;

.field private static volatile lyricProfile:Ljava/lang/String;

.field private static lyricReportedDrop:J

.field private static neteaseEventSequence:J

.field private static neteaseFlagValue:I

.field private static neteaseReadSequence:J

.field private static nextOwner:I

.field private static registered:I

.field private static sourceOverflow:J


# direct methods
.method static constructor <clinit>()V
    .registers 60

    .line 39
    const-string v58, "album_tie"

    const-string v59, "pause_boundary"

    const-string v1, "native_received"

    const-string v2, "native_accepted"

    const-string v3, "native_rejected"

    const-string v4, "provider_started"

    const-string v5, "provider_ineligible"

    const-string v6, "request_started"

    const-string v7, "request_failed"

    const-string v8, "request_matched"

    const-string v9, "document_accepted"

    const-string v10, "document_rejected"

    const-string v11, "host_present"

    const-string v12, "host_no_document"

    const-string v13, "host_geometry"

    const-string v14, "host_hidden"

    const-string v15, "external_route"

    const-string v16, "cache_hit"

    const-string v17, "sample_rejected"

    const-string v18, "view_draw"

    const-string v19, "selection"

    const-string v20, "availability"

    const-string v21, "browser_connect"

    const-string v22, "browser_close"

    const-string v23, "callback_drop"

    const-string v24, "clear"

    const-string v25, "capability"

    const-string v26, "metadata"

    const-string v27, "playback"

    const-string v28, "package_change"

    const-string v29, "session_compat"

    const-string v30, "external_metadata"

    const-string v31, "external_playback"

    const-string v32, "netease_flag_init"

    const-string v33, "netease_flag_change"

    const-string v34, "netease_helper"

    const-string v35, "netease_directory"

    const-string v36, "search_diagnostic"

    const-string v37, "manual_veto_retired"

    const-string v38, "selected_recovery"

    const-string v39, "native_pause_receipt"

    const-string v40, "pause_document_retire"

    const-string v41, "pause_display_invalidated"

    const-string v42, "desktop_owner_created"

    const-string v43, "desktop_owner_closed"

    const-string v44, "selected_observation"

    const-string v45, "selected_observation_invalidated"

    const-string v46, "card_observation_handoff"

    const-string v47, "search_candidates"

    const-string v48, "strict_owner_begin"

    const-string v49, "strict_owner_rejected"

    const-string v50, "strict_owner_issued"

    const-string v51, "strict_owner_retired"

    const-string v52, "strict_owner_boundary"

    const-string v53, "lyric_frame_document"

    const-string v54, "lyric_frame_clock"

    const-string v55, "lyric_frame_host"

    const-string v56, "lyric_frame_submit"

    const-string v57, "lyric_frame_draw"

    filled-new-array/range {v1 .. v59}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    .line 49
    const-string v47, "lyric_rate_limit"

    const-string v48, "lyric_plain"

    const-string v1, "observed"

    const-string v2, "ok"

    const-string v3, "timeout"

    const-string v4, "permission"

    const-string v5, "identity"

    const-string v6, "signer"

    const-string v7, "service"

    const-string v8, "refused"

    const-string v9, "suspended"

    const-string v10, "destroyed"

    const-string v11, "stale"

    const-string v12, "unavailable"

    const-string v13, "disabled"

    const-string v14, "launch"

    const-string v15, "lyrics_unavailable"

    const-string v16, "failed"

    const-string v17, "cancelled"

    const-string v18, "metadata_changed"

    const-string v19, "metadata_missing"

    const-string v20, "playback_missing"

    const-string v21, "candidate_mismatch"

    const-string v22, "candidate_ambiguous"

    const-string v23, "network"

    const-string v24, "queue_busy"

    const-string v25, "session_ambiguous"

    const-string v26, "session_missing"

    const-string v27, "geometry_width"

    const-string v28, "geometry_height"

    const-string v29, "geometry_disc"

    const-string v30, "search_empty"

    const-string v31, "title_mismatch"

    const-string v32, "candidate_invalid"

    const-string v33, "artist_mismatch"

    const-string v34, "duration_mismatch"

    const-string v35, "flag_missing"

    const-string v36, "flag_zero"

    const-string v37, "flag_one"

    const-string v38, "flag_other"

    const-string v39, "helper_enabled"

    const-string v40, "helper_disabled"

    const-string v41, "source8_present"

    const-string v42, "source8_flag_filtered"

    const-string v43, "source8_missing"

    const-string v44, "lyric_uncollected"

    const-string v45, "lyric_format"

    const-string v46, "lyric_business"

    filled-new-array/range {v1 .. v48}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    .line 57
    const-string v12, "app:com.luna.music.car"

    const-string v13, "app:com.fenghuolun.audio.player"

    const-string v1, "unknown"

    const-string v2, "oem:bluetooth"

    const-string v3, "oem:usb"

    const-string v4, "oem:fm"

    const-string v5, "oem:mini"

    const-string v6, "oem:qq"

    const-string v7, "oem:ximalaya"

    const-string v8, "oem:vohico"

    const-string v9, "oem:netease"

    const-string v10, "oem:bilibili"

    const-string v11, "oem:yunting"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    .line 61
    const-string v12, "com.luna.music.car"

    const-string v13, "com.fenghuolun.audio.player"

    const-string v1, "none"

    const-string v2, "none"

    const-string v3, "none"

    const-string v4, "none"

    const-string v5, "none"

    const-string v6, "none"

    const-string v7, "none"

    const-string v8, "none"

    const-string v9, "none"

    const-string v10, "none"

    const-string v11, "none"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_PACKAGES:[Ljava/lang/String;

    .line 64
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v1, v1

    add-int/lit8 v1, v1, 0x40

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    .line 65
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_PACKAGES:[Ljava/lang/String;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    .line 66
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v0, v0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    .line 68
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v1, v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v2, v2

    const/4 v3, 0x3

    new-array v4, v3, [I

    const/4 v5, 0x2

    aput v2, v4, v5

    const/4 v2, 0x1

    aput v1, v4, v2

    const/4 v1, 0x0

    aput v0, v4, v1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v7, v3, [I

    aput v6, v7, v5

    aput v4, v7, v2

    aput v0, v7, v1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    .line 69
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v7, v3, [I

    aput v6, v7, v5

    aput v4, v7, v2

    aput v0, v7, v1

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 70
    const/16 v0, 0x10

    new-array v4, v0, [Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 71
    new-array v0, v0, [Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    .line 73
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PROCESS:Ljava/lang/String;

    .line 76
    const-string v0, "other"

    const-string v4, "unobserved"

    const-string v6, "missing"

    const-string v7, "0"

    const-string v8, "1"

    filled-new-array {v6, v7, v8, v0, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FLAG_VALUES:[Ljava/lang/String;

    .line 77
    const-string v0, "na"

    const-string v4, "unknown"

    filled-new-array {v7, v8, v4, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->BOOL_VALUES:[Ljava/lang/String;

    .line 78
    const/4 v0, 0x4

    new-array v6, v0, [I

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->NETEASE_LAST_STATE:[I

    .line 79
    sput v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlagValue:I

    .line 84
    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricBuild:Ljava/lang/String;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricProfile:Ljava/lang/String;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricPackageProfile:Ljava/lang/String;

    .line 86
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_DROP:Ljava/util/concurrent/atomic/AtomicLong;

    .line 87
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_API_ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_API_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 89
    const-string v12, "kuwo"

    const-string v13, "session"

    const-string v6, "route"

    const-string v7, "netease"

    const-string v8, "lrclib"

    const-string v9, "soda"

    const-string v10, "qq"

    const-string v11, "kugou"

    filled-new-array/range {v6 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PROVIDERS:[Ljava/lang/String;

    .line 90
    const-string v15, "display"

    const-string v16, "sink"

    const-string v6, "start"

    const-string v7, "terminal"

    const-string v8, "candidates"

    const-string v9, "http"

    const-string v10, "cooldown"

    const-string v11, "retry"

    const-string v12, "cache"

    const-string v13, "metadata"

    const-string v14, "delivery"

    filled-new-array/range {v6 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PHASES:[Ljava/lang/String;

    .line 298
    const-string v23, "duration_pass"

    const-string v24, "match_outcome"

    const-string v6, "title_chars"

    const-string v7, "artist_chars"

    const-string v8, "album_chars"

    const-string v9, "title_cf"

    const-string v10, "artist_cf"

    const-string v11, "album_cf"

    const-string v12, "title_controls"

    const-string v13, "artist_controls"

    const-string v14, "album_controls"

    const-string v15, "title_edge_zwsp"

    const-string v16, "artist_edge_zwsp"

    const-string v17, "album_edge_zwsp"

    const-string v18, "returned_bucket"

    const-string v19, "examined"

    const-string v20, "title_pass"

    const-string v21, "valid_pass"

    const-string v22, "artist_pass"

    filled-new-array/range {v6 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->SEARCH_FIELDS:[Ljava/lang/String;

    .line 444
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v7, v3, [I

    aput v6, v7, v5

    aput v4, v7, v2

    aput v0, v7, v1

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[J

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_AT:[[[J

    .line 445
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v7, v3, [I

    aput v6, v7, v5

    aput v4, v7, v2

    aput v0, v7, v1

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v0, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 446
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    .line 450
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v4, v4

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v6, v6

    new-array v3, v3, [I

    aput v6, v3, v5

    aput v4, v3, v2

    aput v0, v3, v1

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FAILURES:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    .line 451
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LATEST_FAILURE:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricProfile:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$002(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 15
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricProfile:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricBuild:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 15
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricBuild:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_API_ACCEPTED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$1300()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_API_REJECTED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$1500()I
    .registers 1

    .line 15
    sget v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlagValue:I

    return v0
.end method

.method static synthetic access$1600()J
    .registers 2

    .line 15
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseReadSequence:J

    return-wide v0
.end method

.method static synthetic access$1700()J
    .registers 2

    .line 15
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseEventSequence:J

    return-wide v0
.end method

.method static synthetic access$1708()J
    .registers 4

    .line 15
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseEventSequence:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseEventSequence:J

    return-wide v0
.end method

.method static synthetic access$1800()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FLAG_VALUES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1900()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->BOOL_VALUES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PROCESS:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2000()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->SEARCH_FIELDS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2200()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$2400()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300()Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricPackageProfile:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 15
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricPackageProfile:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_DROP:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$500()J
    .registers 2

    .line 15
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricReportedDrop:J

    return-wide v0
.end method

.method static synthetic access$502(J)J
    .registers 2

    .line 15
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricReportedDrop:J

    return-wide p0
.end method

.method static synthetic access$600()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$800()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PROVIDERS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900()[Ljava/lang/String;
    .registers 1

    .line 15
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PHASES:[Ljava/lang/String;

    return-object v0
.end method

.method static albumTie(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    .registers 12

    .line 341
    if-eqz p0, :cond_30

    :try_start_2
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_30

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_30

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/AlbumTieDiagnostics;->valid([I)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_30

    .line 342
    :cond_17
    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;

    invoke-direct {v9, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;-><init>([I)V

    const/16 v1, 0x39

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    invoke-static/range {v1 .. v9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;)V
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_29

    .line 343
    goto :goto_2f

    :catchall_29
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 344
    :goto_2f
    return-void

    .line 341
    :cond_30
    :goto_30
    return-void
.end method

.method public static capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 12

    .line 214
    :try_start_0
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v1

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-wide/16 v6, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object v0

    .line 215
    :catchall_15
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V
    .registers 32

    .line 554
    move-object/from16 v0, p2

    move/from16 v1, p11

    invoke-static/range {p0 .. p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuityReason(II)Z

    move-result v2

    if-eqz v2, :cond_51

    if-eqz v0, :cond_51

    const-wide/16 v2, 0x0

    cmp-long v4, p3, v2

    if-lez v4, :cond_51

    cmp-long v4, p5, v2

    if-ltz v4, :cond_51

    cmp-long v4, p7, v2

    if-ltz v4, :cond_51

    cmp-long v2, p9, v2

    if-ltz v2, :cond_51

    if-ltz v1, :cond_51

    const/4 v2, 0x3

    if-le v1, v2, :cond_24

    goto :goto_51

    .line 555
    :cond_24
    :try_start_24
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    move-object v4, v2

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    const-wide/16 v8, 0x0

    const/16 v19, 0x0

    move-object v0, v4

    move-wide v4, v5

    const-wide/16 v6, 0x0

    move-wide/from16 v10, p3

    move-wide/from16 v12, p5

    move-wide/from16 v14, p7

    move-wide/from16 v16, p9

    move/from16 v18, p11

    invoke-direct/range {v0 .. v19}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    move/from16 v1, p0

    move/from16 v2, p1

    invoke-static {v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_49
    .catchall {:try_start_24 .. :try_end_49} :catchall_4a

    .line 556
    goto :goto_50

    :catchall_4a
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 557
    :goto_50
    return-void

    .line 554
    :cond_51
    :goto_51
    return-void
.end method

.method private static continuityReason(II)Z
    .registers 12

    .line 542
    const/16 v0, 0x29

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p0, v0, :cond_a

    if-nez p1, :cond_9

    move v1, v2

    :cond_9
    return v1

    .line 543
    :cond_a
    const/16 v0, 0x2a

    const/16 v3, 0x9

    const/16 v4, 0xa

    if-ne p0, v0, :cond_18

    if-eq p1, v3, :cond_16

    if-ne p1, v4, :cond_17

    :cond_16
    move v1, v2

    :cond_17
    return v1

    .line 544
    :cond_18
    const/16 v0, 0x2b

    const/4 v5, 0x5

    const/16 v6, 0xf

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/16 v9, 0x19

    if-ne p0, v0, :cond_3f

    if-eqz p1, :cond_3d

    if-eq p1, v2, :cond_3d

    if-eq p1, v9, :cond_3d

    const/16 p0, 0x18

    if-eq p1, p0, :cond_3d

    const/16 p0, 0x13

    if-eq p1, p0, :cond_3d

    const/16 p0, 0x12

    if-eq p1, p0, :cond_3d

    if-eq p1, v8, :cond_3d

    if-eq p1, v7, :cond_3d

    if-eq p1, v5, :cond_3d

    if-ne p1, v6, :cond_3e

    :cond_3d
    move v1, v2

    :cond_3e
    return v1

    .line 547
    :cond_3f
    const/16 v0, 0x2c

    if-ne p0, v0, :cond_53

    if-eq p1, v4, :cond_51

    const/16 p0, 0x10

    if-eq p1, p0, :cond_51

    if-eq p1, v3, :cond_51

    if-eq p1, v8, :cond_51

    if-eq p1, v7, :cond_51

    if-ne p1, v5, :cond_52

    :cond_51
    move v1, v2

    :cond_52
    return v1

    .line 549
    :cond_53
    const/16 v0, 0x2d

    if-ne p0, v0, :cond_63

    if-eqz p1, :cond_61

    if-eq p1, v9, :cond_61

    if-eq p1, v2, :cond_61

    if-eq p1, v4, :cond_61

    if-ne p1, v6, :cond_62

    :cond_61
    move v1, v2

    :cond_62
    return v1

    .line 550
    :cond_63
    return v1
.end method

.method public static current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 221
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object v0

    :catchall_9
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 5

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 570
    const/4 v1, 0x0

    :try_start_4
    invoke-static {p0, p1, p2, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    .line 571
    monitor-exit v0

    return-void

    .line 569
    :catchall_9
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
    .registers 6

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 573
    const/4 v1, 0x0

    :try_start_4
    invoke-static {p0, p1, p2, p3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    .line 574
    monitor-exit v0

    return-void

    .line 572
    :catchall_9
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;)V
    .registers 13

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 576
    const/4 v7, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    :try_start_9
    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_e

    .line 577
    monitor-exit v1

    return-void

    .line 575
    :catchall_e
    move-exception v0

    move-object p0, v0

    :try_start_10
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_e

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;)V
    .registers 15

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 579
    const/4 v8, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    :try_start_a
    invoke-static/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_f

    .line 580
    monitor-exit v1

    return-void

    .line 578
    :catchall_f
    move-exception v0

    move-object p0, v0

    :try_start_11
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_f

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;)V
    .registers 17

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 582
    const/4 v9, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    :try_start_c
    invoke-static/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_11

    .line 583
    monitor-exit v1

    return-void

    .line 581
    :catchall_11
    move-exception v0

    move-object p0, v0

    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_11

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;)V
    .registers 19

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 585
    const/4 v10, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    :try_start_f
    invoke-static/range {v2 .. v10}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_14

    .line 586
    monitor-exit v1

    return-void

    .line 584
    :catchall_14
    move-exception v0

    move-object p0, v0

    :try_start_16
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_14

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;)V
    .registers 21

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 588
    const/4 v11, 0x0

    move v2, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    :try_start_12
    invoke-static/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_17

    .line 589
    monitor-exit v1

    return-void

    .line 587
    :catchall_17
    move-exception v0

    move-object p0, v0

    :try_start_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_17

    throw p0
.end method

.method private static declared-synchronized enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;)V
    .registers 35

    move/from16 v6, p0

    move/from16 v14, p1

    const-class v22, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v22

    .line 591
    if-ltz v6, :cond_119

    :try_start_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->STAGES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_119

    if-ltz v14, :cond_119

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v0, v0

    if-lt v14, v0, :cond_17

    goto/16 :goto_119

    .line 592
    :cond_17
    if-nez p2, :cond_1f

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_9 .. :try_end_1d} :catchall_116

    move-object v9, v0

    goto :goto_21

    :cond_1f
    move-object/from16 v9, p2

    :goto_21
    if-nez v9, :cond_25

    monitor-exit v22

    return-void

    .line 593
    :cond_25
    :try_start_25
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 594
    invoke-static {v6, v14, v9, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->observeFailure(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)V

    .line 595
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    iget v1, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, v6

    aget-wide v0, v0, v14

    .line 596
    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-nez v2, :cond_44

    goto :goto_47

    :cond_44
    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    :goto_47
    move-wide v15, v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->COUNTS:[[[J

    iget v1, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, v6

    aput-wide v15, v0, v14

    .line 597
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    iget v1, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, v6

    aget-wide v0, v0, v14

    .line 598
    const/4 v2, 0x2

    if-le v6, v2, :cond_6f

    const/16 v2, 0xa

    if-lt v6, v2, :cond_67

    const/16 v2, 0x11

    if-le v6, v2, :cond_6f

    :cond_67
    const/16 v2, 0x24

    if-lt v6, v2, :cond_6c

    goto :goto_6f

    :cond_6c
    const-wide/16 v2, 0xfa

    goto :goto_71

    :cond_6f
    :goto_6f
    const-wide/16 v2, 0x1388

    .line 599
    :goto_71
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v4, v4, v5

    aget-object v4, v4, v6

    aget-object v4, v4, v14

    .line 600
    invoke-static {v4, v9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sameTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z

    move-result v4

    .line 601
    const/16 v23, 0x0

    if-eqz p3, :cond_95

    if-eqz v4, :cond_93

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->NETEASE_LAST_STATE:[I

    add-int/lit8 v5, v6, -0x1f

    aget v4, v4, v5

    invoke-virtual/range {p3 .. p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fingerprint()I

    move-result v5
    :try_end_8f
    .catchall {:try_start_25 .. :try_end_8f} :catchall_116

    if-ne v4, v5, :cond_93

    const/4 v4, 0x1

    goto :goto_95

    :cond_93
    move/from16 v4, v23

    .line 602
    :cond_95
    :goto_95
    if-eqz v4, :cond_a5

    const-wide/16 v4, 0x0

    cmp-long v4, v0, v4

    if-eqz v4, :cond_a5

    sub-long v0, v12, v0

    cmp-long v0, v0, v2

    if-gez v0, :cond_a5

    monitor-exit v22

    return-void

    .line 603
    :cond_a5
    if-eqz p3, :cond_b1

    :try_start_a7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->NETEASE_LAST_STATE:[I

    add-int/lit8 v1, v6, -0x1f

    invoke-virtual/range {p3 .. p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->fingerprint()I

    move-result v2

    aput v2, v0, v1

    .line 604
    :cond_b1
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v1, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, v6

    aput-object v9, v0, v14

    .line 605
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LAST:[[[J

    iget v1, v9, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, v6

    aput-wide v12, v0, v14

    .line 606
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v17

    .line 607
    sget-wide v19, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    .line 609
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->remainingCapacity()I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_e5

    .line 610
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static/range {v23 .. v23}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V
    :try_end_e3
    .catchall {:try_start_a7 .. :try_end_e3} :catchall_116

    monitor-exit v22

    return-void

    .line 612
    :cond_e5
    :try_start_e5
    invoke-static {v6, v14, v9, v12, v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->retain(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Z

    move-result v21
    :try_end_e9
    .catchall {:try_start_e5 .. :try_end_e9} :catchall_116

    .line 613
    :try_start_e9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    move-object v1, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$5;

    move-object/from16 v8, p3

    move-object/from16 v7, p4

    move-object/from16 v5, p5

    move-object/from16 v4, p6

    move-object/from16 v3, p7

    move-object/from16 v2, p8

    move-object/from16 v24, v1

    move-object/from16 v1, p9

    invoke-direct/range {v0 .. v21}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJIJJJZ)V

    move-object/from16 v1, v24

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 629
    invoke-static/range {v23 .. v23}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->enqueued(Z)V
    :try_end_109
    .catch Ljava/lang/RuntimeException; {:try_start_e9 .. :try_end_109} :catch_10a
    .catchall {:try_start_e9 .. :try_end_109} :catchall_116

    goto :goto_113

    .line 630
    :catch_10a
    move-exception v0

    :try_start_10b
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static/range {v23 .. v23}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V
    :try_end_113
    .catchall {:try_start_10b .. :try_end_113} :catchall_116

    :goto_113
    nop

    .line 631
    monitor-exit v22

    return-void

    .line 590
    :catchall_116
    move-exception v0

    :try_start_117
    monitor-exit v22
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_116

    throw v0

    .line 591
    :cond_119
    :goto_119
    monitor-exit v22

    return-void
.end method

.method private static declared-synchronized failureFields(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Ljava/lang/String;
    .registers 8

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 476
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LATEST_FAILURE:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v1, v1, v2

    .line 477
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_17

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {v4, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sameFailureScope(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z

    move-result p0

    if-eqz p0, :cond_17

    move p0, v2

    goto :goto_18

    :cond_17
    move p0, v3

    .line 478
    :goto_18
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " failure_stage="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p0, :cond_29

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->stage:I

    add-int/2addr v5, v2

    goto :goto_2a

    :cond_29
    move v5, v3

    :goto_2a
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " failure_reason="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz p0, :cond_39

    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->reason:I

    add-int/2addr v3, v2

    :cond_39
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " failure_first_mono_ms="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 479
    const-wide/16 v3, 0x0

    if-eqz p0, :cond_4a

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->first:J

    goto :goto_4b

    :cond_4a
    move-wide v5, v3

    :goto_4b
    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " failure_last_mono_ms="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p0, :cond_5a

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->last:J

    goto :goto_5b

    :cond_5a
    move-wide v5, v3

    :goto_5b
    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " failure_count="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 480
    if-eqz p0, :cond_69

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->count:J

    :cond_69
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_71
    .catchall {:try_start_3 .. :try_end_71} :catchall_73

    .line 478
    monitor-exit v0

    return-object p0

    .line 475
    :catchall_73
    move-exception p0

    :try_start_74
    monitor-exit v0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_73

    throw p0
.end method

.method static declared-synchronized follow(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;)V
    .registers 15

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 509
    if-eqz p0, :cond_5a

    if-nez p1, :cond_8

    goto :goto_5a

    .line 510
    :cond_8
    const/4 v2, 0x0

    :try_start_9
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->remainingCapacity()I

    move-result v0

    const/16 v3, 0x8

    if-gt v0, v3, :cond_21

    .line 511
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V
    :try_end_1f
    .catchall {:try_start_9 .. :try_end_1f} :catchall_4a

    monitor-exit v1

    return-void

    .line 513
    :cond_21
    :try_start_21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 514
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;->gate:I

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    move v0, v2

    :goto_30
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->eventAdmission(Z)Z

    move-result v12

    .line 515
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v10

    .line 516
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$4;

    move-object v4, p0

    move-object v9, p1

    invoke-direct/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJLcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;JZ)V

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 531
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->enqueued(Z)V
    :try_end_49
    .catchall {:try_start_21 .. :try_end_49} :catchall_4a

    goto :goto_53

    .line 532
    :catchall_4a
    move-exception v0

    :try_start_4b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V
    :try_end_53
    .catchall {:try_start_4b .. :try_end_53} :catchall_56

    :goto_53
    nop

    .line 533
    monitor-exit v1

    return-void

    .line 508
    :catchall_56
    move-exception v0

    move-object p0, v0

    :try_start_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_56

    throw p0

    .line 509
    :cond_5a
    :goto_5a
    monitor-exit v1

    return-void
.end method

.method static health(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Ljava/lang/String;)V
    .registers 15

    .line 416
    const/4 v1, 0x1

    :try_start_1
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->healthAdmission()Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 417
    :cond_8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    if-nez v0, :cond_f

    return-void

    .line 419
    :cond_f
    if-eqz p0, :cond_29

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    if-ne v2, v3, :cond_29

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_29

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_29

    move-object v4, p0

    goto :goto_2a

    :cond_29
    move-object v4, v0

    .line 420
    :goto_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 421
    sget-wide v11, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    .line 422
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->failureFields(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Ljava/lang/String;

    move-result-object v10

    .line 423
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;

    move-object v9, p1

    invoke-direct/range {v3 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJLjava/lang/String;Ljava/lang/String;J)V

    invoke-virtual {p0, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 441
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->enqueued(Z)V
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_47

    .line 442
    goto :goto_50

    :catchall_47
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V

    .line 443
    :goto_50
    return-void
.end method

.method private static isFailure(II)Z
    .registers 7

    .line 458
    const/4 v0, 0x7

    const/4 v1, 0x0

    if-ne p0, v0, :cond_9

    const/16 v0, 0x2f

    if-ne p1, v0, :cond_9

    return v1

    .line 459
    :cond_9
    const/16 v0, 0x30

    const/4 v2, 0x1

    if-eq p0, v0, :cond_65

    const/16 v0, 0x33

    const/16 v3, 0xf

    if-ne p0, v0, :cond_17

    if-ne p1, v3, :cond_17

    goto :goto_65

    .line 460
    :cond_17
    const/16 v0, 0x29

    const/4 v4, 0x4

    if-lt p0, v0, :cond_3d

    .line 461
    const/16 v0, 0x2b

    if-eq p0, v0, :cond_2d

    const/16 v0, 0x2c

    if-ne p0, v0, :cond_25

    goto :goto_2d

    .line 463
    :cond_25
    const/16 v0, 0x2d

    if-ne p0, v0, :cond_2c

    if-ne p1, v3, :cond_2c

    move v1, v2

    :cond_2c
    return v1

    .line 462
    :cond_2d
    :goto_2d
    const/4 p0, 0x3

    if-eq p1, p0, :cond_3b

    if-eq p1, v4, :cond_3b

    const/4 p0, 0x5

    if-eq p1, p0, :cond_3b

    if-eq p1, v3, :cond_3b

    const/16 p0, 0x18

    if-ne p1, p0, :cond_3c

    :cond_3b
    move v1, v2

    :cond_3c
    return v1

    .line 465
    :cond_3d
    const/16 v0, 0x28

    if-eq p0, v0, :cond_64

    const/16 v0, 0x1f

    if-lt p0, v0, :cond_49

    const/16 v0, 0x22

    if-le p0, v0, :cond_64

    :cond_49
    if-gt p1, v2, :cond_63

    const/4 p1, 0x2

    if-eq p0, p1, :cond_63

    if-eq p0, v4, :cond_63

    const/4 p1, 0x6

    if-eq p0, p1, :cond_63

    const/16 p1, 0x9

    if-eq p0, p1, :cond_63

    const/16 p1, 0xc

    if-eq p0, p1, :cond_63

    const/16 p1, 0x10

    if-eq p0, p1, :cond_63

    const/16 p1, 0x16

    if-ne p0, p1, :cond_64

    :cond_63
    move v1, v2

    :cond_64
    return v1

    .line 459
    :cond_65
    :goto_65
    return v2
.end method

.method static lyricFrame(ILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[J)V
    .registers 31

    .line 390
    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const/16 v3, 0x34

    if-lt v0, v3, :cond_4e

    const/16 v3, 0x38

    if-gt v0, v3, :cond_4e

    if-eqz v1, :cond_4e

    :try_start_10
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->valid([J)Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_4e

    .line 391
    :cond_17
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;

    invoke-direct {v7, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;-><init>([J)V

    .line 392
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v9, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget-wide v10, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    const/4 v1, 0x0

    aget-wide v18, v2, v1

    const/4 v1, 0x1

    aget-wide v20, v2, v1

    const/16 v1, 0x12

    aget-wide v22, v2, v1

    const/16 v26, 0x0

    const/16 v27, 0x0

    const-wide/16 v24, 0x0

    move-wide/from16 v16, v3

    invoke-direct/range {v8 .. v27}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    move-object v2, v8

    .line 394
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;)V
    :try_end_46
    .catchall {:try_start_10 .. :try_end_46} :catchall_47

    .line 395
    goto :goto_4d

    :catchall_47
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 396
    :goto_4d
    return-void

    .line 390
    :cond_4e
    :goto_4e
    return-void
.end method

.method static declared-synchronized lyricIdentity(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 125
    if-eqz p0, :cond_22

    :try_start_5
    sget-boolean v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricIdentityQueued:Z
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_1f

    if-eqz v1, :cond_a

    goto :goto_22

    .line 126
    :cond_a
    :try_start_a
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;

    invoke-direct {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 137
    const/4 p0, 0x1

    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricIdentityQueued:Z
    :try_end_17
    .catchall {:try_start_a .. :try_end_17} :catchall_18

    goto :goto_1d

    :catchall_18
    move-exception p0

    const/4 p0, 0x0

    :try_start_1a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1f

    .line 138
    :goto_1d
    monitor-exit v0

    return-void

    .line 124
    :catchall_1f
    move-exception p0

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0

    .line 125
    :cond_22
    :goto_22
    monitor-exit v0

    return-void
.end method

.method static lyricPlatform(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)I
    .registers 5

    .line 140
    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    .line 141
    :cond_4
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v1, v1, v2

    .line 142
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    const/16 v3, 0xb

    if-ne v2, v3, :cond_12

    const/4 p0, 0x3

    return p0

    .line 143
    :cond_12
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    const/4 v2, 0x5

    if-eq p0, v2, :cond_4e

    const-string p0, "com.tencent.qqmusic"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4e

    const-string p0, "com.tencent.qqmusiccar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    goto :goto_4e

    .line 144
    :cond_28
    const-string p0, "com.kugou.android"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4d

    const-string p0, "com.kugou.android.auto"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    goto :goto_4d

    .line 145
    :cond_39
    const-string p0, "cn.kuwo.player"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4b

    const-string p0, "cn.kuwo.kwmusiccar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4a

    goto :goto_4b

    .line 146
    :cond_4a
    return v0

    .line 145
    :cond_4b
    :goto_4b
    const/4 p0, 0x6

    return p0

    .line 144
    :cond_4d
    :goto_4d
    return v2

    .line 143
    :cond_4e
    :goto_4e
    const/4 p0, 0x4

    return p0
.end method

.method static lyrics(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JIIIIJJJJ)V
    .registers 39

    .line 151
    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    if-eqz p0, :cond_78

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_78

    if-ltz p3, :cond_78

    if-ltz v9, :cond_78

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PROVIDERS:[Ljava/lang/String;

    array-length v0, v0

    if-ge v9, v0, :cond_78

    if-ltz v10, :cond_78

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_PHASES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v10, v0, :cond_78

    if-ltz v11, :cond_78

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->REASONS:[Ljava/lang/String;

    array-length v0, v0

    if-lt v11, v0, :cond_26

    goto :goto_78

    .line 154
    :cond_26
    const/16 v22, 0x0

    :try_start_28
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->remainingCapacity()I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_3f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_DROP:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static/range {v22 .. v22}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V

    return-void

    .line 155
    :cond_3f
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 156
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Writer;->QUEUE:Ljava/util/concurrent/ThreadPoolExecutor;

    move-object v1, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;

    move-wide/from16 v6, p1

    move/from16 v8, p3

    move-wide/from16 v14, p7

    move-wide/from16 v16, p9

    move-wide/from16 v18, p11

    move-wide/from16 v20, p13

    move-object/from16 v23, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v21}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJIIIIJJJJJ)V

    move-object/from16 v1, v23

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 181
    invoke-static/range {v22 .. v22}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->enqueued(Z)V
    :try_end_6d
    .catchall {:try_start_28 .. :try_end_6d} :catchall_6e

    .line 182
    goto :goto_77

    :catchall_6e
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LYRIC_DROP:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    invoke-static/range {v22 .. v22}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->rejected(Z)V

    .line 183
    :goto_77
    return-void

    .line 152
    :cond_78
    :goto_78
    return-void
.end method

.method public static declared-synchronized neteaseDirectory(ZIZ)V
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 293
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_9

    move p1, v1

    goto :goto_e

    :cond_9
    if-ne p1, v2, :cond_d

    move p1, v2

    goto :goto_e

    :cond_d
    const/4 p1, 0x2

    .line 294
    :goto_e
    if-eqz p2, :cond_13

    const/16 v3, 0x28

    goto :goto_1a

    :cond_13
    if-eqz p0, :cond_18

    const/16 v3, 0x2a

    goto :goto_1a

    :cond_18
    const/16 v3, 0x29

    .line 295
    :goto_1a
    const/16 v4, 0x8

    :try_start_1c
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v4

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    if-eqz p2, :cond_25

    move v1, v2

    :cond_25
    const/4 p2, 0x3

    invoke-direct {v5, p2, p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;-><init>(IIII)V

    .line 294
    const/16 p0, 0x22

    invoke-static {p0, v3, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
    :try_end_2e
    .catchall {:try_start_1c .. :try_end_2e} :catchall_2f

    goto :goto_35

    .line 296
    :catchall_2f
    move-exception p0

    :try_start_30
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J
    :try_end_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_38

    :goto_35
    nop

    .line 297
    monitor-exit v0

    return-void

    .line 292
    :catchall_38
    move-exception p0

    :try_start_39
    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method public static declared-synchronized neteaseFlag(Ljava/lang/String;Z)V
    .registers 8

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 262
    const/4 v1, 0x3

    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_1d

    :cond_8
    :try_start_8
    const-string v2, "0"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    const/4 p0, 0x1

    goto :goto_1d

    :cond_12
    const-string v2, "1"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const/4 p0, 0x2

    goto :goto_1d

    :cond_1c
    move p0, v1

    :goto_1d
    sput p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlagValue:I

    .line 263
    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseReadSequence:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long p0, v2, v4

    if-gez p0, :cond_31

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseReadSequence:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseReadSequence:J

    .line 264
    :cond_31
    if-eqz p1, :cond_36

    const/16 p0, 0x20

    goto :goto_38

    :cond_36
    const/16 p0, 0x1f

    :goto_38
    sget p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlagValue:I

    add-int/lit8 p1, p1, 0x22

    .line 265
    const/16 v2, 0x8

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    invoke-direct {v3, v1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;-><init>(IIII)V

    .line 264
    invoke-static {p0, p1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
    :try_end_4a
    .catchall {:try_start_8 .. :try_end_4a} :catchall_4b

    goto :goto_51

    .line 266
    :catchall_4b
    move-exception p0

    :try_start_4c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J
    :try_end_51
    .catchall {:try_start_4c .. :try_end_51} :catchall_54

    :goto_51
    nop

    .line 267
    monitor-exit v0

    return-void

    .line 261
    :catchall_54
    move-exception p0

    :try_start_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_54

    throw p0
.end method

.method public static declared-synchronized neteaseHelper(ZZ)V
    .registers 7

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 271
    if-eqz p1, :cond_8

    const/16 v1, 0x26

    goto :goto_a

    :cond_8
    const/16 v1, 0x27

    :goto_a
    const/16 v2, 0x8

    :try_start_c
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;

    .line 272
    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    const/4 v4, 0x3

    invoke-direct {v3, p0, p1, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;-><init>(IIII)V

    .line 271
    const/16 p0, 0x21

    invoke-static {p0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;)V
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_21

    goto :goto_27

    .line 273
    :catchall_21
    move-exception p0

    :try_start_22
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_2a

    :goto_27
    nop

    .line 274
    monitor-exit v0

    return-void

    .line 270
    :catchall_2a
    move-exception p0

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p0
.end method

.method public static neteaseSource8(Ljava/lang/Object;)I
    .registers 8

    .line 278
    const/4 v0, 0x2

    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "iconList"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 279
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v1, p0, Ljava/util/List;

    if-nez v1, :cond_18

    return v0

    .line 280
    :cond_18
    check-cast p0, Ljava/util/List;

    .line 281
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0x80

    if-le v1, v3, :cond_23

    return v0

    .line 282
    :cond_23
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_56

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_27

    .line 283
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getMediaSource"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 284
    instance-of v3, v1, Ljava/lang/Integer;

    if-nez v3, :cond_4b

    return v0

    .line 285
    :cond_4b
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_57

    const/16 v3, 0x8

    if-ne v1, v3, :cond_27

    return v2

    .line 287
    :cond_56
    return v3

    .line 288
    :catchall_57
    move-exception p0

    return v0
.end method

.method private static observeFailure(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)V
    .registers 8

    .line 468
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->isFailure(II)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 469
    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FAILURES:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    iget v1, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, p0

    aget-object v0, v0, p1

    .line 470
    if-nez v0, :cond_27

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;-><init>(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FAILURES:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    iget v2, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v1, v1, v2

    aget-object v1, v1, p0

    aput-object v0, v1, p1

    iput p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->stage:I

    iput p1, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->reason:I

    .line 471
    :cond_27
    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sameTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z

    move-result p0

    if-nez p0, :cond_37

    iput-object p2, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iput-wide p3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->first:J

    const-wide/16 p0, 0x0

    iput-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->count:J

    .line 472
    :cond_37
    iput-wide p3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->last:J

    iget-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->count:J

    const-wide p3, 0x7fffffffffffffffL

    cmp-long p0, p0, p3

    if-gez p0, :cond_4b

    iget-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->count:J

    const-wide/16 p3, 0x1

    add-long/2addr p0, p3

    iput-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;->count:J

    .line 473
    :cond_4b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->LATEST_FAILURE:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FailureObservation;

    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aput-object v0, p0, p1

    .line 474
    return-void
.end method

.method static pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V
    .registers 29

    .line 357
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    if-eqz v0, :cond_59

    :try_start_8
    invoke-static/range {p1 .. p2}, Lcom/hozonauto/netahome/dockcard/media/PauseBoundaryDiagnostics;->valid(II)Z

    move-result v3

    if-nez v3, :cond_f

    goto :goto_59

    .line 359
    :cond_f
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v5, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v10, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    iget-wide v12, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    iget-wide v14, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    move-object/from16 v16, v4

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    move-wide/from16 v17, v3

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    move-wide/from16 v19, v3

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    mul-int/lit8 v0, v1, 0x20

    add-int v22, v0, v2

    const/16 v23, 0x0

    move-wide/from16 v24, v3

    move-object/from16 v4, v16

    move-wide/from16 v16, v17

    move-wide/from16 v18, v19

    move-wide/from16 v20, v24

    invoke-direct/range {v4 .. v23}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    move-object/from16 v16, v4

    .line 361
    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;

    invoke-direct {v13, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;-><init>(II)V

    const/16 v4, 0x3a

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v6, v16

    invoke-static/range {v4 .. v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$AlbumState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;)V
    :try_end_51
    .catchall {:try_start_8 .. :try_end_51} :catchall_52

    .line 362
    goto :goto_58

    :catchall_52
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 363
    :goto_58
    return-void

    .line 357
    :cond_59
    :goto_59
    return-void
.end method

.method static pauseRetirementBoundary(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;I)V
    .registers 3

    .line 352
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    const/4 v0, 0x3

    invoke-static {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->pauseBoundary(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;II)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    .line 353
    goto :goto_f

    :catchall_9
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 354
    :goto_f
    return-void
.end method

.method public static record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 4

    .line 564
    const/16 v0, 0x1f

    if-lt p0, v0, :cond_5

    return-void

    .line 565
    :cond_5
    const/16 v0, 0x2b

    if-lt p1, v0, :cond_18

    const/4 v0, 0x6

    if-ne p0, v0, :cond_10

    const/16 v0, 0x2e

    if-le p1, v0, :cond_18

    :cond_10
    const/4 v0, 0x7

    if-ne p0, v0, :cond_17

    const/16 v0, 0x2f

    if-eq p1, v0, :cond_18

    .line 566
    :cond_17
    return-void

    .line 567
    :cond_18
    :try_start_18
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_22

    :catchall_1c
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 568
    :goto_22
    return-void
.end method

.method public static repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    .registers 4

    .line 560
    const/16 v0, 0x24

    if-lt p0, v0, :cond_1a

    const/16 v0, 0x28

    if-gt p0, v0, :cond_1a

    if-ltz p1, :cond_1a

    const/16 v0, 0x21

    if-le p1, v0, :cond_f

    goto :goto_1a

    .line 561
    :cond_f
    :try_start_f
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    goto :goto_19

    :catchall_13
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 562
    :goto_19
    return-void

    .line 560
    :cond_1a
    :goto_1a
    return-void
.end method

.method public static declared-synchronized request(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 15

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 234
    const/4 v2, 0x0

    :try_start_4
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_3e

    if-nez v0, :cond_c

    monitor-exit v1

    return-object v2

    .line 235
    :cond_c
    :try_start_c
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v11

    const/4 v13, 0x0

    invoke-direct/range {v3 .. v13}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    .line 236
    const/4 v0, 0x0

    :goto_21
    const/16 v4, 0x10

    if-ge v0, v4, :cond_3c

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v4, v4, v0

    if-eqz v4, :cond_39

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p0, :cond_39

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aput-object v3, v4, v0
    :try_end_39
    .catchall {:try_start_c .. :try_end_39} :catchall_3e

    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    .line 237
    :cond_3c
    monitor-exit v1

    return-object v3

    .line 238
    :catchall_3e
    move-exception v0

    monitor-exit v1

    return-object v2
.end method

.method private static retain(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;J)Z
    .registers 12

    .line 490
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->isFailure(II)Z

    move-result v0

    .line 491
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le p0, v2, :cond_2f

    const/16 v3, 0xa

    if-eq p0, v3, :cond_2f

    const/16 v3, 0xb

    if-eq p0, v3, :cond_2f

    const/16 v3, 0xd

    if-eq p0, v3, :cond_2f

    const/16 v3, 0xe

    if-eq p0, v3, :cond_2f

    const/16 v3, 0xf

    if-eq p0, v3, :cond_2f

    const/16 v3, 0x11

    if-eq p0, v3, :cond_2f

    const/16 v3, 0x18

    if-eq p0, v3, :cond_2f

    const/16 v3, 0x1a

    if-eq p0, v3, :cond_2f

    const/16 v3, 0x1e

    if-ne p0, v3, :cond_2d

    goto :goto_2f

    :cond_2d
    move v3, v1

    goto :goto_30

    :cond_2f
    :goto_2f
    move v3, v2

    .line 493
    :goto_30
    const/16 v4, 0x1f

    if-lt p0, v4, :cond_38

    const/16 v4, 0x22

    if-le p0, v4, :cond_3c

    :cond_38
    if-nez v0, :cond_42

    if-eqz v3, :cond_42

    .line 494
    :cond_3c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    return v1

    .line 496
    :cond_42
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v4, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v4

    aget-object v3, v3, p0

    aget-object v3, v3, p1

    .line 497
    invoke-static {v3, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sameTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z

    move-result v3

    .line 498
    if-eqz v3, :cond_7b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_AT:[[[J

    iget v4, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v4

    aget-object v3, v3, p0

    aget-wide v3, v3, p1

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_7b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_AT:[[[J

    iget v4, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v3, v3, v4

    aget-object v3, v3, p0

    aget-wide v3, v3, p1

    sub-long v3, p3, v3

    const-wide/32 v5, 0xea60

    cmp-long v3, v3, v5

    if-gez v3, :cond_7b

    .line 499
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_SUPPRESSED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    return v1

    .line 501
    :cond_7b
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->eventAdmission(Z)Z

    move-result v0

    if-nez v0, :cond_82

    return v1

    .line 502
    :cond_82
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_TRACE:[[[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v1, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object v0, v0, v1

    aget-object v0, v0, p0

    aput-object p2, v0, p1

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->RETAINED_AT:[[[J

    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    aget-object p2, v0, p2

    aget-object p0, p2, p0

    aput-wide p3, p0, p1

    .line 503
    return v2
.end method

.method private static sameFailureScope(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z
    .registers 7

    .line 484
    const/4 v0, 0x0

    if-eqz p0, :cond_2b

    if-nez p1, :cond_6

    goto :goto_2b

    .line 485
    :cond_6
    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_26

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    if-ne v1, v2, :cond_25

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v3, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_25

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide p0, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    cmp-long p0, v1, p0

    if-nez p0, :cond_25

    const/4 v0, 0x1

    :cond_25
    return v0

    .line 487
    :cond_26
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sameTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z

    move-result p0

    return p0

    .line 484
    :cond_2b
    :goto_2b
    return v0
.end method

.method private static sameTrace(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Z
    .registers 6

    .line 453
    if-eqz p0, :cond_52

    if-eqz p1, :cond_52

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iget v1, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    if-ne v0, v1, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    iget-wide v2, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_52

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->origin:I

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->origin:I

    if-ne p0, p1, :cond_52

    const/4 p0, 0x1

    goto :goto_53

    :cond_52
    const/4 p0, 0x0

    :goto_53
    return p0
.end method

.method public static search(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    .registers 9

    .line 314
    if-eqz p0, :cond_a3

    :try_start_2
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_a3

    if-eqz p1, :cond_a3

    array-length v0, p1

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->SEARCH_FIELDS:[Ljava/lang/String;

    array-length v1, v1

    if-eq v0, v1, :cond_14

    goto/16 :goto_a3

    .line 315
    :cond_14
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;-><init>([I)V

    .line 316
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;->values:[I

    .line 317
    const/4 v1, 0x0

    move v2, v1

    :goto_1d
    const/16 v3, 0xc

    if-ge v2, v3, :cond_30

    aget v3, p1, v2

    if-ltz v3, :cond_2f

    aget v3, p1, v2

    const/16 v4, 0x200

    if-le v3, v4, :cond_2c

    goto :goto_2f

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1d

    :cond_2f
    :goto_2f
    return-void

    .line 318
    :cond_30
    const/4 v2, 0x3

    move v4, v2

    :goto_32
    if-ge v4, v3, :cond_40

    aget v5, p1, v4

    rem-int/lit8 v6, v4, 0x3

    aget v6, p1, v6

    if-le v5, v6, :cond_3d

    return-void

    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    .line 319
    :cond_40
    aget v4, p1, v3

    const/4 v5, -0x1

    if-lt v4, v5, :cond_9b

    aget v4, p1, v3

    const/4 v5, 0x4

    if-gt v4, v5, :cond_9b

    const/16 v4, 0xd

    aget v5, p1, v4

    if-ltz v5, :cond_9b

    aget v5, p1, v4

    if-gt v5, v2, :cond_9b

    const/16 v5, 0x12

    aget v6, p1, v5

    if-ltz v6, :cond_9b

    aget v6, p1, v5

    if-le v6, v2, :cond_5f

    goto :goto_9b

    .line 320
    :cond_5f
    aget v6, p1, v3

    if-gez v6, :cond_68

    aget v3, p1, v4

    if-eqz v3, :cond_6f

    goto :goto_6e

    :cond_68
    aget v4, p1, v4

    aget v3, p1, v3

    if-le v4, v3, :cond_6f

    :goto_6e
    return-void

    .line 321
    :cond_6f
    const/16 v3, 0xe

    :goto_71
    const/16 v4, 0x11

    if-gt v3, v4, :cond_86

    aget v4, p1, v3

    if-ltz v4, :cond_85

    aget v4, p1, v3

    add-int/lit8 v6, v3, -0x1

    aget v6, p1, v6

    if-le v4, v6, :cond_82

    goto :goto_85

    :cond_82
    add-int/lit8 v3, v3, 0x1

    goto :goto_71

    :cond_85
    :goto_85
    return-void

    .line 322
    :cond_86
    aget v3, p1, v5

    const/4 v6, 0x2

    if-eq v3, v6, :cond_8f

    aget v3, p1, v5

    if-ne v3, v2, :cond_94

    :cond_8f
    aget p1, p1, v4

    if-nez p1, :cond_94

    return-void

    .line 323
    :cond_94
    const/16 p1, 0x23

    const/4 v2, 0x0

    invoke-static {p1, v1, p0, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;)V
    :try_end_9a
    .catchall {:try_start_2 .. :try_end_9a} :catchall_9c

    .line 324
    goto :goto_a2

    .line 319
    :cond_9b
    :goto_9b
    return-void

    .line 324
    :catchall_9c
    move-exception p0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 325
    :goto_a2
    return-void

    .line 314
    :cond_a3
    :goto_a3
    return-void
.end method

.method static searchCandidates(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;[I)V
    .registers 9

    .line 329
    if-eqz p0, :cond_27

    :try_start_2
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_27

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/SearchCandidateDiagnostics;->valid([I)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_27

    .line 330
    :cond_11
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;

    invoke-direct {v6, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;-><init>([I)V

    const/16 v1, 0x2e

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p0

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;)V
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_20

    .line 331
    goto :goto_26

    :catchall_20
    move-exception v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 332
    :goto_26
    return-void

    .line 329
    :cond_27
    :goto_27
    return-void
.end method

.method private static declared-synchronized slot(I)I
    .registers 7

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v0

    .line 200
    const/4 v1, 0x1

    if-lt p0, v1, :cond_c

    const/16 v1, 0xa

    if-gt p0, v1, :cond_c

    monitor-exit v0

    return p0

    .line 201
    :cond_c
    const/16 v1, -0x3e9

    if-ne p0, v1, :cond_14

    monitor-exit v0

    const/16 p0, 0xb

    return p0

    .line 202
    :cond_14
    const/16 v1, -0x3ea

    if-ne p0, v1, :cond_1c

    monitor-exit v0

    const/16 p0, 0xc

    return p0

    .line 203
    :cond_1c
    :try_start_1c
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 204
    const/4 v1, 0x0

    if-eqz p0, :cond_95

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-nez v2, :cond_2a

    goto :goto_95

    .line 205
    :cond_2a
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    .line 208
    if-eqz p0, :cond_93

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xff

    if-gt v2, v3, :cond_93

    const-string v2, "[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z][A-Za-z0-9_]*)+"

    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3f

    goto :goto_93

    .line 209
    :cond_3f
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->FIXED_KEYS:[Ljava/lang/String;

    array-length v2, v2

    :goto_42
    sget v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    if-ge v2, v3, :cond_55

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_4e
    .catchall {:try_start_1c .. :try_end_4e} :catchall_97

    if-eqz v3, :cond_52

    monitor-exit v0

    return v2

    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 210
    :cond_55
    :try_start_55
    sget v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    array-length v3, v3

    if-ne v2, v3, :cond_70

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long p0, v2, v4

    if-gez p0, :cond_6e

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->sourceOverflow:J
    :try_end_6e
    .catchall {:try_start_55 .. :try_end_6e} :catchall_97

    :cond_6e
    monitor-exit v0

    return v1

    .line 211
    :cond_70
    :try_start_70
    sget v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->registered:I

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->PACKAGES:[Ljava/lang/String;

    aput-object p0, v2, v1

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->KEYS:[Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "app:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v1
    :try_end_91
    .catchall {:try_start_70 .. :try_end_91} :catchall_97

    monitor-exit v0

    return v1

    .line 208
    :cond_93
    :goto_93
    monitor-exit v0

    return v1

    .line 204
    :cond_95
    :goto_95
    monitor-exit v0

    return v1

    .line 199
    :catchall_97
    move-exception p0

    :try_start_98
    monitor-exit v0
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_97

    throw p0
.end method

.method public static source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 13

    .line 218
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v2

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const-wide/16 v7, 0x0

    invoke-direct/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-object v1

    .line 219
    :catchall_17
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static strictOwner(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJJIZZ)V
    .registers 45

    .line 401
    move/from16 v0, p0

    move/from16 v6, p1

    move-object/from16 v1, p2

    move/from16 v7, p11

    const/16 v2, 0x2f

    if-lt v0, v2, :cond_af

    const/16 v3, 0x33

    if-gt v0, v3, :cond_af

    if-ltz v6, :cond_af

    const/16 v3, 0x37

    if-gt v6, v3, :cond_af

    const-wide/16 v3, 0x0

    cmp-long v5, p3, v3

    if-ltz v5, :cond_af

    cmp-long v5, p5, v3

    if-ltz v5, :cond_af

    cmp-long v5, p7, v3

    if-ltz v5, :cond_af

    cmp-long v5, p9, v3

    if-ltz v5, :cond_af

    if-ltz v7, :cond_af

    const/4 v5, 0x3

    if-le v7, v5, :cond_2f

    goto/16 :goto_af

    .line 403
    :cond_2f
    const/4 v5, 0x1

    const/4 v8, 0x0

    if-ne v0, v2, :cond_35

    move v10, v8

    goto :goto_51

    :cond_35
    const/16 v2, 0x30

    if-ne v0, v2, :cond_3c

    const/4 v2, 0x7

    move v10, v2

    goto :goto_51

    .line 404
    :cond_3c
    const/16 v2, 0x31

    if-ne v0, v2, :cond_42

    move v10, v5

    goto :goto_51

    :cond_42
    const/16 v9, 0x32

    if-ne v0, v9, :cond_4a

    const/16 v2, 0xa

    move v10, v2

    goto :goto_51

    .line 405
    :cond_4a
    if-ne v6, v2, :cond_50

    const/16 v2, 0xf

    move v10, v2

    goto :goto_51

    :cond_50
    move v10, v8

    .line 407
    :goto_51
    if-eqz p13, :cond_55

    move v2, v5

    goto :goto_56

    :cond_55
    move v2, v8

    :goto_56
    const/4 v9, 0x2

    mul-int/2addr v9, v2

    add-int v9, p12, v9

    const/4 v2, 0x4

    mul-int/2addr v2, v9

    add-int/2addr v2, v7

    const/16 v9, 0x40

    mul-int/2addr v9, v2

    add-int v29, v6, v9

    .line 408
    :try_start_62
    new-instance v11, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v1, :cond_68

    move-wide v13, v3

    goto :goto_6b

    :cond_68
    iget-wide v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    move-wide v13, v12

    :goto_6b
    if-nez v1, :cond_6e

    goto :goto_70

    :cond_6e
    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    :goto_70
    move-wide v15, v3

    const-wide/16 v19, 0x0

    const/16 v30, 0x0

    const/4 v12, 0x0

    const-wide/16 v17, 0x0

    move-wide/from16 v21, p3

    move-wide/from16 v23, p5

    move-wide/from16 v25, p7

    move-wide/from16 v27, p9

    invoke-direct/range {v11 .. v30}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    .line 410
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;

    if-eqz p13, :cond_89

    move v9, v5

    goto :goto_8a

    :cond_89
    move v9, v8

    :goto_8a
    move-wide/from16 v2, p7

    move-wide/from16 v4, p9

    move/from16 v8, p12

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;-><init>(JJIIII)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move/from16 p1, v0

    move-object/from16 p7, v1

    move-object/from16 p4, v2

    move-object/from16 p5, v3

    move-object/from16 p6, v4

    move/from16 p2, v10

    move-object/from16 p3, v11

    invoke-static/range {p1 .. p7}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->enqueue(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$SearchState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$CandidateState;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$OwnerState;)V
    :try_end_a7
    .catchall {:try_start_62 .. :try_end_a7} :catchall_a8

    .line 411
    goto :goto_ae

    :catchall_a8
    move-exception v0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->DROPPED:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->increment(Ljava/util/concurrent/atomic/AtomicLong;)J

    .line 412
    :goto_ae
    return-void

    .line 402
    :cond_af
    :goto_af
    return-void
.end method

.method public static declared-synchronized track(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 14

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;

    monitor-enter v1

    .line 224
    if-nez p0, :cond_d

    :try_start_5
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_b

    monitor-exit v1

    return-object p0

    .line 230
    :catchall_b
    move-exception v0

    goto :goto_5e

    .line 225
    :cond_d
    const/4 v0, 0x0

    :goto_e
    const/16 v2, 0x10

    if-ge v0, v2, :cond_2b

    :try_start_12
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v2, v2, v0

    if-eqz v2, :cond_28

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aget-object p0, p0, v0
    :try_end_26
    .catchall {:try_start_12 .. :try_end_26} :catchall_b

    monitor-exit v1

    return-object p0

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 226
    :cond_2b
    :try_start_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 227
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->source:I

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->slot(I)I

    move-result v3

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->IDS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V

    .line 228
    sget v0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->nextOwner:I

    add-int/lit8 v3, v0, 0x1

    sput v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->nextOwner:I

    and-int/lit8 v0, v0, 0xf

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->OWNERS:[Ljava/lang/ref/WeakReference;

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    aput-object v4, v3, v0

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->TRACKS:[Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    aput-object v2, p0, v0
    :try_end_5c
    .catchall {:try_start_2b .. :try_end_5c} :catchall_b

    .line 229
    monitor-exit v1

    return-object v2

    .line 230
    :goto_5e
    monitor-exit v1

    const/4 p0, 0x0

    return-object p0
.end method
