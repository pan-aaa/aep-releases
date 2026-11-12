.class final Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
.super Ljava/lang/Object;
.source "BrowserSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;
    }
.end annotation


# instance fields
.field private browser:Landroid/media/browse/MediaBrowser;

.field private browserFailure:Ljava/lang/String;

.field private final callback:Landroid/media/session/MediaController$Callback;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

.field private controller:Landroid/media/session/MediaController;

.field private destroyedToken:Z

.field private final diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field private final expectedUid:I

.field private final expectedUpdated:J

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private metadata:Landroid/media/MediaMetadata;

.field private netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

.field private observedRoute:Z

.field private publicRoute:Z

.field private recoveredSelection:Z

.field private final sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private final sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

.field private final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private state:Landroid/media/session/PlaybackState;

.field private strictAttempt:J

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V
    .registers 7

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    .line 42
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    .line 59
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 75
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    .line 76
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 77
    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p1

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    .line 78
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJ)V
    .registers 10

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    .line 42
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    .line 59
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 120
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    .line 121
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 122
    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    .line 123
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 18
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 2

    .line 18
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)Z
    .registers 2

    .line 18
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/util/List;)Landroid/media/session/MediaController;
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/MediaController;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/browse/MediaBrowser;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/content/Context;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 18
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    return p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Ljava/lang/String;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result p0

    return p0
.end method

.method static synthetic access$802(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 2

    .line 18
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    return-object p1
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    return-void
.end method

.method private attach(Landroid/media/session/MediaController;)V
    .registers 10

    .line 180
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    .line 181
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 182
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 183
    :cond_1d
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 184
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 185
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz p1, :cond_4e

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-nez p1, :cond_4e

    const-string p1, "\u8be5\u5e94\u7528\u5b58\u5728\u591a\u4e2a\u6216\u53d8\u5316\u4e2d\u7684\u7cfb\u7edf\u4f1a\u8bdd"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 186
    :cond_4e
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz p1, :cond_5c

    const/16 p1, 0x1c

    goto :goto_5e

    :cond_5c
    const/16 p1, 0x14

    :goto_5e
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    const/16 v1, 0xb

    if-nez p1, :cond_6a

    move p1, v1

    goto :goto_6b

    :cond_6a
    move p1, v0

    :goto_6b
    const/16 v2, 0x19

    invoke-direct {p0, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    if-nez p1, :cond_75

    move v0, v1

    :cond_75
    const/16 p1, 0x1a

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 187
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const-string v0, "io.neta.music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 188
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 189
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->start()V

    .line 191
    :cond_9e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    .line 192
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-nez p1, :cond_a8

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V

    .line 193
    :cond_a8
    return-void
.end method

.method private compatible(Ljava/lang/String;)V
    .registers 8

    .line 201
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_13d

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-nez v0, :cond_13d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_13d

    .line 202
    :cond_12
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 203
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    const-string p1, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 204
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1c

    if-eqz v0, :cond_56

    .line 205
    const/4 v0, 0x3

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff1b\u5f53\u524d\u6ca1\u6709\u7cfb\u7edf\u4f1a\u8bdd\u8bfb\u53d6\u6388\u6743"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 208
    :cond_56
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 209
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 210
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    const/4 v3, 0x0

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v2}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 212
    :cond_73
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 213
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_85

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v2, v4}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    .line 214
    :cond_85
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 216
    :try_start_89
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v4, "media_session"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 217
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_b0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1b\u7cfb\u7edf\u4f1a\u8bdd\u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 218
    :cond_b0
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {v2, v4, v3, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 219
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 220
    if-nez v0, :cond_f5

    .line 221
    const/16 v0, 0x19

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1b\u7b49\u5f85\u8be5\u5e94\u7528\u5efa\u7acb\u552f\u4e00\u7cfb\u7edf\u4f1a\u8bdd"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 223
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-interface {v1, v2, v3, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 224
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 226
    :cond_f5
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 227
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v1, :cond_13b

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v0

    if-nez v0, :cond_13b

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u97f3\u6e90"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_10b
    .catch Ljava/lang/SecurityException; {:try_start_89 .. :try_end_10b} :catch_124
    .catch Ljava/lang/RuntimeException; {:try_start_89 .. :try_end_10b} :catch_10c

    goto :goto_13b

    .line 229
    :catch_10c
    move-exception v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff1b\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    goto :goto_13c

    .line 228
    :catch_124
    move-exception v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff1b\u7cfb\u7edf\u672a\u6388\u6743\u8bfb\u53d6\u64ad\u653e\u4f1a\u8bdd"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 229
    :cond_13b
    :goto_13b
    nop

    .line 230
    :goto_13c
    return-void

    .line 201
    :cond_13d
    :goto_13d
    return-void
.end method

.method private static diagnosticReason(Ljava/lang/String;)I
    .registers 2

    .line 318
    const-string v0, "\u5a92\u4f53\u8fde\u63a5\u8d85\u65f6\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x2

    return p0

    .line 319
    :cond_a
    const-string v0, "\u672a\u83b7\u5a92\u4f53\u670d\u52a1\u6743\u9650"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x3

    return p0

    .line 320
    :cond_14
    const-string v0, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8eab\u4efd\u4e0d\u7b26"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    const-string v0, "\u64ad\u653e\u4f1a\u8bdd\u5305\u540d\u4e0d\u7b26"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    goto :goto_78

    .line 321
    :cond_2d
    const-string v0, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 p0, 0x5

    return p0

    .line 322
    :cond_37
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u7528"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u8bbf\u95ee"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    goto :goto_76

    .line 323
    :cond_48
    const-string v0, "\u6b64\u97f3\u6e90\u672a\u63d0\u4f9b\u53ef\u8bbf\u95ee\u7684\u5a92\u4f53\u670d\u52a1\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u64ad\u653e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    const/16 p0, 0xb

    return p0

    .line 324
    :cond_53
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u62d2\u7edd\u8fde\u63a5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const/4 p0, 0x7

    return p0

    .line 325
    :cond_5d
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    const/16 p0, 0x8

    return p0

    .line 326
    :cond_68
    const-string v0, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_73

    const/16 p0, 0x9

    return p0

    .line 327
    :cond_73
    const/16 p0, 0xf

    return p0

    .line 322
    :cond_76
    :goto_76
    const/4 p0, 0x6

    return p0

    .line 320
    :cond_78
    :goto_78
    const/4 p0, 0x4

    return p0
.end method

.method private fail(Ljava/lang/String;)V
    .registers 5

    .line 271
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_c

    const/16 p1, 0x16

    const/16 v0, 0xa

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return-void

    .line 272
    :cond_c
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    .line 273
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 274
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 275
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 277
    :cond_36
    return-void
.end method

.method private log(II)V
    .registers 4

    .line 40
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void
.end method

.method private packageUpdated()J
    .registers 4

    .line 115
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_11
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_11} :catch_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-wide v0

    .line 116
    :catch_12
    move-exception v0

    goto :goto_15

    :catch_14
    move-exception v0

    :goto_15
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private publish()V
    .registers 6

    .line 265
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_b

    goto :goto_31

    .line 266
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->connected(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;)V

    .line 267
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V

    .line 268
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 269
    return-void

    .line 265
    :cond_31
    :goto_31
    return-void
.end method

.method private route()Ljava/lang/String;
    .registers 3

    .line 41
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7cfb\u7edf\u4f1a\u8bdd\u5df2\u8fde\u63a5\uff1bBrowser\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_1a
    const-string v0, "Browser\u5df2\u8fde\u63a5"

    :goto_1c
    return-object v0
.end method

.method private unique(Ljava/util/List;)Landroid/media/session/MediaController;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)",
            "Landroid/media/session/MediaController;"
        }
    .end annotation

    .line 232
    nop

    .line 233
    const/4 v0, 0x0

    if-nez p1, :cond_5

    return-object v0

    .line 234
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v1, v0

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 235
    if-eqz v2, :cond_a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    goto :goto_a

    .line 236
    :cond_27
    if-eqz v1, :cond_38

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    return-object v0

    .line 237
    :cond_38
    nop

    .line 238
    move-object v1, v2

    goto :goto_a

    .line 239
    :cond_3b
    return-object v1
.end method

.method private uniqueToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 4

    .line 242
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 243
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return p1
.end method

.method private valid()Z
    .registers 7

    .line 246
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_92

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_92

    .line 247
    :cond_f
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    .line 248
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 249
    :goto_28
    if-eqz v0, :cond_2e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 250
    :cond_2e
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    if-eqz v0, :cond_4a

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_44

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4a

    .line 251
    :cond_44
    const-string v0, "\u5e94\u7528\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 253
    :cond_4a
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_66

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_66

    .line 254
    const-string v0, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 256
    :cond_66
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_7c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followTokenValid(Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_7c

    .line 257
    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u4f1a\u8bdd\u4e0d\u518d\u660e\u786e\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 259
    :cond_7c
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_90

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_90

    .line 260
    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u6388\u6743\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 262
    :cond_90
    const/4 v0, 0x1

    return v0

    .line 246
    :cond_92
    :goto_92
    const/16 v0, 0x16

    const/16 v2, 0xa

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return v1
.end method


# virtual methods
.method close()V
    .registers 5

    .line 308
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/16 v0, 0x15

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 309
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v2, 0x0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 310
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v3, "\u8fde\u63a5\u5df2\u5173\u95ed"

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 311
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_41

    :try_start_36
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_3d} :catch_3e

    goto :goto_3f

    :catch_3e
    move-exception v0

    :goto_3f
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    .line 312
    :cond_41
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    if-eqz v0, :cond_52

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_52

    :try_start_49
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_50} :catch_51

    goto :goto_52

    :catch_51
    move-exception v0

    .line 313
    :cond_52
    :goto_52
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 314
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    :try_start_5e
    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->disconnect()V
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_61} :catch_62

    goto :goto_63

    :catch_62
    move-exception v0

    .line 315
    :cond_63
    :goto_63
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 316
    return-void
.end method

.method closed()Z
    .registers 2

    .line 329
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    return v0
.end method

.method command(IJ)Z
    .registers 21

    .line 284
    move-object/from16 v1, p0

    move/from16 v0, p1

    move-wide/from16 v2, p2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 285
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_9d

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v4, :cond_16

    goto/16 :goto_9d

    .line 287
    :cond_16
    :try_start_16
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v4, :cond_2c

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v4

    if-nez v4, :cond_2c

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u97f3\u6e90"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v5

    .line 288
    :cond_2c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v4

    .line 289
    const-wide/16 v6, 0x0

    if-nez v4, :cond_38

    move-wide v8, v6

    goto :goto_3c

    :cond_38
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v8

    .line 290
    :goto_3c
    const/4 v4, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x5

    const/4 v13, 0x1

    if-ne v0, v13, :cond_46

    const-wide/16 v14, 0x4

    goto :goto_5b

    .line 291
    :cond_46
    if-ne v0, v11, :cond_4b

    const-wide/16 v14, 0x2

    goto :goto_5b

    .line 292
    :cond_4b
    if-ne v0, v10, :cond_50

    const-wide/16 v14, 0x20

    goto :goto_5b

    .line 293
    :cond_50
    if-ne v0, v4, :cond_55

    const-wide/16 v14, 0x10

    goto :goto_5b

    .line 294
    :cond_55
    if-ne v0, v12, :cond_5a

    const-wide/16 v14, 0x100

    goto :goto_5b

    :cond_5a
    move-wide v14, v6

    .line 295
    :goto_5b
    cmp-long v16, v14, v6

    if-eqz v16, :cond_95

    and-long/2addr v8, v14

    cmp-long v8, v8, v6

    if-eqz v8, :cond_95

    if-ne v0, v12, :cond_6b

    cmp-long v6, v2, v6

    if-gez v6, :cond_6b

    goto :goto_95

    .line 296
    :cond_6b
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->beforeCommand(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V

    .line 297
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v6

    .line 298
    if-ne v0, v13, :cond_7c

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_93

    .line 299
    :cond_7c
    if-ne v0, v11, :cond_82

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_93

    .line 300
    :cond_82
    if-ne v0, v10, :cond_88

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_93

    .line 301
    :cond_88
    if-ne v0, v4, :cond_8e

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_93

    .line 302
    :cond_8e
    if-ne v0, v12, :cond_94

    invoke-virtual {v6, v2, v3}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V
    :try_end_93
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_93} :catch_96

    .line 304
    :goto_93
    return v13

    .line 303
    :cond_94
    return v5

    .line 295
    :cond_95
    :goto_95
    return v5

    .line 305
    :catch_96
    move-exception v0

    const-string v0, "\u63a7\u5236\u5df2\u65ad\u5f00"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v5

    .line 285
    :cond_9d
    :goto_9d
    return v5
.end method

.method connect()V
    .registers 6

    .line 80
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 81
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 82
    if-eqz v0, :cond_1e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 83
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 84
    if-eqz v0, :cond_2e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    return-void

    .line 86
    :cond_2e
    :try_start_2e
    new-instance v0, Landroid/media/browse/MediaBrowser;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserComponent()Landroid/content/ComponentName;

    move-result-object v2

    new-instance v3, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$4;

    invoke-direct {v3, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/media/browse/MediaBrowser;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/media/browse/MediaBrowser$ConnectionCallback;Landroid/os/Bundle;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    .line 99
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->connect()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_51} :catch_52

    .line 100
    goto :goto_58

    :catch_52
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u8fde\u63a5"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    .line 101
    :goto_58
    return-void
.end method

.method connectContinuedObserved(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 8

    .line 148
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    .line 149
    if-eqz p1, :cond_10

    iget-boolean v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v1, :cond_10

    move v1, v0

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    const-string v1, "\u5df2\u9009\u97f3\u6e90\u89c2\u5bdf\u4ea4\u8fd8"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 150
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 151
    const-string v1, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    if-eqz p1, :cond_81

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v2

    if-eqz v2, :cond_81

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_81

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    if-ne v2, v3, :cond_81

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_41

    goto :goto_81

    .line 154
    :cond_41
    :try_start_41
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v3, "media_session"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 155
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_57

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 156
    :cond_57
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 157
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 158
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_79

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    if-nez p1, :cond_79

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_79
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_79} :catch_7a

    .line 159
    :cond_79
    goto :goto_80

    :catch_7a
    move-exception p1

    const-string p1, "\u89c2\u5bdf\u4ea4\u8fd8\u5c1a\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 160
    :goto_80
    return-void

    .line 152
    :cond_81
    :goto_81
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method connectObserved(Landroid/media/session/MediaController;)V
    .registers 7

    .line 104
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    const-string v1, "\u5b9e\u9645\u64ad\u653e\u81ea\u52a8\u8ddf\u968f"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 105
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 106
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followTokenValid(Landroid/media/session/MediaController;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string p1, "\u81ea\u52a8\u8ddf\u968f\u4f1a\u8bdd\u4e0d\u518d\u552f\u4e00\u6216\u8eab\u4efd\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 108
    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 109
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c

    goto :goto_4c

    .line 110
    :cond_3c
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 111
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 112
    goto :goto_58

    .line 109
    :cond_4c
    :goto_4c
    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_51} :catch_52

    return-void

    .line 112
    :catch_52
    move-exception p1

    const-string p1, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u6388\u6743\u6216\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 113
    :goto_58
    return-void
.end method

.method connectSelectedObserved(Landroid/media/session/MediaController;)V
    .registers 7

    .line 133
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    const-string v1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u81ea\u52a8\u6062\u590d"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 134
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 135
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    if-eqz v1, :cond_7e

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ltz v1, :cond_7e

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_7e

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_7e

    .line 137
    :cond_26
    if-eqz p1, :cond_71

    :try_start_28
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_71

    .line 138
    :cond_37
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 139
    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_45

    goto :goto_6b

    .line 140
    :cond_45
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 141
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v1, :cond_5b

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 142
    :cond_5b
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 143
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 144
    goto :goto_7d

    .line 139
    :cond_6b
    :goto_6b
    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u5c1a\u672a\u786e\u8ba4\u64ad\u653e"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 137
    :cond_71
    :goto_71
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u5305\u540d\u4e0d\u7b26"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_76} :catch_77

    return-void

    .line 144
    :catch_77
    move-exception p1

    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 145
    :goto_7d
    return-void

    .line 135
    :cond_7e
    :goto_7e
    const-string p1, "\u5e94\u7528\u8eab\u4efd\u6216\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;
    .registers 10

    .line 162
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 163
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoverableSelection()Z

    move-result v0

    if-eqz v0, :cond_22

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const/4 v8, 0x1

    const/4 v3, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;-><init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJZ)V

    move-object v1, v2

    :cond_22
    return-object v1

    .line 164
    :cond_23
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    if-nez v0, :cond_a1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_2d

    goto/16 :goto_a1

    .line 166
    :cond_2d
    :try_start_2d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_9e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 167
    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9e

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_4e

    goto :goto_9e

    .line 168
    :cond_4e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 169
    if-nez v0, :cond_5c

    move-object v0, v1

    goto :goto_60

    :cond_5c
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 170
    :goto_60
    if-eqz v0, :cond_9d

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x40

    if-le v2, v3, :cond_6b

    goto :goto_9d

    .line 171
    :cond_6b
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 172
    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_82

    goto :goto_9c

    .line 173
    :cond_82
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_96

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_96

    const/4 v0, 0x1

    goto :goto_97

    :cond_96
    const/4 v0, 0x0

    :goto_97
    move v8, v0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;-><init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJZ)V
    :try_end_9b
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_9b} :catch_9f

    return-object v2

    .line 172
    :cond_9c
    :goto_9c
    return-object v1

    .line 170
    :cond_9d
    :goto_9d
    return-object v1

    .line 167
    :cond_9e
    :goto_9e
    return-object v1

    .line 174
    :catch_9f
    move-exception v0

    return-object v1

    .line 164
    :cond_a1
    :goto_a1
    return-object v1
.end method

.method expectedUid()I
    .registers 2

    .line 124
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    return v0
.end method

.method expectedUpdated()J
    .registers 3

    .line 125
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    return-wide v0
.end method

.method matchesToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 3

    .line 177
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    return p1
.end method

.method netaClick(Z)Z
    .registers 3

    .line 331
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->click(Z)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    .registers 3

    .line 333
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-nez v0, :cond_7

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    goto :goto_f

    :cond_7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->snapshot(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v0

    :goto_f
    return-object v0
.end method

.method publishStrictOwner()V
    .registers 11

    .line 196
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_1d

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    move-object v2, p0

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->commitStrictAppRoute(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    goto :goto_28

    .line 197
    :cond_1d
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v5, 0x0

    move-wide v1, v0

    const/4 v0, 0x4

    move-object v3, p0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 198
    :goto_28
    return-void
.end method

.method recoverableSelection()Z
    .registers 5

    .line 127
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_38

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_38

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ltz v0, :cond_38

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_38

    .line 128
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 129
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_38

    const/4 v0, 0x1

    goto :goto_39

    :cond_38
    const/4 v0, 0x0

    .line 127
    :goto_39
    return v0
.end method

.method returnObservationBeforeRetirement()V
    .registers 4

    .line 280
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 281
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 282
    :cond_f
    return-void
.end method

.method strictMembershipSensitive()Z
    .registers 2

    .line 194
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
