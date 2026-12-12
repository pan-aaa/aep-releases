.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;
    }
.end annotation


# static fields
.field private static final DIAGNOSTIC_LANE:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

.field private static final MAIN:Landroid/os/Handler;

.field public static final NEXT:I = 0x3

.field private static final OEM_DELIVERY:Ljava/lang/Runnable;

.field private static final OEM_INGRESS:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;",
            ">;"
        }
    .end annotation
.end field

.field private static final OEM_INGRESS_ORDER:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final OEM_PENDING_MS:J = 0x2710L

.field private static final OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

.field private static final OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

.field private static final OEM_QUEUE_LOCK:Ljava/lang/Object;

.field public static final PAUSE:I = 0x2

.field public static final PLAY:I = 0x1

.field public static final PREVIOUS:I = 0x4

.field private static final RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

.field public static final SEEK:I = 0x5

.field private static final SOURCE_SELECTION_PAUSE:I = 0x8

.field private static final SOURCE_VIEWS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;",
            ">;"
        }
    .end annotation
.end field

.field static final UI_FAVORITE:I = 0x7

.field static final UI_MODE:I = 0x6

.field private static attachListener:Landroid/view/View$OnAttachStateChangeListener;

.field private static boundRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

.field private static card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

.field private static volatile cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private static context:Landroid/content/Context;

.field private static diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

.field private static diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private static directoryRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static explicitRecoverySelection:J

.field private static explicitRecoveryUid:I

.field private static explicitRecoveryUpdated:J

.field private static volatile explicitSelectionEpoch:J

.field private static followedBinding:Z

.field private static followedToken:Landroid/media/session/MediaSession$Token;

.field private static volatile follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

.field private static helper:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field private static volatile latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

.field private static metadata:Landroid/media/MediaMetadata;

.field private static nextCardEpoch:J

.field private static nextDesktopEpoch:J

.field private static observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field private static volatile oemAudioEpoch:Ljava/lang/Object;

.field private static volatile oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static volatile oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

.field private static oemQueuePosted:Z

.field private static oemWaitAt:J

.field private static packages:Landroid/content/BroadcastReceiver;

.field private static pendingInitialization:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

.field private static receiverRegistered:Z

.field private static restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

.field private static restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

.field private static routeAuthorityEpoch:J

.field private static seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private static seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static seekView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static state:Landroid/media/session/PlaybackState;

.field private static status:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 132
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

    .line 143
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    .line 144
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    .line 434
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    .line 435
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 436
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 443
    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 444
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    .line 445
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 452
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    .line 456
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    .line 457
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    .line 458
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS_ORDER:Ljava/util/concurrent/atomic/AtomicLong;

    .line 462
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    .line 463
    const/16 v0, 0x1e

    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    .line 469
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    .line 744
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->DIAGNOSTIC_LANE:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 747
    const-string v0, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 750
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 752
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 774
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 20

    .line 1310
    move-object/from16 v1, p0

    const-string v2, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1311
    const/4 v3, 0x0

    if-eqz v1, :cond_38e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v4, :cond_38e

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_38e

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1312
    const/4 v4, 0x1

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_38c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez v0, :cond_28

    move v7, v3

    goto/16 :goto_38f

    .line 1313
    :cond_28
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 1314
    nop

    .line 1316
    const/4 v6, 0x0

    :try_start_2c
    iget v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->scope:I

    const/4 v7, 0x2

    if-ne v0, v7, :cond_33

    move v0, v4

    goto :goto_34

    :cond_33
    move v0, v3

    .line 1317
    :goto_34
    if-nez v0, :cond_6f

    iget-boolean v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v7, :cond_6f

    if-eqz v5, :cond_42

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->seedContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v7
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_40} :catch_2a9
    .catchall {:try_start_2c .. :try_end_40} :catchall_2a4

    if-nez v7, :cond_6f

    .line 1346
    :cond_42
    nop

    .line 1347
    nop

    .line 1349
    nop

    .line 1350
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_51

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_51

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_51
    if-eqz v5, :cond_56

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_56
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_6e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_6e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_6e

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1317
    :cond_6e
    return v3

    .line 1318
    :cond_6f
    :try_start_6f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 1319
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    .line 1320
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v11
    :try_end_7d
    .catch Ljava/lang/RuntimeException; {:try_start_6f .. :try_end_7d} :catch_2a9
    .catchall {:try_start_6f .. :try_end_7d} :catchall_2a4

    .line 1321
    :try_start_7d
    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v8, v1, v7, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->reconnectProof(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v7
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_83} :catch_2a0
    .catchall {:try_start_7d .. :try_end_83} :catchall_29c

    if-nez v7, :cond_b2

    .line 1346
    nop

    .line 1347
    nop

    .line 1349
    nop

    .line 1350
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_94

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_94

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_94
    if-eqz v5, :cond_99

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_99
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_b1

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_b1

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_b1

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1321
    :cond_b1
    return v3

    .line 1322
    :cond_b2
    :try_start_b2
    const-string v7, "\u6b63\u5728\u4ea4\u8fd8\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1323
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    iget-object v10, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    invoke-direct {v12, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    iget v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    iget-wide v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J
    :try_end_c6
    .catch Ljava/lang/RuntimeException; {:try_start_b2 .. :try_end_c6} :catch_2a0
    .catchall {:try_start_b2 .. :try_end_c6} :catchall_29c

    move v7, v3

    move/from16 v18, v4

    :try_start_c9
    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    move-wide/from16 v16, v3

    invoke-direct/range {v8 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V
    :try_end_d0
    .catch Ljava/lang/RuntimeException; {:try_start_c9 .. :try_end_d0} :catch_29a
    .catchall {:try_start_c9 .. :try_end_d0} :catchall_29c

    .line 1324
    :try_start_d0
    sput-object v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1325
    invoke-virtual {v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectContinuedObserved(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1326
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v3

    if-nez v3, :cond_100

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_100

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v3

    if-eqz v3, :cond_100

    if-nez v0, :cond_fd

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v3, :cond_fd

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-ne v5, v3, :cond_100

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    .line 1327
    invoke-virtual {v5, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v3
    :try_end_fb
    .catch Ljava/lang/RuntimeException; {:try_start_d0 .. :try_end_fb} :catch_298
    .catchall {:try_start_d0 .. :try_end_fb} :catchall_320

    if-eqz v3, :cond_100

    :cond_fd
    move/from16 v3, v18

    goto :goto_101

    :cond_100
    move v3, v7

    .line 1328
    :goto_101
    if-nez v3, :cond_168

    .line 1346
    nop

    .line 1347
    :try_start_104
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_137

    .line 1349
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_10d

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_10d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_119

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_119

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_119
    if-eqz v5, :cond_11e

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_11e
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_136

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_136

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_136

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1328
    :cond_136
    return v7

    .line 1349
    :catchall_137
    move-exception v0

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_13e

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_13e
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_14a

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_14a

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_14a
    if-eqz v5, :cond_14f

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_14f
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_167

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_167

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_167

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1355
    :cond_167
    throw v0

    .line 1329
    :cond_168
    if-eqz v0, :cond_27d

    .line 1331
    :try_start_16a
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-eqz v0, :cond_218

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_218

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_180

    goto/16 :goto_218

    .line 1332
    :cond_180
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    invoke-direct {v0, v8, v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    const-wide/16 v9, 0x1

    add-long/2addr v3, v9

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    .line 1333
    if-eqz v5, :cond_193

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->restoredDisplayCommitted()V

    .line 1334
    :cond_193
    sput-boolean v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1335
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 1336
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->activateRestoredDisplay()V

    .line 1337
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_1b3

    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_1b3

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0
    :try_end_1b1
    .catch Ljava/lang/RuntimeException; {:try_start_16a .. :try_end_1b1} :catch_298
    .catchall {:try_start_16a .. :try_end_1b1} :catchall_320

    if-nez v0, :cond_293

    .line 1346
    :cond_1b3
    nop

    .line 1347
    :try_start_1b4
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_1b7
    .catchall {:try_start_1b4 .. :try_end_1b7} :catchall_1e7

    .line 1349
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_1bd

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_1bd
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_1c9

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_1c9

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_1c9
    if-eqz v5, :cond_1ce

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_1ce
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_1e6

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_1e6

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_1e6

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1337
    :cond_1e6
    return v7

    .line 1349
    :catchall_1e7
    move-exception v0

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_1ee

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_1ee
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_1fa

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_1fa

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_1fa
    if-eqz v5, :cond_1ff

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_1ff
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_217

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_217

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_217

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1355
    :cond_217
    throw v0

    .line 1346
    :cond_218
    :goto_218
    nop

    .line 1347
    :try_start_219
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_21c
    .catchall {:try_start_219 .. :try_end_21c} :catchall_24c

    .line 1349
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_222

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_222
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_22e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_22e

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_22e
    if-eqz v5, :cond_233

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_233
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_24b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_24b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_24b

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1331
    :cond_24b
    return v7

    .line 1349
    :catchall_24c
    move-exception v0

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_253

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_253
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_25f

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_25f

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_25f
    if-eqz v5, :cond_264

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_264
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_27c

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_27c

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_27c

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1355
    :cond_27c
    throw v0

    .line 1339
    :cond_27d
    if-eqz v5, :cond_282

    :try_start_27f
    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->commitContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1340
    :cond_282
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_289

    move/from16 v0, v18

    goto :goto_28a

    :cond_289
    move v0, v7

    :goto_28a
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1341
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V

    .line 1343
    :cond_293
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V
    :try_end_296
    .catch Ljava/lang/RuntimeException; {:try_start_27f .. :try_end_296} :catch_298
    .catchall {:try_start_27f .. :try_end_296} :catchall_320

    .line 1346
    nop

    .line 1343
    return v18

    .line 1344
    :catch_298
    move-exception v0

    goto :goto_2ad

    :catch_29a
    move-exception v0

    goto :goto_2a2

    .line 1346
    :catchall_29c
    move-exception v0

    move-object v8, v6

    goto/16 :goto_321

    .line 1344
    :catch_2a0
    move-exception v0

    move v7, v3

    :goto_2a2
    move-object v8, v6

    goto :goto_2ad

    .line 1346
    :catchall_2a4
    move-exception v0

    move-object v8, v6

    move-object v11, v8

    goto/16 :goto_321

    .line 1344
    :catch_2a9
    move-exception v0

    move v7, v3

    move-object v8, v6

    move-object v11, v8

    :goto_2ad
    const/16 v0, 0x2d

    const/16 v3, 0xf

    :try_start_2b1
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V
    :try_end_2b4
    .catchall {:try_start_2b1 .. :try_end_2b4} :catchall_320

    .line 1346
    nop

    .line 1347
    if-eqz v8, :cond_2ee

    :try_start_2b7
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_2ba
    .catchall {:try_start_2b7 .. :try_end_2ba} :catchall_2bb

    goto :goto_2ee

    .line 1349
    :catchall_2bb
    move-exception v0

    if-eqz v8, :cond_2c4

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_2c4

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_2c4
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_2d0

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_2d0

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_2d0
    if-eqz v5, :cond_2d5

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_2d5
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_2ed

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_2ed

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_2ed

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1355
    :cond_2ed
    throw v0

    .line 1349
    :cond_2ee
    :goto_2ee
    if-eqz v8, :cond_2f6

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_2f6

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_2f6
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v0, :cond_302

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v8, :cond_302

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_302
    if-eqz v5, :cond_307

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_307
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_31f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v0, :cond_31f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_31f

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1344
    :cond_31f
    return v7

    .line 1346
    :catchall_320
    move-exception v0

    .line 1347
    :goto_321
    if-eqz v8, :cond_35a

    :try_start_323
    invoke-virtual {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_326
    .catchall {:try_start_323 .. :try_end_326} :catchall_327

    goto :goto_35a

    .line 1349
    :catchall_327
    move-exception v0

    if-eqz v8, :cond_330

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_330

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_330
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_33c

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_33c

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_33c
    if-eqz v5, :cond_341

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_341
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_359

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_359

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_359

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1355
    :cond_359
    throw v0

    .line 1349
    :cond_35a
    :goto_35a
    if-eqz v8, :cond_362

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_362

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1350
    :cond_362
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    if-eqz v3, :cond_36e

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v3, v8, :cond_36e

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 1351
    :cond_36e
    if-eqz v5, :cond_373

    invoke-virtual {v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1352
    :cond_373
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1353
    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-eqz v3, :cond_38b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v3, :cond_38b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v3, v1, :cond_38b

    .line 1354
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1357
    :cond_38b
    throw v0

    .line 1312
    :cond_38c
    move v7, v3

    goto :goto_38f

    .line 1311
    :cond_38e
    move v7, v3

    .line 1312
    :goto_38f
    return v7
.end method

.method static synthetic access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1000()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return-void
.end method

.method static synthetic access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static synthetic access$1204()J
    .registers 4

    .line 29
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    return-wide v0
.end method

.method static synthetic access$1400()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    return-void
.end method

.method static synthetic access$1500()Ljava/lang/Object;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1600()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    return-object v0
.end method

.method static synthetic access$1700()Ljava/lang/Runnable;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1802(Z)Z
    .registers 1

    .line 29
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    return p0
.end method

.method static synthetic access$1900()J
    .registers 2

    .line 29
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    return-wide v0
.end method

.method static synthetic access$200()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS_ORDER:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$2000()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    return-void
.end method

.method static synthetic access$2100(Ljava/lang/String;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2202(J)J
    .registers 2

    .line 29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    return-wide p0
.end method

.method static synthetic access$2302(I)I
    .registers 1

    .line 29
    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    return p0
.end method

.method static synthetic access$2402(J)J
    .registers 2

    .line 29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    return-wide p0
.end method

.method static synthetic access$2500()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    return-void
.end method

.method static synthetic access$2600()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    return-object v0
.end method

.method static synthetic access$2700(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$2800()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    return-void
.end method

.method static synthetic access$2900(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$3000()Landroid/media/MediaMetadata;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object v0
.end method

.method static synthetic access$3002(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object p0
.end method

.method static synthetic access$3102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    return-object p0
.end method

.method static synthetic access$3200(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 4

    .line 29
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->onRealOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    return-void
.end method

.method static synthetic access$3300(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V
    .registers 5

    .line 29
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticSink(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    return-void
.end method

.method static synthetic access$3402(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    return-object p0
.end method

.method static synthetic access$3502(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-object p0
.end method

.method static synthetic access$3602(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3700()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return-void
.end method

.method static synthetic access$500()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    return-object v0
.end method

.method static synthetic access$600()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$700()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object v0
.end method

.method static synthetic access$702(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object p0
.end method

.method static synthetic access$800()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    return-object v0
.end method

.method static synthetic access$900()Landroid/os/Handler;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static activityOf(Landroid/view/View;)Landroid/app/Activity;
    .registers 5

    .line 203
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 204
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 205
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 206
    const/4 v2, 0x0

    :goto_e
    const/16 v3, 0x8

    if-ge v2, v3, :cond_32

    if-eqz p0, :cond_32

    .line 207
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1d

    return-object v0

    .line 208
    :cond_1d
    instance-of v3, p0, Landroid/app/Activity;

    if-eqz v3, :cond_24

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 209
    :cond_24
    instance-of v3, p0, Landroid/content/ContextWrapper;

    if-nez v3, :cond_29

    return-object v0

    .line 210
    :cond_29
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 206
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 212
    :cond_32
    return-object v0
.end method

.method static admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 5

    .line 667
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 668
    if-eqz p0, :cond_19

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_19

    :cond_15
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 669
    :cond_19
    return-void
.end method

.method public static allowOemInfo(Ljava/lang/Object;)Z
    .registers 9

    .line 1608
    const/16 v0, 0x19

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/16 v3, 0xb

    const/4 v4, 0x0

    if-nez p0, :cond_14

    invoke-static {v3, v1, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v0, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return v4

    .line 1609
    :cond_14
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 p0, 0x2

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4

    .line 1611
    :cond_1f
    :try_start_1f
    const-string v5, "getSourceType"

    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {p0, v5, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 1612
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v5

    .line 1613
    if-eqz v5, :cond_37

    move v6, v4

    goto :goto_38

    :cond_37
    const/4 v6, 0x3

    :goto_38
    invoke-static {v3, v6, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    .line 1614
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1615
    if-eqz v5, :cond_53

    if-eqz v6, :cond_53

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v7, p0, :cond_53

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v6

    if-eqz v6, :cond_53

    .line 1617
    const/4 v6, 0x0

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1618
    const/16 v6, 0x17

    invoke-static {v6, p0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1620
    :cond_53
    if-eqz v5, :cond_56

    goto :goto_58

    :cond_56
    const/16 v1, 0xa

    :goto_58
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V
    :try_end_5f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1f .. :try_end_5f} :catch_60

    .line 1621
    return v5

    .line 1623
    :catch_60
    move-exception p0

    const/4 p0, 0x4

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4
.end method

.method public static allowOemMetadata(I)Z
    .registers 2

    .line 1599
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1600
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eqz v0, :cond_1c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v0, p0, :cond_1e

    :cond_1c
    const/4 p0, 0x1

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    .line 1599
    :goto_1f
    return p0
.end method

.method public static allowOemSource(I)Z
    .registers 3

    .line 1603
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 1604
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v1, :cond_1e

    .line 1605
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 1604
    :goto_21
    return p0
.end method

.method private static attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 3

    .line 808
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 810
    :cond_8
    const/16 v0, 0x33

    :try_start_a
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 811
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    .line 812
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 813
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_40

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 814
    :cond_40
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_49

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_49
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 815
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V
    :try_end_4f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a .. :try_end_4f} :catch_51

    .line 816
    nop

    .line 817
    return-void

    .line 816
    :catch_51
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static beforeSelect(I)V
    .registers 10

    .line 844
    const-string v0, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    const-string v1, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    return-void

    :cond_10
    const/16 v2, 0x33

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-eqz v3, :cond_29

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->manualSelection()V

    .line 845
    :cond_29
    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 846
    if-nez v2, :cond_3f

    if-nez p0, :cond_37

    goto :goto_3f

    :cond_37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown source handle"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 847
    :cond_3f
    :goto_3f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 848
    if-eqz p0, :cond_5f

    if-eqz v4, :cond_5f

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v5

    if-eqz v5, :cond_5f

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v5, :cond_5f

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v6, 0x2

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJ)Z

    .line 849
    :cond_5f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 850
    :try_start_65
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v6, 0x1

    iput-boolean v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->selected(I)V

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v5, :cond_7c

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v5, v2, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V
    :try_end_7c
    .catchall {:try_start_65 .. :try_end_7c} :catchall_df

    .line 851
    :cond_7c
    if-nez v2, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v0, v1

    :goto_80
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 852
    const/16 v0, 0x12

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v6, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 853
    if-eqz v2, :cond_9d

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_9d

    const/16 v0, 0x18

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 854
    :cond_9d
    if-eqz v2, :cond_ae

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_ae

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_ae

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 855
    :cond_ae
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 856
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_bc

    invoke-static {v0, p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;II)V

    .line 857
    :cond_bc
    if-nez v2, :cond_bf

    return-void

    .line 860
    :cond_bf
    :try_start_bf
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 861
    const-string v1, "removeMediaInfo"

    new-array v2, v6, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_bf .. :try_end_d6} :catch_d8

    .line 862
    nop

    .line 863
    return-void

    .line 862
    :catch_d8
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 851
    :catchall_df
    move-exception p0

    if-nez v2, :cond_e3

    goto :goto_e4

    :cond_e3
    move-object v0, v1

    :goto_e4
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0
.end method

.method private static beginSeek()V
    .registers 1

    .line 1559
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method

.method public static beginSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 5

    .line 1523
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1524
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_6a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez v0, :cond_15

    goto :goto_6a

    .line 1525
    :cond_15
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1526
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_5a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 1527
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_59

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "seek_bar"

    invoke-virtual {v0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v0

    if-nez v0, :cond_46

    goto :goto_59

    .line 1528
    :cond_46
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-direct {v0, v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/widget/SeekBar;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

    const-wide/16 v1, 0x7530

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_5a

    .line 1527
    :cond_59
    :goto_59
    return v1

    .line 1530
    :cond_5a
    :goto_5a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginSeek()V

    const/4 p0, 0x1

    return p0

    .line 1524
    :cond_6a
    :goto_6a
    return v1
.end method

.method static beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J
    .registers 3

    .line 1415
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1416
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_23

    if-eqz p0, :cond_23

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v0

    if-nez v0, :cond_23

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    goto :goto_2d

    .line 1417
    :cond_23
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->beginRejected(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    .line 1416
    :goto_2d
    return-wide v0
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 4

    .line 781
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 782
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const/16 p0, 0x2d

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void

    .line 783
    :cond_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 784
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_2d

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_2d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    return-void

    .line 785
    :cond_2d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 786
    const/16 v2, 0x33

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 787
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 788
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 804
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    .line 805
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_60

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 806
    :cond_60
    return-void
.end method

.method static browserRouteAttached(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 4

    .line 1383
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1384
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1385
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0, p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result p1

    if-nez p1, :cond_e

    return-void

    .line 1386
    :cond_e
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p0

    .line 1387
    if-eqz p0, :cond_17

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 1388
    :cond_17
    return-void
.end method

.method static browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V
    .registers 5

    .line 1391
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_24

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_24

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_24

    .line 1392
    :cond_f
    if-eqz p1, :cond_1e

    .line 1393
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1394
    if-eqz p3, :cond_23

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    goto :goto_23

    .line 1395
    :cond_1e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->uiFailed(Z)V

    .line 1396
    :cond_23
    :goto_23
    return-void

    .line 1391
    :cond_24
    :goto_24
    return-void
.end method

.method private static cancelSeek()V
    .registers 3

    .line 1562
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->clear()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1563
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 1564
    if-eqz v0, :cond_2d

    :try_start_1b
    const-string v1, "isDragSeekBar"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_25
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1b .. :try_end_25} :catch_26

    goto :goto_2d

    .line 1565
    :catch_26
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_2d
    :goto_2d
    nop

    .line 1566
    return-void
.end method

.method static capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 2

    .line 1472
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-nez v0, :cond_7

    const-string p0, "\u542f\u52a8\uff0f\u5a92\u4f53\uff0f\u63a7\u5236\uff0f\u6b4c\u8bcd\uff1a\u7b49\u5f85\u521d\u59cb\u5316"

    goto :goto_d

    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->describe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;

    move-result-object p0

    :goto_d
    return-object p0
.end method

.method public static captureCardLease()Ljava/lang/Object;
    .registers 2

    .line 283
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return-object v0
.end method

.method public static captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 280
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 281
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_17

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p0

    if-eqz p0, :cond_17

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    return-object p0
.end method

.method public static captureObserverLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 265
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return-object p0
.end method

.method private static captureOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;
    .registers 11

    .line 653
    const/4 v1, 0x0

    if-eqz p0, :cond_65

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->running:Z

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->callback:Ljava/lang/Object;

    if-ne v0, p1, :cond_65

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    if-eq v0, p2, :cond_10

    goto :goto_65

    .line 655
    :cond_10
    :try_start_10
    const-string p2, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-string v0, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 656
    invoke-virtual {p2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 657
    const-string p2, "mIAudioSourceCallback"

    invoke-static {v4, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p1, :cond_60

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "audioConnected"

    .line 658
    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3c

    goto :goto_60

    .line 659
    :cond_3c
    const-string p2, "mIAudioSourceInfoInterface"

    invoke-static {v4, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 660
    instance-of p2, v6, Landroid/os/IInterface;

    if-nez p2, :cond_47

    return-object v1

    .line 661
    :cond_47
    move-object p2, v6

    check-cast p2, Landroid/os/IInterface;

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v7

    .line 662
    if-eqz v7, :cond_5f

    invoke-interface {v7}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p2

    if-nez p2, :cond_57

    goto :goto_5f

    .line 663
    :cond_57
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/os/IBinder;)V
    :try_end_5e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_5e} :catch_63
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_5e} :catch_61

    return-object v2

    .line 662
    :cond_5f
    :goto_5f
    return-object v1

    .line 658
    :cond_60
    :goto_60
    return-object v1

    .line 664
    :catch_61
    move-exception v0

    goto :goto_64

    :catch_63
    move-exception v0

    :goto_64
    return-object v1

    .line 653
    :cond_65
    :goto_65
    return-object v1
.end method

.method static captureOemDisplay(Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;
    .registers 3

    .line 650
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    invoke-static {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-result-object p0

    return-object p0
.end method

.method public static capturePendingLease(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 268
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_18

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return-object p0
.end method

.method static cardEpoch()J
    .registers 2

    .line 174
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    goto :goto_b

    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    :goto_b
    return-wide v0
.end method

.method static cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z
    .registers 7

    .line 215
    const/4 v0, 0x0

    if-eqz p0, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p0, v1, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v1, :cond_46

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v1

    if-eqz v1, :cond_46

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->desktopEpoch:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_46

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 216
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_26

    goto :goto_46

    .line 217
    :cond_26
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 218
    if-eqz p0, :cond_45

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->activityOf(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_45

    if-eqz p1, :cond_44

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_45

    :cond_44
    const/4 v0, 0x1

    :cond_45
    return v0

    .line 216
    :cond_46
    :goto_46
    return v0
.end method

.method private static clear(Ljava/lang/String;)V
    .registers 4

    .line 1443
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 1444
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1445
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {p0, v0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticSink(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 1446
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_23

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 1447
    :cond_23
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1448
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 1449
    return-void
.end method

.method private static closeBrowser()V
    .registers 3

    .line 1431
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->RESTORED_SEEK_TIMEOUT:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1432
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v1, :cond_17

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1433
    :cond_17
    return-void
.end method

.method static commitStrictAppRoute(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V
    .registers 22

    .line 1421
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1422
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p2, :cond_40

    if-eqz p2, :cond_40

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_40

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_40

    .line 1425
    :cond_16
    invoke-static/range {p4 .. p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 1426
    const/4 v0, 0x5

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 1428
    :cond_27
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v11

    move-wide v0, p0

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-wide/from16 v8, p8

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->commit(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Ljava/lang/Object;)V

    .line 1429
    return-void

    .line 1423
    :cond_40
    :goto_40
    const/4 v0, 0x4

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method public static constructionReady(Ljava/lang/Object;)Z
    .registers 1

    .line 254
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-eqz p0, :cond_14

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method static consumeUiControl(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z
    .registers 5

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 96
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->uiControlCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result p1

    if-nez p1, :cond_b

    const/4 p0, 0x0

    return p0

    .line 97
    :cond_b
    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->access$402(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Z)Z

    return p1
.end method

.method private static continuity(II)V
    .registers 14

    .line 430
    nop

    .line 431
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    .line 432
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_c

    const-wide/16 v0, 0x0

    goto :goto_10

    :cond_c
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    :goto_10
    move-wide v3, v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v5

    .line 430
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move v0, p0

    move v1, p1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 433
    return-void
.end method

.method public static control(III)V
    .registers 5

    .line 1589
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1590
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$8;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$8;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;III)V

    .line 1594
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_17

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_1c

    :cond_17
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1595
    :goto_1c
    return-void
.end method

.method static currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 173
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method static delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z
    .registers 6

    .line 1360
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, p0, :cond_44

    if-eqz p0, :cond_44

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_44

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p3, v0, :cond_44

    .line 1361
    const/4 v0, 0x1

    invoke-static {p3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_44

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object p3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p3

    if-ne v1, p3, :cond_44

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne p3, p1, :cond_44

    if-eqz p1, :cond_44

    .line 1362
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    if-nez p1, :cond_44

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_44

    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 1363
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_44

    goto :goto_45

    :cond_44
    const/4 v0, 0x0

    .line 1360
    :goto_45
    return v0
.end method

.method private static deliverPendingOem()V
    .registers 12

    .line 995
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 997
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_174

    .line 998
    if-nez v2, :cond_c

    return-void

    .line 999
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x2710

    sub-long/2addr v3, v0

    .line 1001
    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    sget-wide v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v0, v0, v5

    const/4 v1, 0x1

    const/4 v5, 0x0

    if-nez v0, :cond_22

    move v0, v1

    goto :goto_23

    :cond_22
    move v0, v5

    .line 1002
    :goto_23
    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    const/4 v7, 0x3

    if-gtz v6, :cond_2c

    move v8, v1

    goto :goto_45

    :cond_2c
    if-nez v0, :cond_30

    const/4 v8, 0x2

    goto :goto_45

    :cond_30
    iget-boolean v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    if-eqz v8, :cond_44

    iget-object v8, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v9}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v9

    if-eq v8, v9, :cond_44

    move v8, v7

    goto :goto_45

    :cond_44
    move v8, v5

    .line 1003
    :goto_45
    const/4 v9, -0x1

    :try_start_46
    iget-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    if-ne v8, v7, :cond_4c

    move v0, v5

    goto :goto_57

    :cond_4c
    if-lez v6, :cond_56

    if-eqz v0, :cond_56

    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->hadRoot:Z

    if-eqz v0, :cond_56

    move v0, v1

    goto :goto_57

    :cond_56
    move v0, v9

    :goto_57
    invoke-static {v10, v11, v0, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->delivery(JII)V
    :try_end_5a
    .catchall {:try_start_46 .. :try_end_5a} :catchall_5b

    goto :goto_5c

    :catchall_5b
    move-exception v0

    .line 1004
    :goto_5c
    invoke-static {v2, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 1005
    const/4 v6, 0x0

    if-eqz v8, :cond_7a

    .line 1006
    const-class v10, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v10

    :try_start_65
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_6b

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    :cond_6b
    monitor-exit v10
    :try_end_6c
    .catchall {:try_start_65 .. :try_end_6c} :catchall_77

    .line 1007
    invoke-static {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 1008
    const/16 v0, 0xf

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 1006
    :catchall_77
    move-exception v0

    :try_start_78
    monitor-exit v10
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    throw v0

    .line 1010
    :cond_7a
    move-wide v10, v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 1011
    if-eqz v4, :cond_148

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-nez v0, :cond_87

    goto/16 :goto_148

    .line 1020
    :cond_87
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 1021
    :try_start_8a
    iget-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v10, v11, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->delivery(JII)V
    :try_end_8f
    .catchall {:try_start_8a .. :try_end_8f} :catchall_90

    goto :goto_91

    :catchall_90
    move-exception v0

    .line 1022
    :goto_91
    :try_start_91
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v8, 0x5

    if-eq v0, v2, :cond_9b

    invoke-static {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    monitor-exit v3

    return-void

    .line 1023
    :cond_9b
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 1024
    monitor-exit v3
    :try_end_9e
    .catchall {:try_start_91 .. :try_end_9e} :catchall_145

    .line 1025
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1026
    const/4 v3, 0x7

    if-nez v0, :cond_b0

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 1027
    :cond_b0
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v6

    .line 1028
    :try_start_b4
    iget-wide v9, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    if-eqz v6, :cond_ba

    move v0, v1

    goto :goto_bb

    :cond_ba
    move v0, v5

    :goto_bb
    invoke-static {v9, v10, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->member(JII)V
    :try_end_be
    .catchall {:try_start_b4 .. :try_end_be} :catchall_bf

    goto :goto_c0

    :catchall_bf
    move-exception v0

    .line 1029
    :goto_c0
    if-nez v6, :cond_cd

    const/16 v0, 0x8

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 1030
    :cond_cd
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_d9

    const/16 v0, 0x9

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 1031
    :cond_d9
    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->displayRequired:Z

    const/16 v3, 0xa

    if-eqz v0, :cond_fd

    .line 1032
    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-eqz v0, :cond_f9

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->manager:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_f9

    iget-object v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v0

    if-nez v0, :cond_123

    .line 1033
    :cond_f9
    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 1037
    :cond_fd
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFenceCurrent()Z

    move-result v0

    if-eqz v0, :cond_107

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 1039
    :cond_107
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v6

    invoke-virtual {v4, v0, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_117

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 1040
    :cond_117
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z

    move-result v0

    if-nez v0, :cond_123

    invoke-static {v2, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 1042
    :cond_123
    invoke-static {v2, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 1043
    const/16 v0, 0xd

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1044
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v5

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v7

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->request(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)V

    .line 1045
    return-void

    .line 1024
    :catchall_145
    move-exception v0

    :try_start_146
    monitor-exit v3
    :try_end_147
    .catchall {:try_start_146 .. :try_end_147} :catchall_145

    throw v0

    .line 1012
    :cond_148
    :goto_148
    :try_start_148
    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v0, v1, v9, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->delivery(JII)V
    :try_end_14d
    .catchall {:try_start_148 .. :try_end_14d} :catchall_14e

    goto :goto_14f

    :catchall_14e
    move-exception v0

    .line 1013
    :goto_14f
    const/4 v0, 0x4

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 1014
    const/16 v0, 0x14

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1015
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 1016
    :try_start_15d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_16f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1017
    :cond_16f
    monitor-exit v3

    .line 1018
    return-void

    .line 1017
    :catchall_171
    move-exception v0

    monitor-exit v3
    :try_end_173
    .catchall {:try_start_15d .. :try_end_173} :catchall_171

    throw v0

    .line 997
    :catchall_174
    move-exception v0

    :try_start_175
    monitor-exit v1
    :try_end_176
    .catchall {:try_start_175 .. :try_end_176} :catchall_174

    throw v0
.end method

.method public static desktopCreated(Landroid/app/Activity;)V
    .registers 6

    .line 177
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 178
    if-eqz p0, :cond_7c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_7c

    .line 179
    :cond_12
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    :cond_1f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 180
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 181
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v3, -0x1

    sput v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 182
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v2, 0x3

    const/16 v3, 0xb

    invoke-static {v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_55} :catch_7d

    .line 183
    :try_start_55
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lifecycleGap()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5a

    :catchall_59
    move-exception v1

    .line 184
    :goto_5a
    :try_start_5a
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 185
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextDesktopEpoch:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextDesktopEpoch:J

    invoke-direct {v0, p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;-><init>(Landroid/app/Activity;J)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    :try_end_71
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_71} :catch_7d

    .line 186
    :try_start_71
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->warm(Landroid/content/Context;)V
    :try_end_76
    .catchall {:try_start_71 .. :try_end_76} :catchall_77

    goto :goto_78

    :catchall_77
    move-exception p0

    .line 187
    :goto_78
    :try_start_78
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerPackages()V
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7b} :catch_7d

    goto :goto_7e

    .line 178
    :cond_7c
    :goto_7c
    return-void

    .line 188
    :catch_7d
    move-exception p0

    :goto_7e
    nop

    .line 189
    return-void
.end method

.method public static desktopDestroyed(Landroid/app/Activity;)V
    .registers 4

    .line 192
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 193
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_8

    return-void

    .line 194
    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_16

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->rejectedDestroy()V

    return-void

    .line 195
    :cond_16
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 196
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 197
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v1, 0x3

    const/16 v2, 0xb

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4e} :catch_5d

    .line 198
    :try_start_4e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lifecycleGap()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_53

    :catchall_52
    move-exception p0

    .line 199
    :goto_53
    const-wide/16 v0, -0x1

    :try_start_55
    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 p0, -0x1

    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_5c} :catch_5d

    goto :goto_5e

    .line 200
    :catch_5d
    move-exception p0

    :goto_5e
    nop

    .line 201
    return-void
.end method

.method static desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 2

    .line 423
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_5

    return-void

    .line 424
    :cond_5
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 425
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 426
    return-void
.end method

.method static diagnosticHelper()Ljava/lang/Object;
    .registers 2

    .line 883
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return-object v0
.end method

.method private static diagnosticSink(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V
    .registers 29

    .line 1436
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1437
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1438
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->DIAGNOSTIC_LANE:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 1439
    const-wide/16 v3, 0x0

    if-nez v0, :cond_d

    move-wide/from16 v17, v3

    goto :goto_11

    :cond_d
    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    move-wide/from16 v17, v5

    :goto_11
    if-nez v1, :cond_16

    move-wide/from16 v19, v3

    goto :goto_1a

    :cond_16
    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    move-wide/from16 v19, v5

    .line 1440
    :goto_1a
    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticObservationEpoch()J

    move-result-wide v3

    :goto_21
    move-wide/from16 v21, v3

    if-nez v0, :cond_27

    const/4 v0, 0x0

    goto :goto_2b

    :cond_27
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticIntentOrigin()I

    move-result v0

    :goto_2b
    move/from16 v23, v0

    .line 1438
    const/4 v4, 0x5

    const-wide/16 v6, 0x0

    const-wide/16 v9, -0x1

    const-wide/16 v11, -0x1

    const-wide/16 v13, 0x0

    move-object/from16 v3, p0

    move-object/from16 v5, p1

    move-object/from16 v8, p2

    move/from16 v15, p3

    move/from16 v16, p4

    invoke-static/range {v2 .. v23}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V

    .line 1441
    return-void
.end method

.method static directoryChanged(Ljava/lang/Object;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 819
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 820
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    return-void

    .line 821
    :cond_a
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_13

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->membership(Ljava/util/Set;)V

    .line 822
    :cond_13
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 823
    if-eqz p1, :cond_2a

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-interface {p3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2a

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    goto :goto_30

    :cond_2a
    if-nez p2, :cond_2e

    const/4 p1, 0x0

    goto :goto_30

    :cond_2e
    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    .line 824
    :goto_30
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoredId(Ljava/lang/Object;I)I

    move-result p0

    .line 825
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V

    .line 826
    return-void
.end method

.method static directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 293
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_10

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static dispatchOemInfo(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 2

    .line 978
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static dragging()Z
    .registers 1

    .line 1560
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static enqueueOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZLjava/lang/Runnable;)V
    .registers 9

    .line 509
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 510
    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 511
    :try_start_a
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueueContextCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v1

    if-nez v1, :cond_12

    monitor-exit v0

    return-void

    .line 512
    :cond_12
    add-int/lit8 v1, p1, -0x1

    mul-int/lit8 v1, v1, 0x3

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/16 v3, 0x8

    const/4 v4, 0x1

    if-ne v2, v3, :cond_21

    const/4 p2, 0x0

    goto :goto_26

    :cond_21
    if-eqz p2, :cond_25

    move p2, v4

    goto :goto_26

    :cond_25
    const/4 p2, 0x2

    :goto_26
    add-int/2addr v1, p2

    .line 513
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    aget-object p2, p2, v1

    .line 514
    if-eqz p2, :cond_3f

    iget-object v2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueueContextCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result p1

    if-eqz p1, :cond_3f

    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuedNewer(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p1

    if-eqz p1, :cond_3f

    monitor-exit v0

    return-void

    .line 515
    :cond_3f
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Ljava/lang/Runnable;)V

    aput-object p2, p1, v1

    .line 516
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    if-nez p0, :cond_55

    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 517
    :cond_55
    monitor-exit v0

    .line 518
    return-void

    .line 517
    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_a .. :try_end_59} :catchall_57

    throw p0
.end method

.method public static enterOemCallback(Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 5

    .line 531
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 532
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    if-eq v1, v2, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 533
    :goto_15
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    if-nez v0, :cond_1c

    if-eqz v1, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    invoke-direct {v2, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;-><init>(Ljava/lang/Object;I)V

    .line 534
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 535
    return-object v0
.end method

.method public static exitOemCallback(Ljava/lang/Object;)V
    .registers 2

    .line 538
    if-nez p0, :cond_8

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_f

    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 539
    :goto_f
    return-void
.end method

.method static explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 3

    .line 1402
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1403
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_8

    return-void

    .line 1404
    :cond_8
    const/16 p0, 0x33

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 1405
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1406
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1407
    const-string v0, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    if-eqz p0, :cond_2a

    :try_start_1e
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_2a

    .line 1408
    :catchall_22
    move-exception p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0

    :cond_2a
    :goto_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1409
    return-void
.end method

.method private static finishSeek(Landroid/widget/SeekBar;)Z
    .registers 6

    .line 1568
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1569
    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_1a

    :cond_18
    move v2, v1

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v2, 0x1

    .line 1570
    :goto_1b
    if-eqz v2, :cond_4f

    .line 1571
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 1572
    if-eqz v3, :cond_36

    :try_start_25
    const-string v4, "isDragSeekBar"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v3, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_2e} :catch_2f

    goto :goto_36

    .line 1573
    :catch_2f
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_36
    :goto_36
    nop

    .line 1574
    if-eqz v0, :cond_4f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_4f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v1

    if-eqz v1, :cond_4f

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x5

    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    .line 1576
    :cond_4f
    return v2
.end method

.method public static finishSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 14

    .line 1541
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1542
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_a7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_a7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_a7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 1543
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_22

    goto/16 :goto_a7

    .line 1544
    :cond_22
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a3

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_a3

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_38

    goto/16 :goto_a3

    .line 1547
    :cond_38
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    .line 1548
    const/4 v1, 0x0

    if-nez v0, :cond_56

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v3, :cond_4a

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v3

    if-eqz v3, :cond_4a

    goto :goto_56

    .line 1557
    :cond_4a
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->finishSeek(Landroid/widget/SeekBar;)Z

    move-result p0

    return p0

    .line 1549
    :cond_56
    :goto_56
    if-eqz v0, :cond_78

    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->current(Ljava/lang/Object;Landroid/widget/SeekBar;)Z

    move-result v3

    if-eqz v3, :cond_78

    iget-boolean v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->fromUser:Z

    if-eqz v3, :cond_78

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    if-ltz v3, :cond_78

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    .line 1550
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result v4

    if-gt v3, v4, :cond_78

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result v4

    if-ne v3, v4, :cond_78

    move v3, v2

    goto :goto_79

    :cond_78
    const/4 v3, 0x0

    .line 1551
    :goto_79
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    .line 1552
    if-eqz v3, :cond_8c

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    int-to-long v9, v1

    const/4 v11, 0x0

    const/4 v8, 0x5

    move-object v6, p0

    move-object v7, p1

    invoke-direct/range {v4 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    move-object v1, v4

    .line 1553
    :cond_8c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 1554
    if-eqz v3, :cond_a2

    iget-wide p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->trackEpoch:J

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->trackEpoch:J

    cmp-long p0, p0, v3

    if-nez p0, :cond_a2

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    iget p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    int-to-long v3, p1

    const/4 p1, 0x5

    invoke-virtual {p0, p1, v3, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    .line 1555
    :cond_a2
    return v2

    .line 1545
    :cond_a3
    :goto_a3
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return v2

    .line 1543
    :cond_a7
    :goto_a7
    return v2
.end method

.method static followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 2

    .line 880
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz p0, :cond_12

    if-eqz v0, :cond_12

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z
    .registers 5

    .line 1253
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1254
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_34

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_34

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_34

    .line 1255
    :cond_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x1

    if-ne p0, p1, :cond_27

    return v2

    .line 1256
    :cond_27
    :try_start_27
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_2a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_27 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    return v2

    .line 1257
    :catch_2b
    move-exception p0

    goto :goto_2e

    :catch_2d
    move-exception p0

    .line 1258
    :goto_2e
    const/16 p0, 0x12

    invoke-static {p0, p1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v1

    .line 1254
    :cond_34
    :goto_34
    return v1
.end method

.method static followOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 7

    .line 705
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 706
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 707
    const/4 v1, 0x1

    invoke-static {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_49

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-nez v2, :cond_49

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_49

    .line 708
    :cond_1e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 709
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v2, p1, :cond_2a

    return v1

    .line 711
    :cond_2a
    :try_start_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 712
    invoke-static {v0, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 713
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 714
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    invoke-direct {v4, p0, p1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 716
    invoke-static {p0, p1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->restoreForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2a .. :try_end_3f} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_3f} :catch_40

    .line 717
    return v1

    .line 719
    :catch_40
    move-exception p0

    goto :goto_43

    :catch_42
    move-exception p0

    .line 720
    :goto_43
    const/16 p0, 0x12

    invoke-static {p0, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v3

    .line 707
    :cond_49
    :goto_49
    return v3
.end method

.method static followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 20

    .line 1121
    move-object/from16 v0, p2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1122
    sget-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    cmp-long v1, p3, v1

    const/4 v8, 0x0

    if-nez v1, :cond_12f

    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-nez v1, :cond_14

    goto/16 :goto_12f

    .line 1123
    :cond_14
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 1124
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    .line 1125
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v3

    if-nez v3, :cond_2c

    const/4 v7, 0x1

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 1126
    :cond_2c
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v3

    if-nez v3, :cond_38

    const/4 v7, 0x2

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 1127
    :cond_38
    invoke-virtual {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v3

    if-eqz v3, :cond_129

    sget-wide v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    cmp-long v3, p3, v9

    if-nez v3, :cond_129

    invoke-static/range {p5 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v3

    if-nez v3, :cond_4d

    move-object v3, p1

    goto/16 :goto_12a

    .line 1128
    :cond_4d
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v9, 0x1

    if-eqz v3, :cond_74

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_74

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v3, :cond_74

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {v3, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v3

    if-eqz v3, :cond_74

    const/4 v7, 0x4

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v9

    :cond_74
    move-object v3, p1

    .line 1130
    sget-boolean v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez v7, :cond_98

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    iget v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v10, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v7, v10, :cond_98

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v7, :cond_98

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v7

    if-eqz v7, :cond_98

    const/4 v7, 0x5

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v9

    .line 1133
    :cond_98
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v7, :cond_ae

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v7, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v7

    if-eqz v7, :cond_ae

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    const/4 v7, 0x6

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 1134
    :cond_ae
    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    move-wide v9, v1

    move-object v7, v4

    move-wide v11, v5

    .line 1136
    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v1, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    :try_start_bd
    invoke-static/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    move-object v3, v1

    .line 1137
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1138
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    .line 1139
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;

    invoke-direct {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;-><init>()V

    invoke-direct {v2, v4, p1, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1150
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1151
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_f8

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_f8

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 1152
    :cond_f8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0
    :try_end_fe
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_bd .. :try_end_fe} :catch_114
    .catch Ljava/lang/RuntimeException; {:try_start_bd .. :try_end_fe} :catch_112

    xor-int/lit8 v13, v0, 0x1

    if-nez v0, :cond_105

    const/16 v0, 0x8

    goto :goto_106

    :cond_105
    const/4 v0, 0x7

    :goto_106
    move-object v4, v7

    move-wide v1, v9

    move-wide v5, v11

    move v7, v0

    :try_start_10a
    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    :try_end_10d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10a .. :try_end_10d} :catch_110
    .catch Ljava/lang/RuntimeException; {:try_start_10a .. :try_end_10d} :catch_10e

    return v13

    .line 1153
    :catch_10e
    move-exception v0

    goto :goto_118

    :catch_110
    move-exception v0

    goto :goto_118

    :catch_112
    move-exception v0

    goto :goto_115

    :catch_114
    move-exception v0

    :goto_115
    move-object v4, v7

    move-wide v1, v9

    move-wide v5, v11

    .line 1154
    :goto_118
    const/16 v7, 0x9

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    .line 1155
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const/16 v0, 0x12

    iget v1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, v1, v8, v8, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v8

    .line 1127
    :cond_129
    move-object v3, p1

    :goto_12a
    const/4 v7, 0x3

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 1122
    :cond_12f
    :goto_12f
    return v8
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 1070
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 1071
    return-void
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 1074
    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 1075
    return-void
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 1079
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 1080
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 1081
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 1082
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_147

    .line 1083
    nop

    .line 1084
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_43

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_20

    new-array v6, v5, [Ljava/lang/Class;

    new-array v7, v5, [Ljava/lang/Object;

    const-string v8, "getMediaSource"

    invoke-static {v3, v8, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v6, v7, :cond_20

    goto :goto_44

    :cond_43
    move-object v3, v4

    .line 1085
    :goto_44
    if-eqz v3, :cond_13f

    .line 1086
    if-eqz p5, :cond_5d

    sget-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    cmp-long p3, p3, v6

    if-nez p3, :cond_55

    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p3

    if-eqz p3, :cond_55

    goto :goto_5d

    .line 1087
    :cond_55
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Global scan no longer current"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1088
    :cond_5d
    :goto_5d
    const/4 p3, 0x1

    if-eqz p2, :cond_71

    iget p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p2, p4, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result p4

    if-eqz p4, :cond_69

    goto :goto_71

    :cond_69
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "OEM authority no longer current"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1089
    :cond_71
    :goto_71
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p4

    iget p4, p4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p4

    .line 1090
    sget-object p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p5}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p5

    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1091
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1092
    if-nez p2, :cond_94

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    goto :goto_99

    :cond_94
    iget p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p2, p5}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancelForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)V

    .line 1093
    :goto_99
    const-wide/16 v6, -0x1

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    .line 1094
    const/4 p2, -0x1

    sput p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1095
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-boolean p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    .line 1096
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-boolean p3, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    const/4 p2, 0x2

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->selected(I)V

    .line 1097
    sget-object p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p5, :cond_b8

    sget-object p5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p5, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1098
    :cond_b8
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V

    .line 1099
    invoke-static {p4, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1100
    const-string p4, "\u7b49\u5f85\u65b0\u97f3\u6e90\u7684\u5b9e\u9645\u5a92\u4f53\u4fe1\u606f"

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1102
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v5, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1103
    if-eqz p1, :cond_d0

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;II)V

    .line 1104
    :cond_d0
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 1105
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p1

    if-nez p1, :cond_13b

    .line 1106
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object p1

    .line 1107
    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p4, "mCurrentMode"

    invoke-static {p1, p4, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1108
    new-array p2, p3, [Ljava/lang/Class;

    sget-object p4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p4, p2, v5

    iget p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    filled-new-array {p4}, [Ljava/lang/Object;

    move-result-object p4

    const-string p5, "removeMediaInfo"

    invoke-static {p1, p5, p2, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1109
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 1111
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 1112
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    new-array p4, p3, [Ljava/lang/Class;

    sget-object p5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object p5, p4, v5

    const-string p5, "updateEmptyView"

    invoke-virtual {p2, p5, p4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 1113
    invoke-virtual {p2, p3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1114
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    sput-wide p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1115
    const/16 p1, 0x15

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p1, p0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1117
    :cond_13b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 1118
    return-void

    .line 1085
    :cond_13f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Source no longer joined"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1082
    :cond_147
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Source list bound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static followTokenValid(Landroid/media/session/MediaController;)Z
    .registers 3

    .line 1047
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 1048
    if-eqz v0, :cond_12

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 2

    .line 1059
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_41

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-eqz p0, :cond_41

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    if-nez p0, :cond_f

    goto :goto_41

    .line 1060
    :cond_f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_18

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->returnObservationBeforeRetirement()V

    .line 1061
    :cond_18
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1062
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1063
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 1064
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u7b49\u5f85\u660e\u786e\u64ad\u653e\u4f1a\u8bdd"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 1065
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1066
    return-void

    .line 1059
    :cond_41
    :goto_41
    return-void
.end method

.method static followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 2

    .line 877
    if-eqz p0, :cond_2a

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-ne v0, p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne p0, v0, :cond_2a

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p0, 0x0

    :goto_2b
    return p0
.end method

.method static globalConnectionLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z
    .registers 4

    .line 304
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 305
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_33

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez v1, :cond_33

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz v1, :cond_33

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_33

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 306
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_33

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_33

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_34

    :cond_33
    const/4 v0, 0x0

    .line 305
    :goto_34
    return v0
.end method

.method private static grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 6

    .line 1159
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v2, -0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1160
    if-eqz p0, :cond_45

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_45

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-nez v0, :cond_16

    goto :goto_45

    .line 1162
    :cond_16
    :try_start_16
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    .line 1163
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-wide v1, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 1164
    if-ltz v0, :cond_43

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_43

    .line 1165
    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1166
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J
    :try_end_41
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_41} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_41} :catch_42

    goto :goto_43

    .line 1168
    :catch_42
    move-exception p0

    :cond_43
    :goto_43
    nop

    .line 1169
    return-void

    .line 1160
    :cond_45
    :goto_45
    return-void
.end method

.method public static handleClick(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 16

    .line 1493
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1494
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_13e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_13e

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_13e

    .line 1495
    :cond_1a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_28

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_28

    return v9

    .line 1496
    :cond_28
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_13d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-eqz v0, :cond_34

    goto/16 :goto_13d

    .line 1497
    :cond_34
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->isRootOrCover(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 1498
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1499
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v1, :cond_52

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, v0, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1500
    :cond_52
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    .line 1501
    goto/16 :goto_13c

    .line 1502
    :cond_5d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v1, 0x4

    const-string v4, "dock_card_btn_loop"

    const-string v5, "dock_card_btn_previous"

    const-string v6, "dock_card_btn_next"

    const-string v7, "dock_card_btn_play_pause"

    const-string v10, "dock_card_btn_list"

    const/4 v11, 0x3

    if-eqz v0, :cond_d7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 1503
    move v0, v1

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1504
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v12

    if-nez v12, :cond_7f

    return v8

    .line 1505
    :cond_7f
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v12, p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v7

    const/4 v12, 0x6

    const/4 v13, 0x7

    if-eqz v7, :cond_8f

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->liveToggleCommand()I

    move-result v0

    move v4, v0

    goto :goto_b8

    .line 1506
    :cond_8f
    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v7, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_99

    move v4, v11

    goto :goto_b8

    :cond_99
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v6, p1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a3

    move v4, v0

    goto :goto_b8

    .line 1507
    :cond_a3
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0, p1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_ad

    move v4, v12

    goto :goto_b8

    :cond_ad
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0, p1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b7

    move v4, v13

    goto :goto_b8

    :cond_b7
    move v4, v9

    .line 1508
    :goto_b8
    if-nez v4, :cond_bb

    return v8

    .line 1509
    :cond_bb
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    .line 1510
    if-eq v4, v12, :cond_d0

    if-ne v4, v13, :cond_ca

    goto :goto_d0

    .line 1511
    :cond_ca
    const-wide/16 v2, 0x0

    invoke-virtual {v1, v4, v2, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    goto :goto_d6

    .line 1510
    :cond_d0
    :goto_d0
    if-ne v4, v13, :cond_d3

    move v9, v8

    :cond_d3
    invoke-virtual {v1, v9, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaClick(ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    .line 1512
    :goto_d6
    goto :goto_13c

    .line 1502
    :cond_d7
    move v0, v1

    .line 1513
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1, p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f9

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 1514
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    if-eqz v1, :cond_f4

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    if-ne v1, v11, :cond_f4

    const/4 v1, 0x2

    goto :goto_f5

    :cond_f4
    move v1, v8

    .line 1513
    :goto_f5
    invoke-static {v0, v1, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_13c

    .line 1515
    :cond_f9
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0, v11, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_13c

    .line 1516
    :cond_10b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1, p1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1, v0, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_13c

    .line 1517
    :cond_11d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0, p1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0, p1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13c

    .line 1518
    :cond_12d
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_13c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1, p1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaClick(Z)Z

    .line 1520
    :cond_13c
    :goto_13c
    return v8

    .line 1496
    :cond_13d
    :goto_13d
    return v8

    .line 1494
    :cond_13e
    :goto_13e
    const/16 v0, 0x2d

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v8
.end method

.method public static helperLeaseCurrent(Ljava/lang/Object;)Z
    .registers 4

    .line 285
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 286
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_a

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    .line 287
    :goto_b
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_34

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_34

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez v1, :cond_32

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    .line 288
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_34

    :cond_32
    const/4 v0, 0x1

    goto :goto_35

    :cond_34
    nop

    .line 289
    :goto_35
    if-nez v0, :cond_42

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_42

    const/16 p0, 0x2d

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    .line 290
    :cond_42
    return v0
.end method

.method public static holderLeaseCurrent(Ljava/lang/Object;)Z
    .registers 3

    .line 221
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 222
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_2e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_2c

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    .line 223
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_2e

    :cond_2c
    const/4 v1, 0x1

    goto :goto_2f

    :cond_2e
    nop

    .line 222
    :goto_2f
    return v1
.end method

.method public static holderMediaReady(Ljava/lang/Object;)Z
    .registers 1

    .line 257
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static init(Ljava/lang/Object;)V
    .registers 2

    .line 776
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 777
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    return-void

    .line 778
    :cond_e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 779
    return-void
.end method

.method private static invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 9

    .line 1283
    :try_start_0
    const-string v0, "com.hozonauto.netahome.dockcard.media.McLyricEngine"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1284
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_24

    const-string v4, "onMetadataRemoved"

    new-array v5, v2, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v4, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1285
    :cond_24
    const-string p0, "onSourceChanged"

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, p0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    if-nez p1, :cond_33

    goto :goto_35

    :cond_33
    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_35
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_40} :catch_4a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_40} :catch_41

    goto :goto_4b

    .line 1287
    :catch_41
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Lyrics invalidation ABI changed"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1286
    :catch_4a
    move-exception p0

    .line 1287
    :goto_4b
    nop

    .line 1288
    return-void
.end method

.method static latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 5

    .line 980
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, p0, :cond_e

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method public static listenerCurrent(Ljava/lang/Object;)Z
    .registers 3

    .line 260
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    if-nez p0, :cond_c

    goto :goto_1b

    .line 261
    :cond_c
    :try_start_c
    const-string v0, "f$0"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0
    :try_end_16
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_c .. :try_end_16} :catch_19
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_16} :catch_17

    return p0

    .line 262
    :catch_17
    move-exception p0

    goto :goto_1a

    :catch_19
    move-exception p0

    :goto_1a
    return v1

    .line 260
    :cond_1b
    :goto_1b
    return v1
.end method

.method private static manager()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 1626
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getInstance"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static noteSeekFromUser(Ljava/lang/Object;Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 1534
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1535
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredSeek:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;

    .line 1536
    if-eqz p3, :cond_23

    if-nez v0, :cond_a

    goto :goto_23

    .line 1537
    :cond_a
    invoke-virtual {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->current(Ljava/lang/Object;Landroid/widget/SeekBar;)Z

    move-result p0

    if-eqz p0, :cond_1f

    if-ltz p2, :cond_1f

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result p0

    if-le p2, p0, :cond_19

    goto :goto_1f

    .line 1538
    :cond_19
    const/4 p0, 0x1

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->fromUser:Z

    iput p2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SeekGesture;->progress:I

    .line 1539
    return-void

    .line 1537
    :cond_1f
    :goto_1f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return-void

    .line 1536
    :cond_23
    :goto_23
    return-void
.end method

.method static observationOwner()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 172
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 3

    .line 1398
    if-eqz p0, :cond_d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1399
    :cond_d
    return-void
.end method

.method public static observeOemPlaying(IZ)V
    .registers 2

    .line 975
    :try_start_0
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->observePlaying(IZ)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 976
    :goto_5
    return-void
.end method

.method static observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 6

    .line 1051
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    .line 1052
    :goto_5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1053
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_2f

    if-eqz v0, :cond_2f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_16

    goto :goto_2f

    .line 1054
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    cmp-long p0, v1, v3

    if-ltz p0, :cond_26

    .line 1055
    const/16 p0, 0x16

    goto :goto_28

    :cond_26
    const/16 p0, 0x15

    .line 1056
    :goto_28
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1057
    return-void

    .line 1053
    :cond_2f
    :goto_2f
    return-void
.end method

.method public static observerLeaseCurrent(Ljava/lang/Object;)Z
    .registers 7

    .line 274
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 275
    :cond_6
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    .line 276
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->epoch:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz v0, :cond_30

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 277
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    const/4 v1, 0x1

    goto :goto_31

    :cond_30
    nop

    .line 276
    :goto_31
    return v1
.end method

.method public static oem(I)Z
    .registers 1

    .line 1597
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    return p0
.end method

.method public static oemAudioConnectionChanged()V
    .registers 1

    .line 541
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    return-void
.end method

.method static oemContentCommitCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 7

    .line 607
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 608
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 609
    const/4 v1, 0x0

    if-eqz p0, :cond_3d

    if-eqz v0, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-ne v2, p0, :cond_3d

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    if-ne v2, p1, :cond_3d

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v2, p2, :cond_3d

    iget-object p2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p2, p3, :cond_3d

    .line 610
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p2

    if-eqz p2, :cond_3d

    iget p2, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne p2, p1, :cond_3d

    .line 611
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p2

    if-nez p2, :cond_3d

    const/4 p2, 0x1

    invoke-static {p0, p1, v1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    if-eqz p0, :cond_3d

    .line 612
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_3d

    move v1, p2

    goto :goto_3e

    :cond_3d
    nop

    .line 609
    :goto_3e
    return v1
.end method

.method static oemContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 5

    .line 675
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 676
    const/4 v0, 0x0

    if-eqz p0, :cond_1d

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v1, p1, :cond_1d

    .line 677
    invoke-static {p0, p1, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    if-eqz p0, :cond_1d

    move v0, v2

    goto :goto_1e

    :cond_1d
    nop

    .line 676
    :goto_1e
    return v0
.end method

.method static oemContentRestoreCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 10

    .line 617
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 618
    const/4 v0, 0x0

    if-eqz p0, :cond_bf

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCommitCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p3

    if-eqz p3, :cond_bf

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget p3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 p4, 0x1

    if-ne p3, p4, :cond_bf

    .line 619
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p3

    if-nez p3, :cond_23

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p3, v1, :cond_bf

    .line 620
    :cond_23
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p3

    if-eqz p3, :cond_bf

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    if-ne p3, p1, :cond_bf

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    if-ne p1, p3, :cond_bf

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long p1, v1, v3

    if-nez p1, :cond_bf

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p1, p3, :cond_bf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 622
    invoke-static {p1, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p1

    if-eqz p1, :cond_bf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p1, :cond_bf

    .line 623
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_bf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-nez p1, :cond_66

    goto :goto_bf

    .line 624
    :cond_66
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr v1, v3

    .line 625
    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-ltz p1, :cond_be

    const-wide/16 v3, 0xbb8

    cmp-long p1, v1, v3

    if-gtz p1, :cond_be

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_86

    goto :goto_be

    .line 627
    :cond_86
    :try_start_86
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceCallback"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne p1, p2, :cond_b8

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceInfoInterface"

    .line 628
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p1, p2, :cond_b8

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p3, "audioConnected"

    .line 629
    invoke-static {p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b8

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    .line 630
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p0
    :try_end_b4
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_86 .. :try_end_b4} :catch_bc
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_b4} :catch_ba

    if-eqz p0, :cond_b8

    move v0, p4

    goto :goto_b9

    :cond_b8
    nop

    .line 627
    :goto_b9
    return v0

    .line 631
    :catch_ba
    move-exception p0

    goto :goto_bd

    :catch_bc
    move-exception p0

    :goto_bd
    return v0

    .line 625
    :cond_be
    :goto_be
    return v0

    .line 623
    :cond_bf
    :goto_bf
    return v0
.end method

.method private static oemDisplayAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 6

    .line 561
    if-eqz p0, :cond_44

    if-eqz p1, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    if-ne v0, v1, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    if-ne v0, v1, :cond_44

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne v0, v1, :cond_44

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p0, p1, :cond_44

    const/4 p0, 0x1

    goto :goto_45

    :cond_44
    const/4 p0, 0x0

    :goto_45
    return p0
.end method

.method static oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z
    .registers 4

    .line 671
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    return p0
.end method

.method private static oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z
    .registers 9

    .line 686
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 687
    const/4 v0, 0x0

    if-eqz p0, :cond_cf

    if-nez p3, :cond_e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result v1

    if-nez v1, :cond_cf

    :cond_e
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    if-ne v1, v2, :cond_cf

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_cf

    if-eqz p2, :cond_34

    .line 689
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFenceCurrent()Z

    move-result v1

    if-eqz v1, :cond_34

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->ingressOrder:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_cf

    :cond_34
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 690
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_5b

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    if-ne v1, v2, :cond_4b

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemDisplayTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v1

    if-nez v1, :cond_5b

    :cond_4b
    if-eqz p2, :cond_53

    .line 691
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemAuthorityTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p2

    if-nez p2, :cond_5b

    :cond_53
    if-eqz p3, :cond_cf

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemCommittedContent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result p1

    if-eqz p1, :cond_cf

    :cond_5b
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p1, p2, :cond_cf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 692
    invoke-static {p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p1

    if-eqz p1, :cond_cf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p1, :cond_cf

    .line 693
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_cf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-nez p1, :cond_80

    goto :goto_cf

    .line 694
    :cond_80
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr p1, v3

    .line 695
    const-wide/16 v3, 0x0

    cmp-long p3, p1, v3

    if-ltz p3, :cond_ce

    const-wide/16 v3, 0xbb8

    cmp-long p1, p1, v3

    if-lez p1, :cond_96

    goto :goto_ce

    .line 697
    :cond_96
    :try_start_96
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceCallback"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne p1, p2, :cond_c8

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceInfoInterface"

    .line 698
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p1, p2, :cond_c8

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p3, "audioConnected"

    .line 699
    invoke-static {p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c8

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    .line 700
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p0
    :try_end_c4
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_96 .. :try_end_c4} :catch_cc
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_c4} :catch_ca

    if-eqz p0, :cond_c8

    move v0, v2

    goto :goto_c9

    :cond_c8
    nop

    .line 697
    :goto_c9
    return v0

    .line 701
    :catch_ca
    move-exception p0

    goto :goto_cd

    :catch_cc
    move-exception p0

    :goto_cd
    return v0

    .line 695
    :cond_ce
    :goto_ce
    return v0

    .line 693
    :cond_cf
    :goto_cf
    return v0
.end method

.method static oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 2

    .line 569
    if-eqz p0, :cond_c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/16 v0, 0x8

    if-ne p0, v0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method static oemDisplayOrder(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J
    .registers 3

    .line 557
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    return-wide v0
.end method

.method static oemDisplayProofRequired(Ljava/lang/Object;I)Z
    .registers 4

    .line 646
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 647
    if-eqz v0, :cond_18

    iget-boolean v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->running:Z

    if-eqz v1, :cond_18

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->callback:Ljava/lang/Object;

    if-ne v1, p0, :cond_18

    iget p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    if-ne p0, p1, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method static oemDisplayReceived(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)J
    .registers 3

    .line 558
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    return-wide v0
.end method

.method static oemDisplayStamp(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 559
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 5

    .line 634
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 635
    if-eqz p0, :cond_12

    if-eqz v0, :cond_12

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long p0, v0, v2

    if-lez p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static oemMetadataAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 4

    .line 567
    if-eqz p0, :cond_10

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_10

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method

.method static oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 9

    .line 572
    const/4 v0, 0x0

    if-eqz p0, :cond_52

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_52

    if-nez p1, :cond_d

    goto :goto_52

    .line 573
    :cond_d
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    return p0

    .line 574
    :cond_18
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v1, v3, :cond_51

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    if-ne v1, v3, :cond_51

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_51

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    if-ne v1, v3, :cond_51

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne v1, v3, :cond_51

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne v1, v3, :cond_51

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    if-ne p0, p1, :cond_51

    move v0, v2

    :cond_51
    return v0

    .line 572
    :cond_52
    :goto_52
    return v0
.end method

.method static oemMetadataStampCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)Z
    .registers 5

    .line 602
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_1f

    if-eqz p0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p2, v0, :cond_1d

    .line 603
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemDisplayTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result p1

    if-nez p1, :cond_1f

    if-eqz p3, :cond_1d

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemAuthorityTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    .line 602
    :goto_20
    return p0
.end method

.method private static oemQueueContextCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 8

    .line 496
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 497
    if-nez p0, :cond_7

    const-wide/16 v0, -0x1

    goto :goto_10

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr v0, v2

    .line 498
    :goto_10
    if-eqz p0, :cond_42

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    if-ne v2, v3, :cond_42

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    sget-wide v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_42

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p0, p1, :cond_42

    if-eqz p1, :cond_42

    iget-boolean p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p0, :cond_42

    iget-boolean p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_42

    const-wide/16 p0, 0x0

    cmp-long p0, v0, p0

    if-ltz p0, :cond_42

    const-wide/16 p0, 0xbb8

    cmp-long p0, v0, p0

    if-gtz p0, :cond_42

    const/4 p0, 0x1

    goto :goto_43

    :cond_42
    const/4 p0, 0x0

    :goto_43
    return p0
.end method

.method private static oemQueuedNewer(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 11

    .line 503
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 504
    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1d

    iget-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long p0, p0, v0

    if-lez p0, :cond_1b

    goto :goto_1c

    :cond_1b
    move v3, v4

    :goto_1c
    return v3

    .line 505
    :cond_1d
    iget-wide v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    cmp-long v2, v5, v7

    if-eqz v2, :cond_30

    iget-wide p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    iget-wide v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    cmp-long p0, p0, v0

    if-lez p0, :cond_2e

    goto :goto_2f

    :cond_2e
    move v3, v4

    :goto_2f
    return v3

    .line 506
    :cond_30
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    iget-object p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long p0, v0, p0

    if-ltz p0, :cond_3d

    goto :goto_3e

    :cond_3d
    move v3, v4

    :goto_3e
    return v3
.end method

.method static oemRetainedContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 7

    .line 582
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 583
    const/4 v0, 0x0

    if-eqz p0, :cond_41

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, p3, :cond_41

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p3

    if-eqz p3, :cond_41

    .line 584
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p3

    if-eqz p3, :cond_41

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 585
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_2a

    goto :goto_41

    .line 586
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr p1, v1

    .line 587
    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-ltz p0, :cond_40

    const-wide/16 v1, 0xbb8

    cmp-long p0, p1, v1

    if-gtz p0, :cond_40

    move v0, p3

    :cond_40
    return v0

    .line 585
    :cond_41
    :goto_41
    return v0
.end method

.method public static onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 886
    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayProofRequired(Ljava/lang/Object;I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    .line 887
    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureOemDisplay(Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-result-object v0

    .line 888
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    invoke-static {v0, p2, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->enqueueOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZLjava/lang/Runnable;)V

    .line 891
    return-void

    .line 894
    :cond_16
    :try_start_16
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_84

    .line 895
    :try_start_19
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 896
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-direct {v3, p0, p1, p2, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;)V

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 897
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v3, 0x1

    invoke-static {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V
    :try_end_30
    .catchall {:try_start_19 .. :try_end_30} :catchall_81

    .line 898
    :try_start_30
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v4, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notice(JLjava/lang/Object;)V
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_38

    goto :goto_39

    :catchall_38
    move-exception p0

    .line 899
    :goto_39
    :try_start_39
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {p2, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->source(IJ)V
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_41

    goto :goto_42

    :catchall_41
    move-exception p0

    .line 900
    :goto_42
    if-eqz v1, :cond_49

    const/4 p0, 0x3

    const/4 p1, 0x6

    :try_start_46
    invoke-static {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 901
    :cond_49
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-nez p0, :cond_62

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    invoke-static {p0, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    const/4 p0, 0x7

    invoke-static {p0, p2, v2, v2, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    monitor-exit v0
    :try_end_5c
    .catchall {:try_start_46 .. :try_end_5c} :catchall_81

    .line 906
    :try_start_5c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_61

    :catchall_60
    move-exception p0

    .line 901
    :goto_61
    return-void

    .line 902
    :cond_62
    :try_start_62
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 903
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p1, 0x2

    invoke-static {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 904
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 905
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_62 .. :try_end_7b} :catchall_81

    .line 906
    :try_start_7b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_80

    :catchall_7f
    move-exception p0

    .line 907
    :goto_80
    return-void

    .line 905
    :catchall_81
    move-exception p0

    :try_start_82
    monitor-exit v0
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    :try_start_83
    throw p0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_84

    .line 906
    :catchall_84
    move-exception p0

    :try_start_85
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8a

    :catchall_89
    move-exception p1

    :goto_8a
    throw p0
.end method

.method private static onRealOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 12

    .line 910
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 911
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/view/View;

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Z)V

    .line 912
    const/4 p0, 0x0

    const/4 p1, 0x1

    invoke-static {v1, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 913
    :try_start_1b
    iget-wide p2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {p2, p3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notice(JLjava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_21

    goto :goto_22

    :catchall_21
    move-exception v0

    .line 914
    :goto_22
    :try_start_22
    iget-wide p2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v4, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->source(IJ)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_28

    goto :goto_29

    :catchall_28
    move-exception v0

    .line 915
    :goto_29
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    const/4 p2, 0x3

    if-eqz p0, :cond_75

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-nez p0, :cond_3b

    goto :goto_75

    .line 918
    :cond_3b
    if-eqz v6, :cond_6f

    iget-object p0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    if-ne p0, v2, :cond_6f

    invoke-static {v6, v4, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result p0

    if-nez p0, :cond_48

    goto :goto_6f

    .line 921
    :cond_48
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->redundantOemNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result p0

    if-eqz p0, :cond_52

    .line 923
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    return-void

    .line 925
    :cond_52
    const-class p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter p0

    .line 926
    :try_start_55
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p3, 0x6

    invoke-static {p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 927
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 928
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 929
    monitor-exit p0
    :try_end_67
    .catchall {:try_start_55 .. :try_end_67} :catchall_6b

    .line 930
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    .line 931
    return-void

    .line 929
    :catchall_6b
    move-exception v0

    move-object p1, v0

    :try_start_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6b

    throw p1

    .line 919
    :cond_6f
    :goto_6f
    const/16 p0, 0xa

    invoke-static {v1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 916
    :cond_75
    :goto_75
    const/16 p0, 0x8

    invoke-static {v1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void
.end method

.method public static open(I)Z
    .registers 4

    .line 1580
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1581
    const/4 v1, 0x0

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-eqz v2, :cond_49

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v2, :cond_49

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq p0, v2, :cond_1a

    goto :goto_49

    .line 1582
    :cond_1a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p0

    .line 1583
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchIntent()Landroid/content/Intent;

    move-result-object v0

    .line 1584
    if-nez v0, :cond_2c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1585
    :cond_2c
    :try_start_2c
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_3d

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    if-eqz p0, :cond_40

    :cond_3d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_40} :catch_42

    :cond_40
    const/4 p0, 0x1

    return p0

    .line 1586
    :catch_42
    move-exception p0

    const-string p0, "\u65e0\u6cd5\u6253\u5f00\u5e94\u7528"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1581
    :cond_49
    :goto_49
    return v1
.end method

.method public static pauseRestoredForSourceClick(Landroid/view/View;ILjava/lang/Object;)V
    .registers 11

    .line 362
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 363
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 364
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;

    .line 365
    if-eqz v1, :cond_40

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v2

    if-eqz v2, :cond_40

    if-eqz v0, :cond_40

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->target:I

    .line 366
    invoke-static {p0, p1, v2, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceSelectionCurrent(Landroid/view/View;IILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v2

    if-nez v2, :cond_26

    goto :goto_40

    .line 367
    :cond_26
    move-object v2, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    iget v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->target:I

    const/4 v7, 0x0

    move v4, p1

    move-object v6, p2

    move-object v2, v3

    move-object v3, p0

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/Object;Landroid/view/View;IILjava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    .line 368
    const/4 p0, 0x2

    const-wide/16 p1, 0x0

    invoke-virtual {v1, p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3f} :catch_41

    .line 369
    goto :goto_49

    .line 366
    :cond_40
    :goto_40
    return-void

    .line 369
    :catch_41
    move-exception v0

    const/16 p0, 0x2d

    const/16 p1, 0xf

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    .line 371
    :goto_49
    return-void
.end method

.method public static pendingLeaseCurrent(Ljava/lang/Object;)Z
    .registers 2

    .line 271
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observerLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method public static prepareCard(Ljava/lang/Object;)Z
    .registers 6

    .line 227
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 229
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "mDockCardItemMediaBinding"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 230
    const-string v2, "getRoot"

    new-array v3, v0, [Ljava/lang/Class;

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 231
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v2, :cond_3d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->activityOf(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_3d

    .line 232
    :cond_27
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    .line 233
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-direct {v3, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;-><init>(Ljava/lang/Object;Landroid/view/View;)V

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {p0}, Ljava/util/WeakHashMap;->clear()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V
    :try_end_3c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_3c} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_3c} :catch_3e

    .line 234
    return v2

    .line 231
    :cond_3d
    :goto_3d
    return v0

    .line 235
    :catch_3e
    move-exception p0

    goto :goto_41

    :catch_40
    move-exception p0

    :goto_41
    return v0
.end method

.method public static prepareHelper(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    .line 238
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 240
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "getRoot"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 241
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_40

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-eqz v1, :cond_40

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq p1, v1, :cond_29

    goto :goto_40

    .line 242
    :cond_29
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 243
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 244
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_3f} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_3f} :catch_41

    .line 245
    return p1

    .line 241
    :cond_40
    :goto_40
    return v0

    .line 246
    :catch_41
    move-exception p0

    goto :goto_44

    :catch_43
    move-exception p0

    :goto_44
    return v0
.end method

.method private static projectRestoredOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 5

    .line 1198
    const/4 v0, 0x1

    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3b

    .line 1199
    :cond_a
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 1201
    const/4 v2, 0x0

    if-eqz v1, :cond_3a

    :try_start_13
    invoke-static {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v3

    if-eqz v3, :cond_3a

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    .line 1202
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v3, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_3a

    .line 1203
    :cond_26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v1

    const-string v3, "mCurrentMode"

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v1, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_35
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_13 .. :try_end_35} :catch_38
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_35} :catch_36

    .line 1204
    return v0

    .line 1205
    :catch_36
    move-exception p0

    goto :goto_39

    :catch_38
    move-exception p0

    :goto_39
    return v2

    .line 1202
    :cond_3a
    :goto_3a
    return v2

    .line 1198
    :cond_3b
    :goto_3b
    return v0
.end method

.method static reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 10

    .line 1367
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1368
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 1369
    invoke-static {p0, v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne p0, v0, :cond_1d

    if-eqz p0, :cond_1d

    const/16 v0, 0x9

    invoke-virtual {p0, v0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegateDiagnostic(IIII)V

    :cond_1d
    return-void

    .line 1370
    :cond_1e
    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I

    move-result v3

    and-int/lit16 v5, v3, 0xff

    .line 1371
    and-int/lit16 v6, v3, 0x100

    const/4 v7, 0x1

    if-nez v6, :cond_2b

    move v6, v4

    goto :goto_2c

    :cond_2b
    move v6, v7

    :goto_2c
    and-int/lit16 v3, v3, 0x200

    if-nez v3, :cond_32

    move v3, v4

    goto :goto_33

    :cond_32
    move v3, v7

    :goto_33
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmation()I

    move-result v8

    invoke-virtual {p0, v5, v6, v3, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->delegateDiagnostic(IIII)V

    .line 1372
    invoke-static {p0, v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v1

    if-nez v1, :cond_41

    return-void

    .line 1373
    :cond_41
    const/4 v1, 0x4

    if-eq v5, v1, :cond_4a

    const/4 v1, 0x5

    if-eq v5, v1, :cond_4a

    const/4 v1, 0x6

    if-ne v5, v1, :cond_52

    :cond_4a
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmation()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_52

    move v4, v7

    .line 1374
    :cond_52
    if-nez v4, :cond_5c

    const/4 v1, 0x7

    if-eq v5, v1, :cond_5c

    const/16 v1, 0x8

    if-eq v5, v1, :cond_5c

    return-void

    .line 1376
    :cond_5c
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->returnObservationBeforeRetirement()V

    .line 1377
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v0, :cond_7f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v1, p0, :cond_7f

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_6e

    goto :goto_7f

    .line 1378
    :cond_6e
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1379
    const-string p0, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1380
    return-void

    .line 1377
    :cond_7f
    :goto_7f
    return-void
.end method

.method private static reconnect()V
    .registers 5

    .line 1290
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    .line 1291
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1292
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_62

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_62

    .line 1293
    :cond_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const-string v2, "\u6b63\u5728\u8fde\u63a5\u5a92\u4f53\u670d\u52a1"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1294
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$7;

    invoke-direct {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$7;-><init>()V

    invoke-direct {v2, v3, v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1306
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connect()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1307
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_61

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_61

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 1308
    :cond_61
    return-void

    .line 1292
    :cond_62
    :goto_62
    return-void
.end method

.method static recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z
    .registers 15

    .line 1218
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1219
    const/4 v1, 0x0

    if-eqz p1, :cond_9f

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    if-ne p0, p1, :cond_9f

    if-nez p2, :cond_10

    goto/16 :goto_9f

    .line 1220
    :cond_10
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 1221
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result v7

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated()J

    move-result-wide v8

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled()J

    move-result-wide v10

    .line 1222
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 1223
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    const-string p0, "\u6b63\u5728\u6062\u590d\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1224
    nop

    .line 1225
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 1224
    const/16 p1, 0x25

    invoke-static {p1, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1227
    :try_start_41
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    const/4 p0, 0x0

    invoke-direct {v6, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    invoke-direct/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1228
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectSelectedObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1229
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    if-nez p0, :cond_6f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_6f

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 1230
    :cond_6f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0

    const/4 p2, 0x1

    if-eqz p0, :cond_7b

    const/16 p0, 0xb

    goto :goto_7c

    :cond_7b
    move p0, p2

    .line 1231
    :goto_7c
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 1230
    invoke-static {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1232
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_89} :catch_8b

    xor-int/2addr p0, p2

    return p0

    .line 1233
    :catch_8b
    move-exception v0

    .line 1234
    nop

    .line 1235
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 1234
    const/16 p2, 0xf

    invoke-static {p1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1236
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    const-string p0, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1219
    :cond_9f
    :goto_9f
    return v1
.end method

.method static recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 3

    .line 297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 301
    nop

    .line 298
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_40

    const/4 p0, 0x1

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p0

    if-eqz p0, :cond_40

    iget-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_40

    iget-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z

    if-eqz p0, :cond_40

    iget-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p0, :cond_40

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_40

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 300
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne p0, v1, :cond_40

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_40

    .line 301
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    .line 298
    :goto_41
    return-object v0
.end method

.method static recoveryOemMember(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z
    .registers 4

    .line 309
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 310
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p1, :cond_3b

    if-nez p1, :cond_d

    goto :goto_3b

    .line 311
    :cond_d
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 312
    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_3a

    .line 313
    :cond_22
    :try_start_22
    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-eqz v0, :cond_35

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {v0, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result p0
    :try_end_32
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_22 .. :try_end_32} :catch_38
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_32} :catch_36

    if-eqz p0, :cond_35

    const/4 v1, 0x1

    :cond_35
    return v1

    .line 314
    :catch_36
    move-exception p0

    goto :goto_39

    :catch_38
    move-exception p0

    :goto_39
    return v1

    .line 312
    :cond_3a
    :goto_3a
    return v1

    .line 310
    :cond_3b
    :goto_3b
    return v1
.end method

.method private static redundantOemNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 7

    .line 638
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 639
    if-eqz v1, :cond_6c

    if-eqz v0, :cond_6c

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-ne v2, p0, :cond_6c

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    cmp-long p0, v2, v4

    if-lez p0, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p0, v2, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p0, v2, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    if-ne p0, v2, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    if-ne p0, v2, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne p0, v2, :cond_6c

    iget-object p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p0, v0, :cond_6c

    const/4 p0, 0x1

    goto :goto_6d

    :cond_6c
    const/4 p0, 0x0

    :goto_6d
    return p0
.end method

.method private static refreshDirectory()V
    .registers 1

    .line 838
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 839
    :cond_9
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    .line 840
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 841
    return-void
.end method

.method public static refreshExternalStatus()V
    .registers 1

    .line 1475
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    :cond_c
    return-void
.end method

.method static refreshNetaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 1478
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1479
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_3d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_3d

    .line 1480
    :cond_18
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 1481
    if-eqz p0, :cond_3c

    const-string v0, "io.neta.music"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1482
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v1, :cond_33

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    goto :goto_39

    :cond_33
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v1

    :goto_39
    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V

    .line 1483
    :cond_3c
    return-void

    .line 1479
    :cond_3d
    :goto_3d
    return-void
.end method

.method public static refreshSelected()V
    .registers 1

    .line 1578
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    :cond_f
    return-void
.end method

.method public static registerCardObserver(Ljava/lang/Object;Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 6

    .line 373
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 374
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v0, 0x2

    if-lt p0, v0, :cond_15

    goto :goto_32

    .line 376
    :cond_15
    :try_start_15
    invoke-virtual {p1, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 377
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;

    invoke-direct {p2, p1, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;-><init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_24} :catch_26

    .line 381
    nop

    .line 382
    return-void

    .line 378
    :catch_26
    move-exception p0

    .line 379
    :try_start_27
    invoke-virtual {p1, p4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception p1

    .line 380
    :goto_2c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    throw p0

    .line 374
    :cond_32
    :goto_32
    return-void
.end method

.method private static registerPackages()V
    .registers 4

    .line 1629
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_50

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-nez v0, :cond_50

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_d

    goto :goto_50

    .line 1630
    :cond_d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;-><init>(J)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 1631
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1632
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1633
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 1634
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_45

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_4c

    .line 1635
    :cond_45
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1636
    :goto_4c
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    .line 1637
    return-void

    .line 1629
    :cond_50
    :goto_50
    return-void
.end method

.method public static rejectUnleasedSource(Ljava/lang/Object;I)V
    .registers 2

    .line 428
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void
.end method

.method private static releaseCard(Z)V
    .registers 4

    .line 411
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->cardReleased()V

    .line 412
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 413
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 414
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v2, 0x0

    if-nez v1, :cond_17

    move-object v1, v2

    goto :goto_1d

    :cond_17
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    .line 415
    :goto_1d
    if-eqz p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 416
    :cond_28
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 417
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 418
    if-eqz v0, :cond_r121_release_root

    move-object p0, v0

    goto :goto_r121_release_root

    :cond_r121_release_root
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    :goto_r121_release_root
    if-eqz p0, :cond_r121_release_done

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->release(Landroid/view/View;)V

    :cond_r121_release_done
    if-eqz v0, :cond_47

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz p0, :cond_47

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 419
    :cond_47
    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    .line 420
    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 421
    return-void
.end method

.method private static releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 5

    .line 384
    if-nez p0, :cond_3

    return-void

    .line 385
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;->close()V

    goto :goto_9

    .line 386
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    .line 387
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 388
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 389
    if-eqz v0, :cond_5a

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne v1, p0, :cond_5a

    .line 390
    :try_start_40
    const-string p0, "mHandler"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    .line 391
    const-string v1, "mDelayRunnable"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 392
    if-eqz p0, :cond_59

    if-eqz v0, :cond_59

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_57
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_40 .. :try_end_57} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_57} :catch_58

    goto :goto_59

    .line 393
    :catch_58
    move-exception p0

    :cond_59
    :goto_59
    nop

    .line 394
    :cond_5a
    return-void
.end method

.method private static render()V
    .registers 18

    .line 1451
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1452
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    .line 1453
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_22

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1454
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1455
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 1457
    :cond_22
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_92

    if-eqz v3, :cond_92

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_92

    .line 1458
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1459
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1460
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1461
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-object v5, v4

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    move-object v7, v6

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    move-object v8, v7

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    .line 1462
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v9, :cond_52

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    goto :goto_54

    :cond_52
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1463
    :goto_54
    const-wide/16 v9, 0x0

    if-nez v1, :cond_5a

    move-wide v11, v9

    goto :goto_5c

    :cond_5a
    iget-wide v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    :goto_5c
    if-nez v2, :cond_60

    move-wide v13, v9

    goto :goto_62

    :cond_60
    iget-wide v13, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    .line 1464
    :goto_62
    if-nez v1, :cond_65

    goto :goto_69

    :cond_65
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticObservationEpoch()J

    move-result-wide v9

    .line 1465
    :goto_69
    if-nez v1, :cond_6d

    const/4 v1, 0x0

    goto :goto_71

    :cond_6d
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticIntentOrigin()I

    move-result v1

    :goto_71
    move v15, v1

    .line 1461
    move-wide/from16 v16, v13

    move-wide v13, v9

    move-wide v9, v11

    move-wide/from16 v11, v16

    move-object v2, v8

    move-object v8, v0

    invoke-virtual/range {v2 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJI)V

    .line 1466
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-nez v1, :cond_86

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    goto :goto_8c

    :cond_86
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v1

    :goto_8c
    invoke-virtual {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->netaControls(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V

    .line 1467
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 1469
    :cond_92
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V

    .line 1470
    return-void
.end method

.method public static renderExternal(Ljava/lang/Object;)Z
    .registers 8

    .line 1485
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, -0x1

    if-nez v0, :cond_14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_14

    .line 1486
    invoke-static {v2, v1, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v1

    .line 1488
    :cond_14
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/16 v4, 0xa

    const/16 v5, 0x2d

    const/4 v6, 0x1

    if-nez v0, :cond_26

    invoke-static {v2, v6, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v6

    .line 1489
    :cond_26
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_36

    const/4 p0, 0x3

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v6

    .line 1490
    :cond_36
    const/4 p0, 0x2

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v6
.end method

.method public static restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 829
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 830
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return-void

    .line 831
    :cond_a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_35

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    if-nez p0, :cond_35

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-nez p0, :cond_25

    goto :goto_35

    .line 834
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_2e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_2e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 835
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V

    .line 836
    return-void

    .line 832
    :cond_35
    :goto_35
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 9

    .line 396
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v1

    if-eqz v1, :cond_86

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_86

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    if-eqz v1, :cond_14

    goto :goto_86

    .line 397
    :cond_14
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 399
    const/4 v2, 0x0

    :try_start_1d
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 400
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 401
    const-string v4, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper$DelayRunnable"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 402
    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 403
    const-string v5, "mDelayRunnable"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 404
    const-string v3, "initMusicCardSize"

    const-string v4, "initNetEaseSource"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move v4, v2

    :goto_57
    const/4 v5, 0x2

    if-ge v4, v5, :cond_80

    aget-object v5, v3, v4

    .line 405
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    new-array v7, v2, [Ljava/lang/Class;

    invoke-virtual {v6, v5, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v6, v2, [Ljava/lang/Object;

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d .. :try_end_6e} :catch_75
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_6e} :catch_73
    .catchall {:try_start_1d .. :try_end_6e} :catchall_71

    .line 404
    add-int/lit8 v4, v4, 0x1

    goto :goto_57

    .line 408
    :catchall_71
    move-exception v0

    goto :goto_83

    .line 407
    :catch_73
    move-exception v0

    goto :goto_76

    :catch_75
    move-exception v0

    :goto_76
    :try_start_76
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    const/16 v0, 0x2d

    const/16 v1, 0xf

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V
    :try_end_80
    .catchall {:try_start_76 .. :try_end_80} :catchall_71

    .line 408
    :cond_80
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 409
    return-void

    .line 408
    :goto_83
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    throw v0

    .line 396
    :cond_86
    :goto_86
    return-void
.end method

.method public static restoreSelection(I)V
    .registers 16

    .line 1172
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x4

    const/16 v2, 0xc

    const/4 v5, 0x0

    move v4, p0

    move v3, p0

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    return-void

    .line 1173
    :cond_17
    move v10, p0

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 1174
    if-nez p0, :cond_21

    if-eqz v10, :cond_21

    return-void

    .line 1175
    :cond_21
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1176
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x3

    if-ne v1, v10, :cond_4b

    .line 1177
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1178
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_40

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1179
    :cond_40
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v8, 0x4

    const/16 v9, 0xa

    const/4 v12, 0x0

    move v11, v10

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    return-void

    .line 1181
    :cond_4b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1182
    const-wide/16 v3, -0x1

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1183
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1184
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1185
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v1, :cond_6f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1186
    :cond_6f
    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    if-nez p0, :cond_77

    const-string v0, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    goto :goto_79

    :cond_77
    const-string v0, "\u7b49\u5f85\u9009\u4e2d\u5e94\u7528\u7684\u5a92\u4f53\u4f1a\u8bdd"

    :goto_79
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1188
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v8, 0x4

    const/16 v9, 0xb

    const/4 v12, 0x0

    move v11, v10

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    .line 1189
    if-eqz p0, :cond_97

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_97

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_97

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 1190
    :cond_97
    return-void
.end method

.method private static restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 2

    .line 1192
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->projectRestoredOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    .line 1193
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-nez p0, :cond_11

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->cardReleased()V

    .line 1194
    :cond_11
    const/4 p0, 0x3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->selected(I)V

    .line 1195
    return-void
.end method

.method private static restoredFenceCurrent()Z
    .registers 3

    .line 48
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredFence:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;

    .line 49
    if-eqz v0, :cond_2e

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v2, :cond_2e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v1, :cond_2e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v1

    if-nez v1, :cond_2e

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 50
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v1, v2, :cond_2e

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RestoredFence;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    .line 49
    :goto_2f
    return v0
.end method

.method static routeAuthorityEpoch()J
    .registers 2

    .line 33
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeAuthorityEpoch:J

    return-wide v0
.end method

.method private static routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V
    .registers 35

    .line 946
    move-object/from16 v1, p0

    move/from16 v5, p1

    move/from16 v6, p2

    if-nez v1, :cond_9

    return-void

    .line 947
    :cond_9
    nop

    .line 948
    const/4 v0, 0x5

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v7, 0x1

    if-ne v5, v2, :cond_51

    .line 949
    if-ne v6, v2, :cond_15

    move v2, v4

    goto :goto_16

    :cond_15
    move v2, v3

    .line 950
    :goto_16
    const/4 v8, 0x4

    if-ne v6, v8, :cond_1c

    move v8, v4

    move v2, v7

    goto :goto_1d

    :cond_1c
    move v8, v3

    .line 951
    :goto_1d
    const/4 v9, 0x7

    const/16 v10, 0xa

    if-eq v6, v0, :cond_26

    if-lt v6, v9, :cond_28

    if-gt v6, v10, :cond_28

    :cond_26
    move v2, v7

    move v8, v2

    .line 952
    :cond_28
    if-ne v6, v9, :cond_2c

    move v0, v4

    goto :goto_2d

    :cond_2c
    move v0, v3

    .line 953
    :goto_2d
    const/16 v9, 0x8

    if-lt v6, v9, :cond_34

    if-gt v6, v10, :cond_34

    move v0, v7

    .line 954
    :cond_34
    if-ne v6, v9, :cond_38

    move v9, v4

    goto :goto_39

    :cond_38
    move v9, v3

    .line 955
    :goto_39
    const/16 v11, 0x9

    if-eq v6, v11, :cond_3f

    if-ne v6, v10, :cond_40

    :cond_3f
    move v9, v7

    .line 956
    :cond_40
    if-ne v6, v11, :cond_43

    move v3, v4

    .line 957
    :cond_43
    move v14, v0

    move/from16 v19, v2

    if-ne v6, v10, :cond_4b

    move/from16 v21, v7

    goto :goto_4d

    :cond_4b
    move/from16 v21, v3

    :goto_4d
    move/from16 v20, v8

    move v3, v9

    goto :goto_6a

    .line 958
    :cond_51
    if-ne v5, v0, :cond_63

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v1, :cond_59

    move v3, v7

    goto :goto_5a

    :cond_59
    move v3, v4

    :goto_5a
    move/from16 v21, v3

    move v3, v7

    move v14, v3

    move/from16 v19, v14

    move/from16 v20, v19

    goto :goto_6a

    :cond_63
    move v14, v3

    move/from16 v19, v14

    move/from16 v20, v19

    move/from16 v21, v20

    .line 959
    :goto_6a
    :try_start_6a
    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v1, :cond_73

    move/from16 v29, v7

    goto :goto_75

    :cond_73
    move/from16 v29, v4

    :goto_75
    const-wide/16 v24, 0x0

    const-wide/16 v26, -0x1

    const/16 v28, -0x1

    move-wide/from16 v22, v8

    invoke-static/range {v22 .. v29}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->context(JJJII)V

    .line 960
    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v7, v8, v14, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->member(JII)V
    :try_end_85
    .catchall {:try_start_6a .. :try_end_85} :catchall_86

    goto :goto_87

    :catchall_86
    move-exception v0

    .line 961
    :goto_87
    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    move-wide v8, v7

    iget v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    move-wide v9, v8

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-wide v11, v9

    iget-wide v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    iget-wide v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    const/16 v22, -0x1

    const/16 v23, -0x1

    move-wide/from16 v30, v11

    move-wide v11, v0

    move-wide/from16 v1, v30

    const/4 v0, 0x1

    move/from16 v16, v3

    const-wide/16 v3, 0x0

    const/4 v13, -0x1

    const/4 v15, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    invoke-static/range {v0 .. v23}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 963
    return-void
.end method

.method static routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V
    .registers 33

    .line 965
    move-object/from16 v0, p0

    if-nez v0, :cond_7

    const-wide/16 v1, 0x0

    goto :goto_9

    :cond_7
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    :goto_9
    move-wide v4, v1

    .line 966
    if-nez v0, :cond_e

    const/4 v1, 0x0

    goto :goto_10

    :cond_e
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    :goto_10
    move-object v11, v1

    const-wide/16 v1, -0x1

    if-nez v0, :cond_17

    move-wide v12, v1

    goto :goto_1a

    :cond_17
    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->explicitEpoch:J

    move-wide v12, v6

    :goto_1a
    if-nez v0, :cond_1d

    goto :goto_1f

    :cond_1d
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    :goto_1f
    move-wide v14, v1

    .line 967
    if-nez p2, :cond_24

    const/4 v0, 0x0

    goto :goto_25

    :cond_24
    const/4 v0, 0x1

    :goto_25
    move/from16 v23, v0

    .line 965
    const/4 v3, 0x1

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v22, -0x1

    const/16 v24, -0x1

    const/16 v25, -0x1

    move/from16 v10, p1

    move/from16 v9, p2

    move/from16 v20, p3

    move/from16 v21, p4

    move/from16 v26, p5

    invoke-static/range {v3 .. v26}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 968
    return-void
.end method

.method private static routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    .registers 32

    .line 970
    move-object/from16 v0, p2

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_8

    :cond_6
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_8
    move v8, v0

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/4 v1, 0x3

    const-wide/16 v4, 0x0

    const/4 v6, 0x7

    const-wide/16 v10, -0x1

    const/4 v14, -0x1

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, -0x1

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    move-wide/from16 v2, p0

    move-object/from16 v9, p3

    move-wide/from16 v12, p4

    move/from16 v7, p6

    invoke-static/range {v1 .. v24}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V

    .line 972
    return-void
.end method

.method static routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V
    .registers 63

    .line 937
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 938
    :goto_d
    const-wide/16 v1, -0x1

    if-eqz v0, :cond_1b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v3, :cond_1b

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    move-wide v7, v3

    goto :goto_1c

    :cond_1b
    move-wide v7, v1

    .line 939
    :goto_1c
    if-eqz v0, :cond_29

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v3, :cond_29

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticIntentOrigin()I

    move-result v3

    goto :goto_2a

    :cond_29
    const/4 v3, -0x1

    :goto_2a
    move v9, v3

    .line 938
    const/4 v10, -0x1

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->context(JJJII)V

    .line 940
    sget-wide v22, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    .line 941
    if-eqz v0, :cond_3b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v1

    :cond_3b
    move-wide/from16 v24, v1

    .line 940
    move/from16 v11, p0

    move-wide/from16 v12, p1

    move-wide/from16 v14, p3

    move/from16 v16, p5

    move/from16 v17, p6

    move/from16 v18, p7

    move-object/from16 v19, p8

    move-wide/from16 v20, p9

    move-wide/from16 v26, p11

    move/from16 v28, p13

    move/from16 v29, p14

    move/from16 v30, p15

    move/from16 v31, p16

    move/from16 v32, p17

    move/from16 v33, p18

    move/from16 v34, p19

    move/from16 v35, p20

    move/from16 v36, p21

    move/from16 v37, p22

    move/from16 v38, p23

    invoke-static/range {v11 .. v38}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->route(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJJIIIIIIIIIII)V
    :try_end_68
    .catchall {:try_start_0 .. :try_end_68} :catchall_69

    goto :goto_6a

    .line 943
    :catchall_69
    move-exception v0

    :goto_6a
    nop

    .line 944
    return-void
.end method

.method private static sameOemAuthorityTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 5

    .line 596
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 597
    if-eqz p0, :cond_2e

    if-eqz v0, :cond_2e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_15

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/16 v3, 0x8

    if-ne v1, v3, :cond_2e

    :cond_15
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 598
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, v3, :cond_2e

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 599
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x0

    .line 597
    :goto_2f
    return v2
.end method

.method private static sameOemCommittedContent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 4

    .line 681
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 682
    if-eqz p0, :cond_18

    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-ne v1, p0, :cond_18

    iget p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    if-ne p0, p1, :cond_18

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 683
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    .line 682
    :goto_19
    return p0
.end method

.method private static sameOemDisplayTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 4

    .line 590
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 591
    if-eqz v0, :cond_22

    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    if-ne v1, p1, :cond_22

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p1, v1, :cond_22

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 592
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 591
    :goto_23
    return p0
.end method

.method private static seedInitialFlag(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 249
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "netease_cloudmusic_installed"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 250
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlag(Ljava/lang/String;Z)V

    .line 251
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "hasNetEaseSource"

    invoke-static {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 252
    return-void
.end method

.method public static selectExternal(Ljava/lang/Object;II)Z
    .registers 8

    .line 1264
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_70

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_10

    goto :goto_70

    .line 1265
    :cond_10
    const/4 p0, 0x0

    if-nez p2, :cond_1a

    .line 1266
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 1267
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v1

    .line 1269
    :cond_1a
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1270
    if-eqz v0, :cond_6f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_6f

    .line 1271
    :cond_27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq v0, p2, :cond_32

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 1272
    :cond_32
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_68

    if-eq p1, p2, :cond_68

    .line 1274
    :try_start_3a
    const-string v0, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getInstance"

    new-array v3, p0, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, p0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1275
    const-string v2, "controlMediaPause"

    new-array v3, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_62
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3a .. :try_end_62} :catch_63

    .line 1276
    goto :goto_68

    :catch_63
    move-exception p0

    const-string p0, "\u65e7\u97f3\u6e90\u6682\u505c\u672a\u786e\u8ba4"

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 1278
    :cond_68
    :goto_68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    return v1

    .line 1270
    :cond_6f
    :goto_6f
    return p0

    .line 1264
    :cond_70
    :goto_70
    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v1
.end method

.method public static selectedExternalId()I
    .registers 1

    .line 1261
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    return v0
.end method

.method static selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 7

    .line 1208
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1209
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 1213
    nop

    .line 1210
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez p0, :cond_51

    sget-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_51

    if-eqz v1, :cond_51

    .line 1211
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-eqz p0, :cond_51

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1212
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result p0

    sget v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    if-ne p0, v1, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1213
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    cmp-long p0, v1, v3

    if-nez p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoverableSelection()Z

    move-result p0

    if-eqz p0, :cond_51

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    .line 1210
    :goto_52
    return-object v0
.end method

.method static snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z
    .registers 8

    .line 983
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 984
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_89

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_89

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-ne p1, v0, :cond_89

    .line 985
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-eqz p1, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p3, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne p1, p4, :cond_89

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eq p1, p5, :cond_33

    goto :goto_89

    .line 986
    :cond_33
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 987
    if-eqz p1, :cond_88

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_42

    goto :goto_88

    .line 989
    :cond_42
    :try_start_42
    const-string p1, "iconList"

    invoke-static {p5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 990
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_82

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getMediaSource"

    new-array p3, v1, [Ljava/lang/Class;

    new-array p4, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    if-ne p1, p2, :cond_82

    .line 991
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getCurrentMode"

    new-array p3, v1, [Ljava/lang/Class;

    new-array p4, v1, [Ljava/lang/Object;

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I
    :try_end_7e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_42 .. :try_end_7e} :catch_86
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_7e} :catch_84

    if-ne p1, p0, :cond_82

    const/4 v1, 0x1

    goto :goto_83

    :cond_82
    nop

    .line 990
    :goto_83
    return v1

    .line 992
    :catch_84
    move-exception p0

    goto :goto_87

    :catch_86
    move-exception p0

    :goto_87
    return v1

    .line 987
    :cond_88
    :goto_88
    return v1

    .line 985
    :cond_89
    :goto_89
    return v1
.end method

.method public static sourceItemBound(Landroid/view/View;Ljava/lang/Object;)V
    .registers 4

    .line 317
    instance-of v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_2c

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_2c

    .line 318
    :cond_e
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v0

    const/16 v1, 0x80

    if-lt v0, v1, :cond_21

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    return-void

    .line 319
    :cond_21
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;

    invoke-direct {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    return-void

    .line 317
    :cond_2c
    :goto_2c
    return-void
.end method

.method public static sourceItemCurrent(Landroid/view/View;)Z
    .registers 3

    .line 331
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;

    .line 332
    if-eqz v0, :cond_18

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_18

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static sourceItemTargetBound(Landroid/view/View;I)V
    .registers 4

    .line 336
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 337
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;

    .line 338
    if-eqz p0, :cond_1e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_1e

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_1e

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->target:I

    .line 339
    :cond_1e
    return-void
.end method

.method private static sourceSelectionCurrent(Landroid/view/View;IILjava/lang/Object;)Z
    .registers 8

    .line 341
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->globalConnectionLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c4

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_c4

    .line 342
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceItemCurrent(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_c4

    if-lez p1, :cond_c4

    if-eqz p2, :cond_c4

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq p2, v0, :cond_c4

    if-nez p3, :cond_2f

    goto/16 :goto_c4

    .line 343
    :cond_2f
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;

    .line 344
    if-eqz p0, :cond_c3

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$SourceItemBinding;->target:I

    if-eq p0, p2, :cond_3f

    goto/16 :goto_c3

    .line 345
    :cond_3f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    .line 346
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 347
    if-eqz v0, :cond_c2

    if-nez p0, :cond_4f

    goto/16 :goto_c2

    .line 349
    :cond_4f
    :try_start_4f
    const-string v2, "this$0"

    invoke-static {p3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p0, :cond_bd

    const-string v2, "selectedLease"

    invoke-static {p3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v2, v3, :cond_bd

    const-string v2, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewAdapter"

    .line 350
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "iconCallBack"

    .line 351
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p3, :cond_75

    goto :goto_bd

    .line 352
    :cond_75
    const-string p3, "iconList"

    invoke-static {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    .line 353
    if-eqz p3, :cond_bc

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_bc

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    if-lt p1, v2, :cond_8e

    goto :goto_bc

    .line 354
    :cond_8e
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 355
    if-eqz p1, :cond_ba

    const-string p3, "getMediaSource"

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p1, p3, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p2, :cond_ba

    .line 356
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-eqz p1, :cond_ba

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result p0
    :try_end_b6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4f .. :try_end_b6} :catch_c0
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_b6} :catch_be

    if-eqz p0, :cond_ba

    const/4 v1, 0x1

    goto :goto_bb

    :cond_ba
    nop

    .line 355
    :goto_bb
    return v1

    .line 353
    :cond_bc
    :goto_bc
    return v1

    .line 351
    :cond_bd
    :goto_bd
    return v1

    .line 357
    :catch_be
    move-exception p0

    goto :goto_c1

    :catch_c0
    move-exception p0

    :goto_c1
    return v1

    .line 347
    :cond_c2
    :goto_c2
    return v1

    .line 344
    :cond_c3
    :goto_c3
    return v1

    .line 342
    :cond_c4
    :goto_c4
    return v1
.end method

.method private static startFollower()V
    .registers 3

    .line 865
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-nez v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_30

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_30

    .line 866
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->start()V

    .line 868
    :cond_30
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_64

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_64

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->root:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_64

    .line 869
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0

    :try_start_4d
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-eqz v1, :cond_5f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_5f
    monitor-exit v0

    goto :goto_64

    :catchall_61
    move-exception v1

    monitor-exit v0
    :try_end_63
    .catchall {:try_start_4d .. :try_end_63} :catchall_61

    throw v1

    .line 871
    :cond_64
    :goto_64
    return-void
.end method

.method private static stopFollower()V
    .registers 2

    .line 873
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 874
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    :cond_a
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    .line 875
    return-void
.end method

.method public static strictAppQqOwner()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;
    .registers 1

    .line 1412
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    return-object v0
.end method

.method private static uiCommandView(Landroid/view/View;I)Z
    .registers 4

    .line 100
    const/4 v0, 0x1

    if-eq p1, v0, :cond_47

    const/4 v1, 0x2

    if-ne p1, v1, :cond_7

    goto :goto_47

    .line 101
    :cond_7
    const/4 v1, 0x3

    if-ne p1, v1, :cond_13

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_next"

    invoke-virtual {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    goto :goto_4f

    .line 102
    :cond_13
    const/4 v1, 0x4

    if-ne p1, v1, :cond_1f

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_previous"

    invoke-virtual {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    goto :goto_4f

    .line 103
    :cond_1f
    const/4 v1, 0x5

    if-ne p1, v1, :cond_2b

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "seek_bar"

    invoke-virtual {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    goto :goto_4f

    .line 104
    :cond_2b
    const/4 v1, 0x6

    if-ne p1, v1, :cond_37

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_loop"

    invoke-virtual {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    goto :goto_4f

    .line 105
    :cond_37
    const/4 v1, 0x7

    if-ne p1, v1, :cond_45

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v1, "dock_card_btn_list"

    invoke-virtual {p1, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_45

    goto :goto_4f

    :cond_45
    const/4 v0, 0x0

    goto :goto_4f

    .line 100
    :cond_47
    :goto_47
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_play_pause"

    invoke-virtual {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result v0

    :goto_4f
    return v0
.end method

.method static uiControlCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z
    .registers 12

    .line 79
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 80
    if-nez p0, :cond_8

    const-wide/16 v0, -0x1

    goto :goto_f

    :cond_8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->issued:J

    sub-long/2addr v0, v2

    .line 81
    :goto_f
    if-eqz p0, :cond_ea

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result v2

    if-nez v2, :cond_ea

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_ea

    const-wide/16 v4, 0x3e8

    cmp-long v0, v0, v4

    if-gtz v0, :cond_ea

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->command:I

    if-ne v0, p2, :cond_ea

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->argument:J

    cmp-long v0, v0, p3

    if-nez v0, :cond_ea

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne p1, v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->route:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p1, :cond_ea

    if-eqz p1, :cond_ea

    .line 82
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay()Z

    move-result v0

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    .line 83
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    move-result-object v1

    if-ne v0, v1, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 84
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_ea

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->owner:Ljava/lang/Object;

    if-ne v0, v4, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->owner:Ljava/lang/Object;

    .line 85
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_ea

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_ea

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->purpose:I

    const/16 v4, 0x8

    if-ne v0, v4, :cond_a0

    const/4 v0, 0x2

    if-ne p2, v0, :cond_ea

    cmp-long v0, p3, v2

    if-nez v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceHelper:Ljava/lang/Object;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 87
    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v0, v4, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceIndex:I

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceTarget:I

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->sourceCallback:Ljava/lang/Object;

    .line 88
    invoke-static {v0, v4, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sourceSelectionCurrent(Landroid/view/View;IILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ea

    goto :goto_ac

    :cond_a0
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->purpose:I

    if-nez v0, :cond_ea

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    .line 89
    invoke-static {v0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->uiCommandView(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_ea

    :goto_ac
    const/4 v0, 0x5

    if-ne p2, v0, :cond_e3

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    instance-of p2, p2, Landroid/widget/SeekBar;

    if-eqz p2, :cond_ea

    cmp-long p2, p3, v2

    if-ltz p2, :cond_ea

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    check-cast p2, Landroid/widget/SeekBar;

    .line 90
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getMax()I

    move-result p2

    int-to-long v4, p2

    cmp-long p2, p3, v4

    if-gtz p2, :cond_ea

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->view:Landroid/view/View;

    check-cast p2, Landroid/widget/SeekBar;

    .line 91
    invoke-virtual {p2}, Landroid/widget/SeekBar;->getProgress()I

    move-result p2

    int-to-long v4, p2

    cmp-long p2, p3, v4

    if-nez p2, :cond_ea

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->trackEpoch:J

    cmp-long p2, p2, v2

    if-ltz p2, :cond_ea

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;->trackEpoch:J

    .line 92
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->currentDisplayTrackEpoch()J

    move-result-wide v2

    cmp-long p0, p2, v2

    if-nez p0, :cond_ea

    :cond_e3
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result p0

    if-eqz p0, :cond_ea

    goto :goto_eb

    :cond_ea
    const/4 v1, 0x0

    .line 81
    :goto_eb
    return v1
.end method

.method private static unregisterPackages()V
    .registers 2

    .line 1639
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 1640
    :cond_11
    return-void
.end method

.method public static viewOriginCurrent(Landroid/view/View;)Z
    .registers 5

    .line 322
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2d

    if-nez p0, :cond_d

    goto :goto_2d

    .line 323
    :cond_d
    nop

    .line 324
    move v0, v2

    :goto_f
    const/16 v3, 0x20

    if-ge v0, v3, :cond_2c

    .line 325
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne p0, v3, :cond_1e

    return v1

    .line 326
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v3, p0, Landroid/view/View;

    if-nez v3, :cond_27

    return v2

    :cond_27
    check-cast p0, Landroid/view/View;

    .line 324
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 328
    :cond_2c
    return v2

    .line 322
    :cond_2d
    :goto_2d
    return v2
.end method
