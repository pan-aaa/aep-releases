.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;,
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

.field public static final SEEK:I = 0x5

.field private static final SOURCE_VIEWS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;",
            ">;"
        }
    .end annotation
.end field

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

    .line 34
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    .line 35
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    .line 281
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    .line 282
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    .line 283
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    .line 290
    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    sput-wide v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 291
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    .line 292
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 299
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    .line 303
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    .line 304
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    .line 305
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS_ORDER:Ljava/util/concurrent/atomic/AtomicLong;

    .line 309
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    .line 310
    const/16 v0, 0x1e

    new-array v0, v0, [Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    .line 316
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    .line 590
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->DIAGNOSTIC_LANE:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 593
    const-string v0, "\u5a92\u4f53\u4fe1\u606f\u672a\u8fde\u63a5"

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 596
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 598
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 620
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static acceptObservation(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z
    .registers 16

    .line 1143
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1144
    const/4 v1, 0x0

    if-eqz p0, :cond_143

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v2, :cond_143

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->seedPermitted(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0

    if-eqz v0, :cond_143

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1145
    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_143

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez v0, :cond_23

    goto/16 :goto_143

    .line 1146
    :cond_23
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 1147
    nop

    .line 1149
    const/4 v4, 0x0

    :try_start_27
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_42

    if-eqz v3, :cond_33

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->seedContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)Z

    move-result v0
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_31} :catch_dc
    .catchall {:try_start_27 .. :try_end_31} :catchall_d9

    if-nez v0, :cond_42

    .line 1164
    :cond_33
    nop

    .line 1165
    nop

    .line 1167
    nop

    .line 1168
    if-eqz v3, :cond_3b

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_3b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    nop

    .line 1149
    return v1

    .line 1150
    :cond_42
    :try_start_42
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 1151
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v8

    const-string v0, "\u6b63\u5728\u4ea4\u8fd8\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1152
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    invoke-direct {v9, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    iget v10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    iget-wide v13, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    invoke-direct/range {v5 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V
    :try_end_65
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_65} :catch_dc
    .catchall {:try_start_42 .. :try_end_65} :catchall_d9

    .line 1153
    :try_start_65
    sput-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1154
    invoke-virtual {v5, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectContinuedObserved(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1155
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-nez v0, :cond_92

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-eqz v0, :cond_92

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_90

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    if-ne v3, v0, :cond_92

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    .line 1156
    invoke-virtual {v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result v0
    :try_end_8e
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_8e} :catch_d7
    .catchall {:try_start_65 .. :try_end_8e} :catchall_114

    if-eqz v0, :cond_92

    :cond_90
    move v0, v2

    goto :goto_93

    :cond_92
    move v0, v1

    .line 1157
    :goto_93
    if-nez v0, :cond_bd

    .line 1164
    nop

    .line 1165
    :try_start_96
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_99
    .catchall {:try_start_96 .. :try_end_99} :catchall_ab

    .line 1167
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v5, :cond_9f

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_9f
    if-eqz v3, :cond_a4

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_a4
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    nop

    .line 1157
    return v1

    .line 1167
    :catchall_ab
    move-exception v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_b2

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_b2
    if-eqz v3, :cond_b7

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_b7
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    throw v0

    .line 1158
    :cond_bd
    :try_start_bd
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1159
    if-eqz v3, :cond_c5

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->commitContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1160
    :cond_c5
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v0, :cond_cb

    move v0, v2

    goto :goto_cc

    :cond_cb
    move v0, v1

    :goto_cc
    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1161
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V
    :try_end_d5
    .catch Ljava/lang/RuntimeException; {:try_start_bd .. :try_end_d5} :catch_d7
    .catchall {:try_start_bd .. :try_end_d5} :catchall_114

    .line 1164
    nop

    .line 1161
    return v2

    .line 1162
    :catch_d7
    move-exception v0

    goto :goto_de

    .line 1164
    :catchall_d9
    move-exception v0

    move-object v5, v4

    goto :goto_115

    .line 1162
    :catch_dc
    move-exception v0

    move-object v5, v4

    :goto_de
    const/16 v0, 0x2d

    const/16 v2, 0xf

    :try_start_e2
    invoke-static {v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V
    :try_end_e5
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_114

    .line 1164
    nop

    .line 1165
    if-eqz v5, :cond_100

    :try_start_e8
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_ec

    goto :goto_100

    .line 1167
    :catchall_ec
    move-exception v0

    if-eqz v5, :cond_f5

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_f5

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_f5
    if-eqz v3, :cond_fa

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_fa
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    throw v0

    .line 1167
    :cond_100
    :goto_100
    if-eqz v5, :cond_108

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, v5, :cond_108

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_108
    if-eqz v3, :cond_10d

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_10d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    nop

    .line 1162
    return v1

    .line 1164
    :catchall_114
    move-exception v0

    .line 1165
    :goto_115
    if-eqz v5, :cond_12f

    :try_start_117
    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_11a
    .catchall {:try_start_117 .. :try_end_11a} :catchall_11b

    goto :goto_12f

    .line 1167
    :catchall_11b
    move-exception v0

    if-eqz v5, :cond_124

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_124

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_124
    if-eqz v3, :cond_129

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_129
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    throw v0

    .line 1167
    :cond_12f
    :goto_12f
    if-eqz v5, :cond_137

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v5, :cond_137

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1168
    :cond_137
    if-eqz v3, :cond_13c

    invoke-virtual {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearContinued(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1169
    :cond_13c
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1170
    nop

    .line 1172
    throw v0

    .line 1145
    :cond_143
    :goto_143
    return v1
.end method

.method static synthetic access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static synthetic access$1000()J
    .registers 2

    .line 29
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    return-wide v0
.end method

.method static synthetic access$104()J
    .registers 4

    .line 29
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->nextCardEpoch:J

    return-wide v0
.end method

.method static synthetic access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method static synthetic access$1200()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/String;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1402(J)J
    .registers 2

    .line 29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    return-wide p0
.end method

.method static synthetic access$1502(I)I
    .registers 1

    .line 29
    sput p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    return p0
.end method

.method static synthetic access$1602(J)J
    .registers 2

    .line 29
    sput-wide p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    return-wide p0
.end method

.method static synthetic access$1700()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object v0
.end method

.method static synthetic access$1702(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    return-object p0
.end method

.method static synthetic access$1800()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    return-void
.end method

.method static synthetic access$1900()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    return-object v0
.end method

.method static synthetic access$200()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    return-void
.end method

.method static synthetic access$2000(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$2100()Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    return-object v0
.end method

.method static synthetic access$2200()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    return-void
.end method

.method static synthetic access$2300()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return-void
.end method

.method static synthetic access$2400(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 1

    .line 29
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void
.end method

.method static synthetic access$2500()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$2600()Landroid/media/MediaMetadata;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object v0
.end method

.method static synthetic access$2602(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    return-object p0
.end method

.method static synthetic access$2702(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    return-object p0
.end method

.method static synthetic access$2800(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 4

    .line 29
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->onRealOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    return-void
.end method

.method static synthetic access$2900(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V
    .registers 5

    .line 29
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticSink(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/Object;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$3002(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    return-object p0
.end method

.method static synthetic access$3102(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    return-object p0
.end method

.method static synthetic access$3202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 29
    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3300()V
    .registers 0

    .line 29
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return-void
.end method

.method static synthetic access$400()[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    return-object v0
.end method

.method static synthetic access$500()Ljava/lang/Runnable;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$702(Z)Z
    .registers 1

    .line 29
    sput-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    return p0
.end method

.method static synthetic access$800()Ljava/lang/Object;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$900()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 29
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS_ORDER:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method private static activityOf(Landroid/view/View;)Landroid/app/Activity;
    .registers 5

    .line 89
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 90
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 91
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    .line 92
    const/4 v2, 0x0

    :goto_e
    const/16 v3, 0x8

    if-ge v2, v3, :cond_32

    if-eqz p0, :cond_32

    .line 93
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v3}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1d

    return-object v0

    .line 94
    :cond_1d
    instance-of v3, p0, Landroid/app/Activity;

    if-eqz v3, :cond_24

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 95
    :cond_24
    instance-of v3, p0, Landroid/content/ContextWrapper;

    if-nez v3, :cond_29

    return-object v0

    .line 96
    :cond_29
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    .line 92
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 98
    :cond_32
    return-object v0
.end method

.method static admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 5

    .line 514
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 515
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

    .line 516
    :cond_19
    return-void
.end method

.method public static allowOemInfo(Ljava/lang/Object;)Z
    .registers 9

    .line 1385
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

    .line 1386
    :cond_14
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v5

    if-eqz v5, :cond_1f

    const/4 p0, 0x2

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4

    .line 1388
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

    .line 1389
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->allowOemMetadata(I)Z

    move-result v5

    .line 1390
    if-eqz v5, :cond_37

    move v6, v4

    goto :goto_38

    :cond_37
    const/4 v6, 0x3

    :goto_38
    invoke-static {v3, v6, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    .line 1391
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1392
    if-eqz v5, :cond_53

    if-eqz v6, :cond_53

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v7, p0, :cond_53

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v6

    if-eqz v6, :cond_53

    .line 1394
    const/4 v6, 0x0

    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1395
    const/16 v6, 0x17

    invoke-static {v6, p0, v4, v4, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 1397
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

    .line 1398
    return v5

    .line 1400
    :catch_60
    move-exception p0

    const/4 p0, 0x4

    invoke-static {v3, p0, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v4
.end method

.method public static allowOemMetadata(I)Z
    .registers 2

    .line 1376
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 1377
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

    .line 1376
    :goto_1f
    return p0
.end method

.method public static allowOemSource(I)Z
    .registers 3

    .line 1380
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 1381
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->permitsAnonymousOem()Z

    move-result p0

    if-eqz p0, :cond_20

    if-eqz v1, :cond_1e

    .line 1382
    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_20

    :cond_1e
    const/4 p0, 0x1

    goto :goto_21

    :cond_20
    const/4 p0, 0x0

    .line 1381
    :goto_21
    return p0
.end method

.method private static attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 3

    .line 654
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_8

    return-void

    .line 656
    :cond_8
    const/16 v0, 0x33

    :try_start_a
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 657
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    .line 658
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshDirectory()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 659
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

    .line 660
    :cond_40
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_49

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_49
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 661
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V
    :try_end_4f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_a .. :try_end_4f} :catch_51

    .line 662
    nop

    .line 663
    return-void

    .line 662
    :catch_51
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static beforeSelect(I)V
    .registers 10

    .line 690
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

    .line 691
    :cond_29
    const/4 v3, 0x0

    sput-boolean v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 692
    if-nez v2, :cond_3f

    if-nez p0, :cond_37

    goto :goto_3f

    :cond_37
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown source handle"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 693
    :cond_3f
    :goto_3f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 694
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

    .line 695
    :cond_5f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 696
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

    .line 697
    :cond_7c
    if-nez v2, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v0, v1

    :goto_80
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 698
    const/16 v0, 0x12

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v6, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 699
    if-eqz v2, :cond_9d

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_9d

    const/16 v0, 0x18

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 700
    :cond_9d
    if-eqz v2, :cond_ae

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_ae

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v0, :cond_ae

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 701
    :cond_ae
    invoke-static {v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 702
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_bc

    invoke-static {v0, p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;II)V

    .line 703
    :cond_bc
    if-nez v2, :cond_bf

    return-void

    .line 706
    :cond_bf
    :try_start_bf
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 707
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

    .line 708
    nop

    .line 709
    return-void

    .line 708
    :catch_d8
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 697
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

    .line 1336
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method

.method public static beginSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 2

    .line 1323
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1324
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_24

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-nez p0, :cond_14

    goto :goto_24

    .line 1325
    :cond_14
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginSeek()V

    const/4 p0, 0x1

    return p0

    .line 1324
    :cond_24
    :goto_24
    const/4 p0, 0x0

    return p0
.end method

.method static beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J
    .registers 3

    .line 1230
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1231
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_1b

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    goto :goto_25

    .line 1232
    :cond_1b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->beginRejected(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)J

    move-result-wide v0

    .line 1231
    :goto_25
    return-wide v0
.end method

.method public static bind(Ljava/lang/Object;)V
    .registers 4

    .line 627
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 628
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    const/16 p0, 0x2d

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void

    .line 629
    :cond_11
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 630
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

    .line 631
    :cond_2d
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 632
    const/16 v2, 0x33

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 633
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    .line 634
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    .line 650
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    const/4 p0, 0x0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->constructing:Z

    .line 651
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_60

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachCard(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 652
    :cond_60
    return-void
.end method

.method static browserRouteAttached(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 4

    .line 1198
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1199
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1200
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0, p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result p1

    if-nez p1, :cond_e

    return-void

    .line 1201
    :cond_e
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p0

    .line 1202
    if-eqz p0, :cond_17

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 1203
    :cond_17
    return-void
.end method

.method static browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V
    .registers 5

    .line 1206
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p0, :cond_24

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_24

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_24

    .line 1207
    :cond_f
    if-eqz p1, :cond_1e

    .line 1208
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1209
    if-eqz p3, :cond_23

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->tokenDestroyed(Landroid/media/session/MediaSession$Token;)V

    goto :goto_23

    .line 1210
    :cond_1e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->uiFailed(Z)V

    .line 1211
    :cond_23
    :goto_23
    return-void

    .line 1206
    :cond_24
    :goto_24
    return-void
.end method

.method private static cancelSeek()V
    .registers 3

    .line 1339
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 1340
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 1341
    if-eqz v0, :cond_24

    :try_start_12
    const-string v1, "isDragSeekBar"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_1c} :catch_1d

    goto :goto_24

    .line 1342
    :catch_1d
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_24
    :goto_24
    nop

    .line 1343
    return-void
.end method

.method static capabilitySummary(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 2

    .line 1284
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

    .line 169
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

    .line 166
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 167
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

    .line 151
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

    .line 500
    const/4 v1, 0x0

    if-eqz p0, :cond_65

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->running:Z

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->callback:Ljava/lang/Object;

    if-ne v0, p1, :cond_65

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    if-eq v0, p2, :cond_10

    goto :goto_65

    .line 502
    :cond_10
    :try_start_10
    const-string p2, "com.hozonauto.netahome.dockcard.media.MediaStatusManager"

    invoke-static {p2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p2

    const-string v0, "getInstance"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 503
    invoke-virtual {p2, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p2, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 504
    const-string p2, "mIAudioSourceCallback"

    invoke-static {v4, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, p1, :cond_60

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "audioConnected"

    .line 505
    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3c

    goto :goto_60

    .line 506
    :cond_3c
    const-string p2, "mIAudioSourceInfoInterface"

    invoke-static {v4, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 507
    instance-of p2, v6, Landroid/os/IInterface;

    if-nez p2, :cond_47

    return-object v1

    .line 508
    :cond_47
    move-object p2, v6

    check-cast p2, Landroid/os/IInterface;

    invoke-interface {p2}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v7

    .line 509
    if-eqz v7, :cond_5f

    invoke-interface {v7}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p2

    if-nez p2, :cond_57

    goto :goto_5f

    .line 510
    :cond_57
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/os/IBinder;)V
    :try_end_5e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_5e} :catch_63
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_5e} :catch_61

    return-object v2

    .line 509
    :cond_5f
    :goto_5f
    return-object v1

    .line 505
    :cond_60
    :goto_60
    return-object v1

    .line 511
    :catch_61
    move-exception v0

    goto :goto_64

    :catch_63
    move-exception v0

    :goto_64
    return-object v1

    .line 500
    :cond_65
    :goto_65
    return-object v1
.end method

.method static captureOemDisplay(Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;
    .registers 3

    .line 497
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

    .line 154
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

    .line 60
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

    .line 101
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

    .line 102
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_26

    goto :goto_46

    .line 103
    :cond_26
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 104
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

    .line 102
    :cond_46
    :goto_46
    return v0
.end method

.method private static clear(Ljava/lang/String;)V
    .registers 4

    .line 1255
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 1256
    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1257
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {p0, v0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticSink(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 1258
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_23

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 1259
    :cond_23
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1260
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 1261
    return-void
.end method

.method private static closeBrowser()V
    .registers 1

    .line 1245
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    :cond_c
    return-void
.end method

.method static commitStrictAppRoute(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V
    .registers 22

    .line 1236
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1237
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v0, p2, :cond_3a

    if-eqz p2, :cond_3a

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_3a

    .line 1240
    :cond_10
    invoke-static/range {p4 .. p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 1241
    const/4 v0, 0x5

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-wide v1, p0

    move-object v3, p2

    move-object/from16 v4, p5

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    return-void

    .line 1243
    :cond_21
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

    .line 1244
    return-void

    .line 1238
    :cond_3a
    :goto_3a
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

    .line 140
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

.method private static continuity(II)V
    .registers 14

    .line 277
    nop

    .line 278
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->current()Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    .line 279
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

    .line 277
    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    move v0, p0

    move v1, p1

    invoke-static/range {v0 .. v11}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->continuity(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJJI)V

    .line 280
    return-void
.end method

.method public static control(III)V
    .registers 5

    .line 1366
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1367
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$7;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$7;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;III)V

    .line 1371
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

    .line 1372
    :goto_1c
    return-void
.end method

.method static currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 1

    .line 59
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    return-object v0
.end method

.method static delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z
    .registers 6

    .line 1175
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, p0, :cond_44

    if-eqz p0, :cond_44

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result v0

    if-eqz v0, :cond_44

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p3, v0, :cond_44

    .line 1176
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

    .line 1177
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    if-nez p1, :cond_44

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-eqz p1, :cond_44

    iget p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 1178
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_44

    goto :goto_45

    :cond_44
    const/4 v0, 0x0

    .line 1175
    :goto_45
    return v0
.end method

.method private static deliverPendingOem()V
    .registers 12

    .line 841
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 843
    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v1

    :try_start_6
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    monitor-exit v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_16a

    .line 844
    if-nez v2, :cond_c

    return-void

    .line 845
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v3, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->at:J

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x2710

    sub-long/2addr v3, v0

    .line 847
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

    .line 848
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

    .line 849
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

    .line 850
    :goto_5c
    invoke-static {v2, v7, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 851
    const/4 v6, 0x0

    if-eqz v8, :cond_7a

    .line 852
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

    .line 853
    invoke-static {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 854
    const/16 v0, 0xf

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 852
    :catchall_77
    move-exception v0

    :try_start_78
    monitor-exit v10
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    throw v0

    .line 856
    :cond_7a
    move-wide v10, v3

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 857
    if-eqz v4, :cond_13e

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-nez v0, :cond_87

    goto/16 :goto_13e

    .line 866
    :cond_87
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 867
    :try_start_8a
    iget-wide v10, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v10, v11, v9, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->delivery(JII)V
    :try_end_8f
    .catchall {:try_start_8a .. :try_end_8f} :catchall_90

    goto :goto_91

    :catchall_90
    move-exception v0

    .line 868
    :goto_91
    :try_start_91
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v8, 0x5

    if-eq v0, v2, :cond_9b

    invoke-static {v2, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    monitor-exit v3

    return-void

    .line 869
    :cond_9b
    sput-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 870
    monitor-exit v3
    :try_end_9e
    .catchall {:try_start_91 .. :try_end_9e} :catchall_13b

    .line 871
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 872
    const/4 v3, 0x7

    if-nez v0, :cond_b0

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 873
    :cond_b0
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v6

    .line 874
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

    .line 875
    :goto_c0
    if-nez v6, :cond_cd

    const/16 v0, 0x8

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v3, v0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return-void

    .line 876
    :cond_cd
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_d9

    const/16 v0, 0x9

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 877
    :cond_d9
    iget-boolean v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->displayRequired:Z

    const/16 v3, 0xa

    if-eqz v0, :cond_fd

    .line 878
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

    if-nez v0, :cond_119

    .line 879
    :cond_f9
    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 883
    :cond_fd
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v6

    invoke-virtual {v4, v0, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->acceptsOem(IZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result v0

    if-nez v0, :cond_10d

    invoke-static {v2, v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 884
    :cond_10d
    iget v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v4, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followOem(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;I)Z

    move-result v0

    if-nez v0, :cond_119

    invoke-static {v2, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 886
    :cond_119
    invoke-static {v2, v8, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 887
    const/16 v0, 0xd

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 888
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

    .line 889
    return-void

    .line 870
    :catchall_13b
    move-exception v0

    :try_start_13c
    monitor-exit v3
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13b

    throw v0

    .line 858
    :cond_13e
    :goto_13e
    :try_start_13e
    iget-wide v0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v0, v1, v9, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->delivery(JII)V
    :try_end_143
    .catchall {:try_start_13e .. :try_end_143} :catchall_144

    goto :goto_145

    :catchall_144
    move-exception v0

    .line 859
    :goto_145
    const/4 v0, 0x4

    invoke-static {v2, v7, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 860
    const/16 v0, 0x14

    iget v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {v0, v1, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 861
    const-class v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v3

    .line 862
    :try_start_153
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    if-ne v0, v2, :cond_165

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v10, v11}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 863
    :cond_165
    monitor-exit v3

    .line 864
    return-void

    .line 863
    :catchall_167
    move-exception v0

    monitor-exit v3
    :try_end_169
    .catchall {:try_start_153 .. :try_end_169} :catchall_167

    throw v0

    .line 843
    :catchall_16a
    move-exception v0

    :try_start_16b
    monitor-exit v1
    :try_end_16c
    .catchall {:try_start_16b .. :try_end_16c} :catchall_16a

    throw v0
.end method

.method public static desktopCreated(Landroid/app/Activity;)V
    .registers 6

    .line 63
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 64
    if-eqz p0, :cond_7c

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_7c

    .line 65
    :cond_12
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_1f

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    :cond_1f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 66
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    .line 67
    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const-wide/16 v1, -0x1

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v3, -0x1

    sput v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 68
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

    .line 69
    :try_start_55
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lifecycleGap()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5a

    :catchall_59
    move-exception v1

    .line 70
    :goto_5a
    :try_start_5a
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 71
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

    .line 72
    :try_start_71
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->warm(Landroid/content/Context;)V
    :try_end_76
    .catchall {:try_start_71 .. :try_end_76} :catchall_77

    goto :goto_78

    :catchall_77
    move-exception p0

    .line 73
    :goto_78
    :try_start_78
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->registerPackages()V
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7b} :catch_7d

    goto :goto_7e

    .line 64
    :cond_7c
    :goto_7c
    return-void

    .line 74
    :catch_7d
    move-exception p0

    :goto_7e
    nop

    .line 75
    return-void
.end method

.method public static desktopDestroyed(Landroid/app/Activity;)V
    .registers 4

    .line 78
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 79
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_8

    return-void

    .line 80
    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result p0

    if-nez p0, :cond_16

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->rejectedDestroy()V

    return-void

    .line 81
    :cond_16
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 82
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 83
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

    .line 84
    :try_start_4e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->lifecycleGap()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_53

    :catchall_52
    move-exception p0

    .line 85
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

    .line 86
    :catch_5d
    move-exception p0

    :goto_5e
    nop

    .line 87
    return-void
.end method

.method static desktopLost(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 2

    .line 270
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_5

    return-void

    .line 271
    :cond_5
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->unregisterPackages()V

    .line 272
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->clear()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 273
    return-void
.end method

.method static diagnosticHelper()Ljava/lang/Object;
    .registers 2

    .line 729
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

    .line 1248
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1249
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1250
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->DIAGNOSTIC_LANE:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 1251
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

    .line 1252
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

    .line 1250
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

    .line 1253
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

    .line 665
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 666
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    return-void

    .line 667
    :cond_a
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_13

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->membership(Ljava/util/Set;)V

    .line 668
    :cond_13
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 669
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

    .line 670
    :goto_30
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->restoredId(Ljava/lang/Object;I)I

    move-result p0

    .line 671
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoreSelection(I)V

    .line 672
    return-void
.end method

.method static directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 179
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

    .line 824
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->dispatchNative(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static dragging()Z
    .registers 1

    .line 1337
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

    .line 356
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 357
    :cond_7
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 358
    :try_start_a
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueueContextCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v1

    if-nez v1, :cond_12

    monitor-exit v0

    return-void

    .line 359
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

    .line 360
    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    aget-object p2, p2, v1

    .line 361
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

    .line 362
    :cond_3f
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE:[Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;

    invoke-direct {p2, p0, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Ljava/lang/Runnable;)V

    aput-object p2, p1, v1

    .line 363
    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    if-nez p0, :cond_55

    sput-boolean v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemQueuePosted:Z

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_QUEUE_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 364
    :cond_55
    monitor-exit v0

    .line 365
    return-void

    .line 364
    :catchall_57
    move-exception p0

    monitor-exit v0
    :try_end_59
    .catchall {:try_start_a .. :try_end_59} :catchall_57

    throw p0
.end method

.method public static enterOemCallback(Ljava/lang/Object;I)Ljava/lang/Object;
    .registers 5

    .line 378
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 379
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    if-eq v1, v2, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 380
    :goto_15
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    if-nez v0, :cond_1c

    if-eqz v1, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 p0, 0x0

    :goto_1d
    invoke-direct {v2, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;-><init>(Ljava/lang/Object;I)V

    .line 381
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 382
    return-object v0
.end method

.method public static exitOemCallback(Ljava/lang/Object;)V
    .registers 2

    .line 385
    if-nez p0, :cond_8

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    goto :goto_f

    :cond_8
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 386
    :goto_f
    return-void
.end method

.method static explicitObservationUpgraded(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 3

    .line 1217
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1218
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eq v0, p0, :cond_8

    return-void

    .line 1219
    :cond_8
    const/16 p0, 0x33

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 1220
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1221
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1222
    const-string v0, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    if-eqz p0, :cond_2a

    :try_start_1e
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_2a

    .line 1223
    :catchall_22
    move-exception p0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    throw p0

    :cond_2a
    :goto_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1224
    return-void
.end method

.method private static finishSeek(Landroid/widget/SeekBar;)Z
    .registers 6

    .line 1345
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1346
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

    .line 1347
    :goto_1b
    if-eqz v2, :cond_4f

    .line 1348
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 1349
    if-eqz v3, :cond_36

    :try_start_25
    const-string v4, "isDragSeekBar"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v3, v4, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_25 .. :try_end_2e} :catch_2f

    goto :goto_36

    .line 1350
    :catch_2f
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_36
    :goto_36
    nop

    .line 1351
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

    .line 1353
    :cond_4f
    return v2
.end method

.method public static finishSeekFor(Ljava/lang/Object;Landroid/widget/SeekBar;)Z
    .registers 5

    .line 1328
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1329
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_47

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    .line 1330
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_21

    goto :goto_47

    .line 1331
    :cond_21
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_43

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_43

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekOrigin:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_36

    goto :goto_43

    .line 1334
    :cond_36
    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seekView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->finishSeek(Landroid/widget/SeekBar;)Z

    move-result p0

    return p0

    .line 1332
    :cond_43
    :goto_43
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    return v2

    .line 1330
    :cond_47
    :goto_47
    return v2
.end method

.method static followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 2

    .line 726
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

    .line 1086
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1087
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

    .line 1088
    :cond_1d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x1

    if-ne p0, p1, :cond_27

    return v2

    .line 1089
    :cond_27
    :try_start_27
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_2a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_27 .. :try_end_2a} :catch_2d
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    return v2

    .line 1090
    :catch_2b
    move-exception p0

    goto :goto_2e

    :catch_2d
    move-exception p0

    .line 1091
    :goto_2e
    const/16 p0, 0x12

    invoke-static {p0, p1, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v1

    .line 1087
    :cond_34
    :goto_34
    return v1
.end method

.method static followOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 7

    .line 551
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 552
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 553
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

    .line 554
    :cond_1e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 555
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne v2, p1, :cond_2a

    return v1

    .line 557
    :cond_2a
    :try_start_2a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 558
    invoke-static {v0, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 559
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 560
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    invoke-direct {v4, p0, p1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 562
    invoke-static {p0, p1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->restoreForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2a .. :try_end_3f} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_3f} :catch_40

    .line 563
    return v1

    .line 565
    :catch_40
    move-exception p0

    goto :goto_43

    :catch_42
    move-exception p0

    .line 566
    :goto_43
    const/16 p0, 0x12

    invoke-static {p0, p1, v3, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v3

    .line 553
    :cond_49
    :goto_49
    return v3
.end method

.method static followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z
    .registers 13

    .line 957
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 958
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->nextRouteSequence()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 959
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    .line 960
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    const/4 v8, 0x0

    if-nez v0, :cond_1c

    const/4 v7, 0x1

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 961
    :cond_1c
    move-object v3, p1

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_28

    const/4 v7, 0x2

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 962
    :cond_28
    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->permits(Landroid/media/session/MediaController;)Z

    move-result p1

    if-nez p1, :cond_33

    const/4 v7, 0x3

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 963
    :cond_33
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    const/4 v0, 0x1

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p1, :cond_59

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-eqz p1, :cond_59

    const/4 v7, 0x4

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v0

    .line 965
    :cond_59
    sget-boolean p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-nez p1, :cond_7c

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne p1, v7, :cond_7c

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p1, :cond_7c

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {p1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->matchesToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-eqz p1, :cond_7c

    const/4 v7, 0x5

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v0

    .line 968
    :cond_7c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_92

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selectedIntent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-eqz p1, :cond_92

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    const/4 v7, 0x6

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    return v8

    .line 969
    :cond_92
    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    .line 971
    :try_start_96
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 972
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 973
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    .line 974
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;

    invoke-direct {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;-><init>()V

    invoke-direct {v0, v7, v3, p1, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 985
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 986
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    if-nez p1, :cond_d0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_d0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 987
    :cond_d0
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p1

    xor-int/lit8 p2, p1, 0x1

    if-nez p1, :cond_dd

    const/16 p1, 0x8

    goto :goto_de

    :cond_dd
    const/4 p1, 0x7

    :goto_de
    move v7, p1

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    :try_end_e2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_96 .. :try_end_e2} :catch_e5
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_e2} :catch_e3

    return p2

    .line 988
    :catch_e3
    move-exception v0

    goto :goto_e6

    :catch_e5
    move-exception v0

    .line 989
    :goto_e6
    const/16 v7, 0x9

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V

    .line 990
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const/16 p0, 0x12

    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p0, p1, v8, v8, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    return v8
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 914
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    .line 915
    return-void
.end method

.method private static followSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 918
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 919
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 920
    const-string v1, "iconList"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 921
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_11d

    .line 922
    nop

    .line 923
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

    .line 924
    :goto_44
    if-eqz v3, :cond_115

    .line 925
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 926
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 927
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    sput-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 928
    if-nez p2, :cond_69

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancel()V

    goto :goto_6e

    :cond_69
    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p2, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->cancelForDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)V

    .line 929
    :goto_6e
    const-wide/16 v6, -0x1

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    .line 930
    const/4 p2, -0x1

    sput p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 931
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 p2, 0x1

    sput-boolean p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    .line 932
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-boolean p2, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    const/4 v4, 0x2

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->selected(I)V

    .line 933
    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v6, :cond_8e

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v6, p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 934
    :cond_8e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->onNativeIngress()V

    .line 935
    invoke-static {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 936
    const-string v2, "\u7b49\u5f85\u65b0\u97f3\u6e90\u7684\u5b9e\u9645\u5a92\u4f53\u4fe1\u606f"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 938
    invoke-interface {v1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1, v5, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 939
    if-eqz p1, :cond_a6

    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0, p1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->persist(Ljava/lang/Object;II)V

    .line 940
    :cond_a6
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 941
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p1

    if-nez p1, :cond_111

    .line 942
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->manager()Ljava/lang/Object;

    move-result-object p1

    .line 943
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "mCurrentMode"

    invoke-static {p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 944
    new-array v0, p2, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v1, v0, v5

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "removeMediaInfo"

    invoke-static {p1, v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 945
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 947
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 948
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v1, p2, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v5

    const-string v2, "updateEmptyView"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 949
    invoke-virtual {v0, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    iget p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 950
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    sput-wide p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p1

    sput-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 951
    const/16 p1, 0x15

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {p1, p0, v5, v5, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 953
    :cond_111
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->refreshOwner()V

    .line 954
    return-void

    .line 924
    :cond_115
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Source no longer joined"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 921
    :cond_11d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Source list bound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static followTokenValid(Landroid/media/session/MediaController;)Z
    .registers 3

    .line 891
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 892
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

    .line 903
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_41

    sget-boolean p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    if-eqz p0, :cond_41

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    if-nez p0, :cond_f

    goto :goto_41

    .line 904
    :cond_f
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_18

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->returnObservationBeforeRetirement()V

    .line 905
    :cond_18
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 906
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 907
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 908
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u7b49\u5f85\u660e\u786e\u64ad\u653e\u4f1a\u8bdd"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 909
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 910
    return-void

    .line 903
    :cond_41
    :goto_41
    return-void
.end method

.method static followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 2

    .line 723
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

    .line 190
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 191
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

    .line 192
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

    .line 191
    :goto_34
    return v0
.end method

.method private static grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 6

    .line 994
    const-wide/16 v0, -0x1

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v2, -0x1

    sput v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 995
    if-eqz p0, :cond_45

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_45

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-nez v0, :cond_16

    goto :goto_45

    .line 997
    :cond_16
    :try_start_16
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    .line 998
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-wide v1, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 999
    if-ltz v0, :cond_43

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-ltz p0, :cond_43

    .line 1000
    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1001
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J
    :try_end_41
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_41} :catch_42
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_41} :catch_42

    goto :goto_43

    .line 1003
    :catch_42
    move-exception p0

    :cond_43
    :goto_43
    nop

    .line 1004
    return-void

    .line 995
    :cond_45
    :goto_45
    return-void
.end method

.method public static handleClick(Ljava/lang/Object;Landroid/view/View;)Z
    .registers 6

    .line 1305
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_cc

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_cc

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_cc

    .line 1306
    :cond_17
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_25

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-nez p0, :cond_25

    return v0

    .line 1307
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_cb

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p0

    if-eqz p0, :cond_31

    goto/16 :goto_cb

    .line 1308
    :cond_31
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->isRootOrCover(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_5a

    .line 1309
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->grantExplicitRecovery(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1310
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p1, :cond_4f

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p1, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1311
    :cond_4f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    .line 1312
    goto/16 :goto_ca

    .line 1313
    :cond_5a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_play_pause"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    const/4 v2, 0x3

    if-eqz p0, :cond_7e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 1314
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    if-eqz p1, :cond_79

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result p1

    if-ne p1, v2, :cond_79

    const/4 p1, 0x2

    goto :goto_7a

    :cond_79
    move p1, v1

    .line 1313
    :goto_7a
    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 1315
    :cond_7e
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v3, "dock_card_btn_next"

    invoke-virtual {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_92

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 1316
    :cond_92
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v2, "dock_card_btn_previous"

    invoke-virtual {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a7

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 p1, 0x4

    invoke-static {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->control(III)V

    goto :goto_ca

    .line 1317
    :cond_a7
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    const-string v0, "dock_card_btn_loop"

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    const-string v0, "dock_card_btn_list"

    if-nez p0, :cond_bb

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_ca

    .line 1318
    :cond_bb
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_ca

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v2, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->is(Landroid/view/View;Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaClick(Z)Z

    .line 1320
    :cond_ca
    :goto_ca
    return v1

    .line 1307
    :cond_cb
    :goto_cb
    return v1

    .line 1305
    :cond_cc
    :goto_cc
    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v1
.end method

.method public static helperLeaseCurrent(Ljava/lang/Object;)Z
    .registers 4

    .line 171
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 172
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_a

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    .line 173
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

    .line 174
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

    .line 175
    :goto_35
    if-nez v0, :cond_42

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_42

    const/16 p0, 0x2d

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    .line 176
    :cond_42
    return v0
.end method

.method public static holderLeaseCurrent(Ljava/lang/Object;)Z
    .registers 3

    .line 107
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 108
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

    .line 109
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

    .line 108
    :goto_2f
    return v1
.end method

.method public static holderMediaReady(Ljava/lang/Object;)Z
    .registers 1

    .line 143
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

    .line 622
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 623
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    return-void

    .line 624
    :cond_e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->startFollower()V

    .line 625
    return-void
.end method

.method private static invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 9

    .line 1116
    :try_start_0
    const-string v0, "com.hozonauto.netahome.dockcard.media.McLyricEngine"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1117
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

    .line 1118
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

    .line 1120
    :catch_41
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Lyrics invalidation ABI changed"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 1119
    :catch_4a
    move-exception p0

    .line 1120
    :goto_4b
    nop

    .line 1121
    return-void
.end method

.method static latestOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 5

    .line 826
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

    .line 146
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    if-nez p0, :cond_c

    goto :goto_1b

    .line 147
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

    .line 148
    :catch_17
    move-exception p0

    goto :goto_1a

    :catch_19
    move-exception p0

    :goto_1a
    return v1

    .line 146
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

    .line 1403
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

.method static observationOwner()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
    .registers 1

    .line 58
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    return-object v0
.end method

.method static observationRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 3

    .line 1213
    if-eqz p0, :cond_d

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->returned(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V

    .line 1214
    :cond_d
    return-void
.end method

.method public static observeOemPlaying(IZ)V
    .registers 2

    .line 821
    :try_start_0
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->observePlaying(IZ)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 822
    :goto_5
    return-void
.end method

.method static observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 6

    .line 895
    :try_start_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    .line 896
    :goto_5
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAwaitingInfo:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 897
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p0

    if-eqz p0, :cond_2f

    if-eqz v0, :cond_2f

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_16

    goto :goto_2f

    .line 898
    :cond_16
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemWaitAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    cmp-long p0, v1, v3

    if-ltz p0, :cond_26

    .line 899
    const/16 p0, 0x16

    goto :goto_28

    :cond_26
    const/16 p0, 0x15

    .line 900
    :goto_28
    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 901
    return-void

    .line 897
    :cond_2f
    :goto_2f
    return-void
.end method

.method public static observerLeaseCurrent(Ljava/lang/Object;)Z
    .registers 7

    .line 160
    instance-of v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 161
    :cond_6
    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;

    .line 162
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

    .line 163
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    const/4 v1, 0x1

    goto :goto_31

    :cond_30
    nop

    .line 162
    :goto_31
    return v1
.end method

.method public static oem(I)Z
    .registers 1

    .line 1374
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result p0

    return p0
.end method

.method public static oemAudioConnectionChanged()V
    .registers 1

    .line 388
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

    .line 454
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 455
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 456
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

    .line 457
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p2

    if-eqz p2, :cond_3d

    iget p2, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-ne p2, p1, :cond_3d

    .line 458
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p2

    if-nez p2, :cond_3d

    const/4 p2, 0x1

    invoke-static {p0, p1, v1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    if-eqz p0, :cond_3d

    .line 459
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_3d

    move v1, p2

    goto :goto_3e

    :cond_3d
    nop

    .line 456
    :goto_3e
    return v1
.end method

.method static oemContentCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 5

    .line 522
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 523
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

    .line 524
    invoke-static {p0, p1, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    if-eqz p0, :cond_1d

    move v0, v2

    goto :goto_1e

    :cond_1d
    nop

    .line 523
    :goto_1e
    return v0
.end method

.method static oemContentRestoreCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 10

    .line 464
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 465
    const/4 v0, 0x0

    if-eqz p0, :cond_bf

    invoke-static {p1, p2, p3, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemContentCommitCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p3

    if-eqz p3, :cond_bf

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget p3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 p4, 0x1

    if-ne p3, p4, :cond_bf

    .line 466
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p3

    if-nez p3, :cond_23

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p3, v1, :cond_bf

    .line 467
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

    .line 469
    invoke-static {p1, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p1

    if-eqz p1, :cond_bf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p1, :cond_bf

    .line 470
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_bf

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-nez p1, :cond_66

    goto :goto_bf

    .line 471
    :cond_66
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr v1, v3

    .line 472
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

    .line 474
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

    .line 475
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p1, p2, :cond_b8

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p3, "audioConnected"

    .line 476
    invoke-static {p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b8

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    .line 477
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

    .line 474
    :goto_b9
    return v0

    .line 478
    :catch_ba
    move-exception p0

    goto :goto_bd

    :catch_bc
    move-exception p0

    :goto_bd
    return v0

    .line 472
    :cond_be
    :goto_be
    return v0

    .line 470
    :cond_bf
    :goto_bf
    return v0
.end method

.method private static oemDisplayAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 6

    .line 408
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

    .line 518
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z

    move-result p0

    return p0
.end method

.method private static oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZZ)Z
    .registers 9

    .line 533
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 534
    const/4 v0, 0x0

    if-eqz p0, :cond_bb

    if-nez p3, :cond_e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result v1

    if-nez v1, :cond_bb

    :cond_e
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->audioEpoch:Ljava/lang/Object;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemAudioEpoch:Ljava/lang/Object;

    if-ne v1, v2, :cond_bb

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->explicitEpoch:J

    sget-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_bb

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 536
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_47

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    if-ne v1, v2, :cond_37

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemDisplayTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result v1

    if-nez v1, :cond_47

    :cond_37
    if-eqz p2, :cond_3f

    .line 537
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemAuthorityTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p2

    if-nez p2, :cond_47

    :cond_3f
    if-eqz p3, :cond_bb

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->sameOemCommittedContent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z

    move-result p1

    if-eqz p1, :cond_bb

    :cond_47
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->lease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne p1, p2, :cond_bb

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 538
    invoke-static {p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p1

    if-eqz p1, :cond_bb

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-eqz p1, :cond_bb

    .line 539
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result p1

    if-nez p1, :cond_bb

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result p1

    if-nez p1, :cond_6c

    goto :goto_bb

    .line 540
    :cond_6c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr p1, v3

    .line 541
    const-wide/16 v3, 0x0

    cmp-long p3, p1, v3

    if-ltz p3, :cond_ba

    const-wide/16 v3, 0xbb8

    cmp-long p1, p1, v3

    if-lez p1, :cond_82

    goto :goto_ba

    .line 543
    :cond_82
    :try_start_82
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceCallback"

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->callback:Ljava/lang/Object;

    if-ne p1, p2, :cond_b4

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p2, "mIAudioSourceInfoInterface"

    .line 544
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->remote:Ljava/lang/Object;

    if-ne p1, p2, :cond_b4

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    const-string p3, "audioConnected"

    .line 545
    invoke-static {p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b4

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->binder:Landroid/os/IBinder;

    .line 546
    invoke-interface {p0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result p0
    :try_end_b0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_82 .. :try_end_b0} :catch_b8
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_b0} :catch_b6

    if-eqz p0, :cond_b4

    move v0, v2

    goto :goto_b5

    :cond_b4
    nop

    .line 543
    :goto_b5
    return v0

    .line 547
    :catch_b6
    move-exception p0

    goto :goto_b9

    :catch_b8
    move-exception p0

    :goto_b9
    return v0

    .line 541
    :cond_ba
    :goto_ba
    return v0

    .line 539
    :cond_bb
    :goto_bb
    return v0
.end method

.method static oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 2

    .line 416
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

    .line 404
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->order:J

    return-wide v0
.end method

.method static oemDisplayProofRequired(Ljava/lang/Object;I)Z
    .registers 4

    .line 493
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_INGRESS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 494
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

    .line 405
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    return-wide v0
.end method

.method static oemDisplayStamp(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 406
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static oemDisplaySuperseded(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 5

    .line 481
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOemIngress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    .line 482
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

    .line 414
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

    .line 419
    const/4 v0, 0x0

    if-eqz p0, :cond_52

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_52

    if-nez p1, :cond_d

    goto :goto_52

    .line 420
    :cond_d
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayIsNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    return p0

    .line 421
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

    .line 419
    :cond_52
    :goto_52
    return v0
.end method

.method static oemMetadataStampCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)Z
    .registers 5

    .line 449
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_1f

    if-eqz p0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p2, v0, :cond_1d

    .line 450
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

    .line 449
    :goto_20
    return p0
.end method

.method private static oemQueueContextCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 8

    .line 343
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 344
    if-nez p0, :cond_7

    const-wide/16 v0, -0x1

    goto :goto_10

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr v0, v2

    .line 345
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

    .line 350
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 351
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

    .line 352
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

    .line 353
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

    .line 429
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 430
    const/4 v0, 0x0

    if-eqz p0, :cond_41

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, p3, :cond_41

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p3

    if-eqz p3, :cond_41

    .line 431
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p3

    if-eqz p3, :cond_41

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 432
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_2a

    goto :goto_41

    .line 433
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->at:J

    sub-long/2addr p1, v1

    .line 434
    const-wide/16 v1, 0x0

    cmp-long p0, p1, v1

    if-ltz p0, :cond_40

    const-wide/16 v1, 0xbb8

    cmp-long p0, p1, v1

    if-gtz p0, :cond_40

    move v0, p3

    :cond_40
    return v0

    .line 432
    :cond_41
    :goto_41
    return v0
.end method

.method public static onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 9

    .line 732
    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayProofRequired(Ljava/lang/Object;I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    .line 733
    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureOemDisplay(Ljava/lang/Object;I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    move-result-object v0

    .line 734
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    invoke-static {v0, p2, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->enqueueOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZLjava/lang/Runnable;)V

    .line 737
    return-void

    .line 740
    :cond_16
    :try_start_16
    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter v0
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_84

    .line 741
    :try_start_19
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 742
    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-direct {v3, p0, p1, p2, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILandroid/view/View;)V

    sput-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 743
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 v3, 0x1

    invoke-static {p0, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V
    :try_end_30
    .catchall {:try_start_19 .. :try_end_30} :catchall_81

    .line 744
    :try_start_30
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v4, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notice(JLjava/lang/Object;)V
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_38

    goto :goto_39

    :catchall_38
    move-exception p0

    .line 745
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

    .line 746
    :goto_42
    if-eqz v1, :cond_49

    const/4 p0, 0x3

    const/4 p1, 0x6

    :try_start_46
    invoke-static {v1, p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 747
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

    .line 752
    :try_start_5c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_61

    :catchall_60
    move-exception p0

    .line 747
    :goto_61
    return-void

    .line 748
    :cond_62
    :try_start_62
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 749
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p1, 0x2

    invoke-static {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 750
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 751
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_62 .. :try_end_7b} :catchall_81

    .line 752
    :try_start_7b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->tick()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_80

    :catchall_7f
    move-exception p0

    .line 753
    :goto_80
    return-void

    .line 751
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

    .line 752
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

    .line 756
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 757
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

    .line 758
    const/4 p0, 0x0

    const/4 p1, 0x1

    invoke-static {v1, p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 759
    :try_start_1b
    iget-wide p2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {p2, p3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->notice(JLjava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_21

    goto :goto_22

    :catchall_21
    move-exception v0

    .line 760
    :goto_22
    :try_start_22
    iget-wide p2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v4, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemPackageDiagnostics;->source(IJ)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_28

    goto :goto_29

    :catchall_28
    move-exception v0

    .line 761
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

    .line 764
    :cond_3b
    if-eqz v6, :cond_6f

    iget-object p0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->controller:Ljava/lang/Object;

    if-ne p0, v2, :cond_6f

    invoke-static {v6, v4, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;IZ)Z

    move-result p0

    if-nez p0, :cond_48

    goto :goto_6f

    .line 767
    :cond_48
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->redundantOemNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z

    move-result p0

    if-eqz p0, :cond_52

    .line 769
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->admitOemDisplay(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    return-void

    .line 771
    :cond_52
    const-class p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;

    monitor-enter p0

    .line 772
    :try_start_55
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    const/4 p3, 0x6

    invoke-static {p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    .line 773
    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->latestOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingOem:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;

    .line 774
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->MAIN:Landroid/os/Handler;

    sget-object p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->OEM_DELIVERY:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 775
    monitor-exit p0
    :try_end_67
    .catchall {:try_start_55 .. :try_end_67} :catchall_6b

    .line 776
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->deliverPendingOem()V

    .line 777
    return-void

    .line 775
    :catchall_6b
    move-exception v0

    move-object p1, v0

    :try_start_6d
    monitor-exit p0
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6b

    throw p1

    .line 765
    :cond_6f
    :goto_6f
    const/16 p0, 0xa

    invoke-static {v1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void

    .line 762
    :cond_75
    :goto_75
    const/16 p0, 0x8

    invoke-static {v1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V

    return-void
.end method

.method public static open(I)Z
    .registers 4

    .line 1357
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1358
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

    .line 1359
    :cond_1a
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p0

    .line 1360
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchIntent()Landroid/content/Intent;

    move-result-object v0

    .line 1361
    if-nez v0, :cond_2c

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1362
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

    .line 1363
    :catch_42
    move-exception p0

    const-string p0, "\u65e0\u6cd5\u6253\u5f00\u5e94\u7528"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1358
    :cond_49
    :goto_49
    return v1
.end method

.method public static pendingLeaseCurrent(Ljava/lang/Object;)Z
    .registers 2

    .line 157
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

    .line 113
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 115
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "mDockCardItemMediaBinding"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 116
    const-string v2, "getRoot"

    new-array v3, v0, [Ljava/lang/Class;

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 117
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v2, :cond_3d

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->activityOf(Landroid/view/View;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->belongs(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_3d

    .line 118
    :cond_27
    const/4 v2, 0x1

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseCard(Z)V

    .line 119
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

    .line 120
    return v2

    .line 117
    :cond_3d
    :goto_3d
    return v0

    .line 121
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

    .line 124
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 126
    const/4 v0, 0x0

    :try_start_4
    const-string v1, "getRoot"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 127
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

    .line 128
    :cond_29
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    .line 129
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 130
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->helperReady:Z
    :try_end_3f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_3f} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_3f} :catch_41

    .line 131
    return p1

    .line 127
    :cond_40
    :goto_40
    return v0

    .line 132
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

    .line 1033
    const/4 v0, 0x1

    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3b

    .line 1034
    :cond_a
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    .line 1036
    const/4 v2, 0x0

    if-eqz v1, :cond_3a

    :try_start_13
    invoke-static {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v3

    if-eqz v3, :cond_3a

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    .line 1037
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v3, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_3a

    .line 1038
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

    .line 1039
    return v0

    .line 1040
    :catch_36
    move-exception p0

    goto :goto_39

    :catch_38
    move-exception p0

    :goto_39
    return v2

    .line 1037
    :cond_3a
    :goto_3a
    return v2

    .line 1033
    :cond_3b
    :goto_3b
    return v0
.end method

.method static reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)V
    .registers 10

    .line 1182
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1183
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v2

    .line 1184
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

    .line 1185
    :cond_1e
    invoke-virtual {v0, p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I

    move-result v3

    and-int/lit16 v5, v3, 0xff

    .line 1186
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

    .line 1187
    invoke-static {p0, v0, v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v1

    if-nez v1, :cond_41

    return-void

    .line 1188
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

    .line 1189
    :cond_52
    if-nez v4, :cond_5c

    const/4 v1, 0x7

    if-eq v5, v1, :cond_5c

    const/16 v1, 0x8

    if-eq v5, v1, :cond_5c

    return-void

    .line 1191
    :cond_5c
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->returnObservationBeforeRetirement()V

    .line 1192
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-ne v1, v0, :cond_7f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-ne v1, p0, :cond_7f

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-nez p0, :cond_6e

    goto :goto_7f

    .line 1193
    :cond_6e
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    const/4 p0, 0x0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1194
    const-string p0, "\u7b49\u5f85\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1195
    return-void

    .line 1192
    :cond_7f
    :goto_7f
    return-void
.end method

.method private static reconnect()V
    .registers 5

    .line 1123
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    .line 1124
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1125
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

    .line 1126
    :cond_2b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const-string v2, "\u6b63\u5728\u8fde\u63a5\u5a92\u4f53\u670d\u52a1"

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1127
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;

    invoke-direct {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;-><init>()V

    invoke-direct {v2, v3, v0, v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1139
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connect()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1140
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

    .line 1141
    :cond_61
    return-void

    .line 1125
    :cond_62
    :goto_62
    return-void
.end method

.method static recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z
    .registers 15

    .line 1053
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1054
    const/4 v1, 0x0

    if-eqz p1, :cond_9f

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p0

    if-ne p0, p1, :cond_9f

    if-nez p2, :cond_10

    goto/16 :goto_9f

    .line 1055
    :cond_10
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    .line 1056
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result v7

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated()J

    move-result-wide v8

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled()J

    move-result-wide v10

    .line 1057
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 1058
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    const-string p0, "\u6b63\u5728\u6062\u590d\u9009\u4e2d\u97f3\u6e90\u7684\u5a92\u4f53\u4f1a\u8bdd"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1059
    nop

    .line 1060
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 1059
    const/16 p1, 0x25

    invoke-static {p1, v1, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1062
    :try_start_41
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;

    const/4 p0, 0x0

    invoke-direct {v6, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$RecoverySink;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$1;)V

    invoke-direct/range {v2 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1063
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->connectSelectedObserved(Landroid/media/session/MediaController;)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 1064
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

    .line 1065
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

    .line 1066
    :goto_7c
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    .line 1065
    invoke-static {p1, p0, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1067
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed()Z

    move-result p0
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_89} :catch_8b

    xor-int/2addr p0, p2

    return p0

    .line 1068
    :catch_8b
    move-exception v0

    .line 1069
    nop

    .line 1070
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p0

    .line 1069
    const/16 p2, 0xf

    invoke-static {p1, p2, p0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 1071
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    const-string p0, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    return v1

    .line 1054
    :cond_9f
    :goto_9f
    return v1
.end method

.method static recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;
    .registers 3

    .line 183
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 187
    nop

    .line 184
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

    .line 186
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

    .line 187
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    .line 184
    :goto_41
    return-object v0
.end method

.method static recoveryOemMember(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z
    .registers 4

    .line 195
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 196
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoveryCardLease(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, p1, :cond_3b

    if-nez p1, :cond_d

    goto :goto_3b

    .line 197
    :cond_d
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 198
    if-eqz p0, :cond_3a

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_3a

    .line 199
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

    .line 200
    :catch_36
    move-exception p0

    goto :goto_39

    :catch_38
    move-exception p0

    :goto_39
    return v1

    .line 198
    :cond_3a
    :goto_3a
    return v1

    .line 196
    :cond_3b
    :goto_3b
    return v1
.end method

.method private static redundantOemNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;)Z
    .registers 7

    .line 485
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 486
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

    .line 684
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 685
    :cond_9
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    .line 686
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    .line 687
    return-void
.end method

.method public static refreshExternalStatus()V
    .registers 1

    .line 1287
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

    .line 1290
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 1291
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

    .line 1292
    :cond_18
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 1293
    if-eqz p0, :cond_3c

    const-string v0, "io.neta.music"

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1294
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

    .line 1295
    :cond_3c
    return-void

    .line 1291
    :cond_3d
    :goto_3d
    return-void
.end method

.method public static refreshSelected()V
    .registers 1

    .line 1355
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

    .line 220
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 221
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

    .line 223
    :cond_15
    :try_start_15
    invoke-virtual {p1, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 224
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    new-instance p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;

    invoke-direct {p2, p1, p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverRegistration;-><init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_24} :catch_26

    .line 228
    nop

    .line 229
    return-void

    .line 225
    :catch_26
    move-exception p0

    .line 226
    :try_start_27
    invoke-virtual {p1, p4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_2c

    :catch_2b
    move-exception p1

    .line 227
    :goto_2c
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    throw p0

    .line 221
    :cond_32
    :goto_32
    return-void
.end method

.method private static registerPackages()V
    .registers 4

    .line 1406
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    if-eqz v0, :cond_50

    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-nez v0, :cond_50

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-nez v0, :cond_d

    goto :goto_50

    .line 1407
    :cond_d
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-wide v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    invoke-direct {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;-><init>(J)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 1408
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1409
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1410
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 1411
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_45

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_4c

    .line 1412
    :cond_45
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1413
    :goto_4c
    const/4 v0, 0x1

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    .line 1414
    return-void

    .line 1406
    :cond_50
    :goto_50
    return-void
.end method

.method public static rejectUnleasedSource(Ljava/lang/Object;I)V
    .registers 2

    .line 275
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return-void
.end method

.method private static releaseCard(Z)V
    .registers 4

    .line 258
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->cardReleased()V

    .line 259
    const/16 v0, 0x33

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 260
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 261
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    const/4 v2, 0x0

    if-nez v1, :cond_17

    move-object v1, v2

    goto :goto_1d

    :cond_17
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    move-result-object v1

    .line 262
    :goto_1d
    if-eqz p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_28

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->detached(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;)V

    .line 263
    :cond_28
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->stopFollower()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    .line 264
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 265
    if-eqz v0, :cond_47

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->dismissFor(Landroid/view/View;)V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    if-eqz p0, :cond_47

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 266
    :cond_47
    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->boundRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->clear()V

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->attachListener:Landroid/view/View$OnAttachStateChangeListener;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    .line 267
    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    sput-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 268
    return-void
.end method

.method private static releaseObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 5

    .line 231
    if-nez p0, :cond_3

    return-void

    .line 232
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

    .line 233
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    .line 234
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    .line 235
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 236
    if-eqz v0, :cond_5a

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne v1, p0, :cond_5a

    .line 237
    :try_start_40
    const-string p0, "mHandler"

    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    .line 238
    const-string v1, "mDelayRunnable"

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 239
    if-eqz p0, :cond_59

    if-eqz v0, :cond_59

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_57
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_40 .. :try_end_57} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_57} :catch_58

    goto :goto_59

    .line 240
    :catch_58
    move-exception p0

    :cond_59
    :goto_59
    nop

    .line 241
    :cond_5a
    return-void
.end method

.method private static render()V
    .registers 18

    .line 1263
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1264
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    .line 1265
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_22

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1266
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1267
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->clear()V

    .line 1269
    :cond_22
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz v1, :cond_92

    if-eqz v3, :cond_92

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-eqz v1, :cond_92

    .line 1270
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->beforeHostUpdate(Ljava/lang/Object;)V

    .line 1271
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    .line 1272
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 1273
    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-object v5, v4

    sget-object v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->metadata:Landroid/media/MediaMetadata;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->state:Landroid/media/session/PlaybackState;

    move-object v7, v6

    sget-object v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    move-object v8, v7

    sget-object v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticLink:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    .line 1274
    sget-object v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    if-nez v9, :cond_52

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v0

    goto :goto_54

    :cond_52
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1275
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

    .line 1276
    :goto_62
    if-nez v1, :cond_65

    goto :goto_69

    :cond_65
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticObservationEpoch()J

    move-result-wide v9

    .line 1277
    :goto_69
    if-nez v1, :cond_6d

    const/4 v1, 0x0

    goto :goto_71

    :cond_6d
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticIntentOrigin()I

    move-result v1

    :goto_71
    move v15, v1

    .line 1273
    move-wide/from16 v16, v13

    move-wide v13, v9

    move-wide v9, v11

    move-wide/from16 v11, v16

    move-object v2, v8

    move-object v8, v0

    invoke-virtual/range {v2 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->external(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;JJJI)V

    .line 1278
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

    .line 1279
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->refreshExternal()V

    .line 1281
    :cond_92
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V

    .line 1282
    return-void
.end method

.method public static renderExternal(Ljava/lang/Object;)Z
    .registers 8

    .line 1297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xc

    const/4 v3, -0x1

    if-nez v0, :cond_14

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_14

    .line 1298
    invoke-static {v2, v1, v3, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    return v1

    .line 1300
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

    .line 1301
    :cond_26
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_36

    const/4 p0, 0x3

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v6

    .line 1302
    :cond_36
    const/4 p0, 0x2

    invoke-static {v2, p0, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/OemMetadataSnapshot;->traceGate(IIII)V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v6
.end method

.method public static restoreCardSelection(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    .line 675
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 676
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return-void

    .line 677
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

    .line 680
    :cond_25
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz p0, :cond_2e

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->cardWaiting()V

    :cond_2e
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    .line 681
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->ready()V

    .line 682
    return-void

    .line 678
    :cond_35
    :goto_35
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->pendingInitialization:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static restoreObservers(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 9

    .line 243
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

    .line 244
    :cond_14
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 246
    const/4 v2, 0x0

    :try_start_1d
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->seedInitialFlag(Ljava/lang/Object;)V

    .line 247
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helper:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    .line 248
    const-string v4, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconViewHelper$DelayRunnable"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 249
    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 250
    const-string v5, "mDelayRunnable"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 251
    const-string v3, "initMusicCardSize"

    const-string v4, "initNetEaseSource"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    move v4, v2

    :goto_57
    const/4 v5, 0x2

    if-ge v4, v5, :cond_80

    aget-object v5, v3, v4

    .line 252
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

    .line 251
    add-int/lit8 v4, v4, 0x1

    goto :goto_57

    .line 255
    :catchall_71
    move-exception v0

    goto :goto_83

    .line 254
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

    .line 255
    :cond_80
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    .line 256
    return-void

    .line 255
    :goto_83
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->restoringObservers:Z

    throw v0

    .line 243
    :cond_86
    :goto_86
    return-void
.end method

.method public static restoreSelection(I)V
    .registers 16

    .line 1007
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

    .line 1008
    :cond_17
    move v10, p0

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 1009
    if-nez p0, :cond_21

    if-eqz v10, :cond_21

    return-void

    .line 1010
    :cond_21
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1011
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    const/4 v2, 0x3

    if-ne v1, v10, :cond_4b

    .line 1012
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1013
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v0, :cond_40

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v0, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1014
    :cond_40
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v8, 0x4

    const/16 v9, 0xa

    const/4 v12, 0x0

    move v11, v10

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    return-void

    .line 1016
    :cond_4b
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->closeBrowser()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cancelSeek()V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedBinding:Z

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followedToken:Landroid/media/session/MediaSession$Token;

    .line 1017
    const-wide/16 v3, -0x1

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoverySelection:J

    const/4 v1, -0x1

    sput v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    sput-wide v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUpdated:J

    .line 1018
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 1019
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 1020
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    if-eqz v1, :cond_6f

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-virtual {v1, p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->selected(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)V

    .line 1021
    :cond_6f
    invoke-static {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->invalidateLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    if-nez p0, :cond_77

    const-string v0, "\u8bf7\u9009\u62e9\u97f3\u6e90"

    goto :goto_79

    :cond_77
    const-string v0, "\u7b49\u5f85\u9009\u4e2d\u5e94\u7528\u7684\u5a92\u4f53\u4f1a\u8bdd"

    :goto_79
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->clear(Ljava/lang/String;)V

    .line 1023
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v8, 0x4

    const/16 v9, 0xb

    const/4 v12, 0x0

    move v11, v10

    invoke-static/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    .line 1024
    if-eqz p0, :cond_97

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-nez p0, :cond_97

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    if-eqz p0, :cond_97

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;->prepareOem()V

    .line 1025
    :cond_97
    return-void
.end method

.method private static restoredConnectionSelection(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 2

    .line 1027
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->projectRestoredOem(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    iput-boolean p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    .line 1028
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->selectionRestored:Z

    if-nez p0, :cond_11

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->cardReleased()V

    .line 1029
    :cond_11
    const/4 p0, 0x3

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;->selected(I)V

    .line 1030
    return-void
.end method

.method private static routeNotice(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;II)V
    .registers 35

    .line 792
    move-object/from16 v1, p0

    move/from16 v5, p1

    move/from16 v6, p2

    if-nez v1, :cond_9

    return-void

    .line 793
    :cond_9
    nop

    .line 794
    const/4 v0, 0x5

    const/4 v2, 0x3

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v7, 0x1

    if-ne v5, v2, :cond_51

    .line 795
    if-ne v6, v2, :cond_15

    move v2, v4

    goto :goto_16

    :cond_15
    move v2, v3

    .line 796
    :goto_16
    const/4 v8, 0x4

    if-ne v6, v8, :cond_1c

    move v8, v4

    move v2, v7

    goto :goto_1d

    :cond_1c
    move v8, v3

    .line 797
    :goto_1d
    const/4 v9, 0x7

    const/16 v10, 0xa

    if-eq v6, v0, :cond_26

    if-lt v6, v9, :cond_28

    if-gt v6, v10, :cond_28

    :cond_26
    move v2, v7

    move v8, v2

    .line 798
    :cond_28
    if-ne v6, v9, :cond_2c

    move v0, v4

    goto :goto_2d

    :cond_2c
    move v0, v3

    .line 799
    :goto_2d
    const/16 v9, 0x8

    if-lt v6, v9, :cond_34

    if-gt v6, v10, :cond_34

    move v0, v7

    .line 800
    :cond_34
    if-ne v6, v9, :cond_38

    move v9, v4

    goto :goto_39

    :cond_38
    move v9, v3

    .line 801
    :goto_39
    const/16 v11, 0x9

    if-eq v6, v11, :cond_3f

    if-ne v6, v10, :cond_40

    :cond_3f
    move v9, v7

    .line 802
    :cond_40
    if-ne v6, v11, :cond_43

    move v3, v4

    .line 803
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

    .line 804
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

    .line 805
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

    .line 806
    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    invoke-static {v7, v8, v14, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->member(JII)V
    :try_end_85
    .catchall {:try_start_6a .. :try_end_85} :catchall_86

    goto :goto_87

    :catchall_86
    move-exception v0

    .line 807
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

    .line 809
    return-void
.end method

.method static routeOemDecision(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;IIIIZ)V
    .registers 33

    .line 811
    move-object/from16 v0, p0

    if-nez v0, :cond_7

    const-wide/16 v1, 0x0

    goto :goto_9

    :cond_7
    iget-wide v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->traceSequence:J

    :goto_9
    move-wide v4, v1

    .line 812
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

    .line 813
    if-nez p2, :cond_24

    const/4 v0, 0x0

    goto :goto_25

    :cond_24
    const/4 v0, 0x1

    :goto_25
    move/from16 v23, v0

    .line 811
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

    .line 814
    return-void
.end method

.method private static routePublic(JLcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JI)V
    .registers 32

    .line 816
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

    .line 818
    return-void
.end method

.method static routeTrace(IJJIIILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJIIIIIIIIIII)V
    .registers 63

    .line 783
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

    .line 784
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

    .line 785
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

    .line 784
    const/4 v10, -0x1

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/RouteChainDiagnostics;->context(JJJII)V

    .line 786
    sget-wide v22, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitSelectionEpoch:J

    .line 787
    if-eqz v0, :cond_3b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardEpoch()J

    move-result-wide v1

    :cond_3b
    move-wide/from16 v24, v1

    .line 786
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

    .line 789
    :catchall_69
    move-exception v0

    :goto_6a
    nop

    .line 790
    return-void
.end method

.method private static sameOemAuthorityTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z
    .registers 5

    .line 443
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 444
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

    .line 445
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;->ingress:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemIngress;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v1, v3, :cond_2e

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    .line 446
    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayAfter(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x0

    .line 444
    :goto_2f
    return v2
.end method

.method private static sameOemCommittedContent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 4

    .line 528
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 529
    if-eqz p0, :cond_18

    if-eqz v0, :cond_18

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    if-ne v1, p0, :cond_18

    iget p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    if-ne p0, p1, :cond_18

    iget-object p0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 530
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    .line 529
    :goto_19
    return p0
.end method

.method private static sameOemDisplayTransition(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;I)Z
    .registers 4

    .line 437
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemDisplayCommit:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;

    .line 438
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

    .line 439
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->oemMetadataForCommit(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    .line 438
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

    .line 135
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "netease_cloudmusic_installed"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 136
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlag(Ljava/lang/String;Z)V

    .line 137
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "hasNetEaseSource"

    invoke-static {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 138
    return-void
.end method

.method public static selectExternal(Ljava/lang/Object;II)Z
    .registers 8

    .line 1097
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holderLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_70

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_10

    goto :goto_70

    .line 1098
    :cond_10
    const/4 p0, 0x0

    if-nez p2, :cond_1a

    .line 1099
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 1100
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->render()V

    return v1

    .line 1102
    :cond_1a
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 1103
    if-eqz v0, :cond_6f

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_27

    goto :goto_6f

    .line 1104
    :cond_27
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eq v0, p2, :cond_32

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beforeSelect(I)V

    .line 1105
    :cond_32
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->isOem(I)Z

    move-result v0

    if-eqz v0, :cond_68

    if-eq p1, p2, :cond_68

    .line 1107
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

    .line 1108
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

    .line 1109
    goto :goto_68

    :catch_63
    move-exception p0

    const-string p0, "\u65e7\u97f3\u6e90\u6682\u505c\u672a\u786e\u8ba4"

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->status:Ljava/lang/String;

    .line 1111
    :cond_68
    :goto_68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->open(I)Z

    return v1

    .line 1103
    :cond_6f
    :goto_6f
    return p0

    .line 1097
    :cond_70
    :goto_70
    const/16 p0, 0x2d

    const/16 p1, 0xa

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->continuity(II)V

    return v1
.end method

.method public static selectedExternalId()I
    .registers 1

    .line 1094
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

    .line 1043
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 1044
    iget v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 1048
    nop

    .line 1045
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

    .line 1046
    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p0

    if-eqz p0, :cond_51

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p0

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    if-eqz p0, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1047
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid()I

    move-result p0

    sget v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->explicitRecoveryUid:I

    if-ne p0, v1, :cond_51

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browser:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;

    .line 1048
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

    .line 1045
    :goto_52
    return-object v0
.end method

.method static snapshotCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Ljava/lang/Object;Landroid/view/View;Ljava/lang/Object;)Z
    .registers 8

    .line 829
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 830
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

    .line 831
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

    .line 832
    :cond_33
    iget p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemNotice;->id:I

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 833
    if-eqz p1, :cond_88

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result p1

    if-nez p1, :cond_42

    goto :goto_88

    .line 835
    :cond_42
    :try_start_42
    const-string p1, "iconList"

    invoke-static {p5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 836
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

    .line 837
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

    .line 836
    :goto_83
    return v1

    .line 838
    :catch_84
    move-exception p0

    goto :goto_87

    :catch_86
    move-exception p0

    :goto_87
    return v1

    .line 833
    :cond_88
    :goto_88
    return v1

    .line 831
    :cond_89
    :goto_89
    return v1
.end method

.method public static sourceItemBound(Landroid/view/View;Ljava/lang/Object;)V
    .registers 4

    .line 203
    instance-of v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-eqz v0, :cond_27

    check-cast p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_27

    .line 204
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

    .line 205
    :cond_21
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    return-void

    .line 203
    :cond_27
    :goto_27
    return-void
.end method

.method public static sourceItemCurrent(Landroid/view/View;)Z
    .registers 3

    .line 217
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->SOURCE_VIEWS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v0, v1, :cond_12

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method private static startFollower()V
    .registers 3

    .line 711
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

    .line 712
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->start()V

    .line 714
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

    .line 715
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

    .line 717
    :cond_64
    :goto_64
    return-void
.end method

.method private static stopFollower()V
    .registers 2

    .line 719
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const/4 v1, 0x0

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->follower:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 720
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

    .line 721
    return-void
.end method

.method public static strictAppQqOwner()Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$Owner;
    .registers 1

    .line 1227
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->INSTANCE:Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;

    return-object v0
.end method

.method private static unregisterPackages()V
    .registers 2

    .line 1416
    sget-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    if-eqz v0, :cond_11

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->context:Landroid/content/Context;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->receiverRegistered:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->packages:Landroid/content/BroadcastReceiver;

    .line 1417
    :cond_11
    return-void
.end method

.method public static viewOriginCurrent(Landroid/view/View;)Z
    .registers 5

    .line 208
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2d

    if-nez p0, :cond_d

    goto :goto_2d

    .line 209
    :cond_d
    nop

    .line 210
    move v0, v2

    :goto_f
    const/16 v3, 0x20

    if-ge v0, v3, :cond_2c

    .line 211
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->root:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne p0, v3, :cond_1e

    return v1

    .line 212
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of v3, p0, Landroid/view/View;

    if-nez v3, :cond_27

    return v2

    :cond_27
    check-cast p0, Landroid/view/View;

    .line 210
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 214
    :cond_2c
    return v2

    .line 208
    :cond_2d
    :goto_2d
    return v2
.end method
