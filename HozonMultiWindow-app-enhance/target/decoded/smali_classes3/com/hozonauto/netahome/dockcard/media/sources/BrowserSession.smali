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

.field private final expectedInstalled:J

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

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    .line 78
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V
    .registers 12

    .line 123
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

    .line 124
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    .line 125
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 126
    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    .line 127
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

    .line 187
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    .line 188
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 189
    :cond_12
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 190
    :cond_1d
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 191
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 192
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

    .line 193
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

    .line 194
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const-string v0, "io.neta.music"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9e

    .line 195
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 196
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->start()V

    .line 198
    :cond_9e
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    .line 199
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-nez p1, :cond_a8

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V

    .line 200
    :cond_a8
    return-void
.end method

.method private compatible(Ljava/lang/String;)V
    .registers 8

    .line 208
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_13d

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-nez v0, :cond_13d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_13d

    .line 209
    :cond_12
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    const-string p1, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 211
    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1c

    if-eqz v0, :cond_56

    .line 212
    const/4 v0, 0x3

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 213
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

    .line 215
    :cond_56
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 216
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 217
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 218
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    const/4 v3, 0x0

    if-eqz v2, :cond_73

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v2}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 219
    :cond_73
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 220
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_85

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v2, v4}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    .line 221
    :cond_85
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 223
    :try_start_89
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v4, "media_session"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 224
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

    .line 225
    :cond_b0
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {v2, v4, v3, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 226
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 227
    if-nez v0, :cond_f5

    .line 228
    const/16 v0, 0x19

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 229
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1b\u7b49\u5f85\u8be5\u5e94\u7528\u5efa\u7acb\u552f\u4e00\u7cfb\u7edf\u4f1a\u8bdd"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 230
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-interface {v1, v2, v3, v3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 231
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 233
    :cond_f5
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 234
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

    .line 236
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

    .line 235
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

    .line 236
    :cond_13b
    :goto_13b
    nop

    .line 237
    :goto_13c
    return-void

    .line 208
    :cond_13d
    :goto_13d
    return-void
.end method

.method private static diagnosticReason(Ljava/lang/String;)I
    .registers 2

    .line 326
    const-string v0, "\u5a92\u4f53\u8fde\u63a5\u8d85\u65f6\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x2

    return p0

    .line 327
    :cond_a
    const-string v0, "\u672a\u83b7\u5a92\u4f53\u670d\u52a1\u6743\u9650"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x3

    return p0

    .line 328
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

    .line 329
    :cond_2d
    const-string v0, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 p0, 0x5

    return p0

    .line 330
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

    .line 331
    :cond_48
    const-string v0, "\u6b64\u97f3\u6e90\u672a\u63d0\u4f9b\u53ef\u8bbf\u95ee\u7684\u5a92\u4f53\u670d\u52a1\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u64ad\u653e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    const/16 p0, 0xb

    return p0

    .line 332
    :cond_53
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u62d2\u7edd\u8fde\u63a5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const/4 p0, 0x7

    return p0

    .line 333
    :cond_5d
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    const/16 p0, 0x8

    return p0

    .line 334
    :cond_68
    const-string v0, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_73

    const/16 p0, 0x9

    return p0

    .line 335
    :cond_73
    const/16 p0, 0xf

    return p0

    .line 330
    :cond_76
    :goto_76
    const/4 p0, 0x6

    return p0

    .line 328
    :cond_78
    :goto_78
    const/4 p0, 0x4

    return p0
.end method

.method private fail(Ljava/lang/String;)V
    .registers 5

    .line 279
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_c

    const/16 p1, 0x16

    const/16 v0, 0xa

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return-void

    .line 280
    :cond_c
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    .line 281
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 282
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 283
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2, v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 285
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

.method private packageInstalled()J
    .registers 4

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_11
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_11} :catch_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-wide v0

    .line 120
    :catch_12
    move-exception v0

    goto :goto_15

    :catch_14
    move-exception v0

    :goto_15
    const-wide/16 v0, -0x1

    return-wide v0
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

    .line 273
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_b

    goto :goto_31

    .line 274
    :cond_b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->connected(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;)V

    .line 275
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)V

    .line 276
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V

    .line 277
    return-void

    .line 273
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

    .line 239
    nop

    .line 240
    const/4 v0, 0x0

    if-nez p1, :cond_5

    return-object v0

    .line 241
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

    .line 242
    if-eqz v2, :cond_a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    goto :goto_a

    .line 243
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

    .line 244
    :cond_38
    nop

    .line 245
    move-object v1, v2

    goto :goto_a

    .line 246
    :cond_3b
    return-object v1
.end method

.method private uniqueToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 4

    .line 249
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 250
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
    .registers 9

    .line 253
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_a3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_a3

    .line 254
    :cond_f
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_28

    .line 255
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 256
    :goto_28
    if-eqz v0, :cond_2e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 257
    :cond_2e
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_9d

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v2

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_9d

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    if-eqz v0, :cond_55

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-ltz v0, :cond_9d

    .line 258
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_55

    goto :goto_9d

    .line 261
    :cond_55
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_71

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_71

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_71

    .line 262
    const-string v0, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 264
    :cond_71
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followTokenValid(Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_87

    .line 265
    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u4f1a\u8bdd\u4e0d\u518d\u660e\u786e\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 267
    :cond_87
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_9b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_9b

    .line 268
    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u6388\u6743\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 270
    :cond_9b
    const/4 v0, 0x1

    return v0

    .line 259
    :cond_9d
    :goto_9d
    const-string v0, "\u5e94\u7528\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v1

    .line 253
    :cond_a3
    :goto_a3
    const/16 v0, 0x16

    const/16 v2, 0xa

    invoke-direct {p0, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return v1
.end method


# virtual methods
.method close()V
    .registers 5

    .line 316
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

    .line 317
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v2, 0x0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 318
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v3, "\u8fde\u63a5\u5df2\u5173\u95ed"

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 319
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

    .line 320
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

    .line 321
    :cond_52
    :goto_52
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 322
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

    .line 323
    :cond_63
    :goto_63
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 324
    return-void
.end method

.method closed()Z
    .registers 2

    .line 337
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    return v0
.end method

.method command(IJ)Z
    .registers 21

    .line 292
    move-object/from16 v1, p0

    move/from16 v0, p1

    move-wide/from16 v2, p2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 293
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_9d

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v4, :cond_16

    goto/16 :goto_9d

    .line 295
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

    .line 296
    :cond_2c
    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v4

    .line 297
    const-wide/16 v6, 0x0

    if-nez v4, :cond_38

    move-wide v8, v6

    goto :goto_3c

    :cond_38
    invoke-virtual {v4}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v8

    .line 298
    :goto_3c
    const/4 v4, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x2

    const/4 v12, 0x5

    const/4 v13, 0x1

    if-ne v0, v13, :cond_46

    const-wide/16 v14, 0x4

    goto :goto_5b

    .line 299
    :cond_46
    if-ne v0, v11, :cond_4b

    const-wide/16 v14, 0x2

    goto :goto_5b

    .line 300
    :cond_4b
    if-ne v0, v10, :cond_50

    const-wide/16 v14, 0x20

    goto :goto_5b

    .line 301
    :cond_50
    if-ne v0, v4, :cond_55

    const-wide/16 v14, 0x10

    goto :goto_5b

    .line 302
    :cond_55
    if-ne v0, v12, :cond_5a

    const-wide/16 v14, 0x100

    goto :goto_5b

    :cond_5a
    move-wide v14, v6

    .line 303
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

    .line 304
    :cond_6b
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->beforeCommand(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V

    .line 305
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v6

    .line 306
    if-ne v0, v13, :cond_7c

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_93

    .line 307
    :cond_7c
    if-ne v0, v11, :cond_82

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_93

    .line 308
    :cond_82
    if-ne v0, v10, :cond_88

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_93

    .line 309
    :cond_88
    if-ne v0, v4, :cond_8e

    invoke-virtual {v6}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_93

    .line 310
    :cond_8e
    if-ne v0, v12, :cond_94

    invoke-virtual {v6, v2, v3}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V
    :try_end_93
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_93} :catch_96

    .line 312
    :goto_93
    return v13

    .line 311
    :cond_94
    return v5

    .line 303
    :cond_95
    :goto_95
    return v5

    .line 313
    :catch_96
    move-exception v0

    const-string v0, "\u63a7\u5236\u5df2\u65ad\u5f00"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v5

    .line 293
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

    .line 154
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    .line 155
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

    .line 156
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 157
    const-string v1, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    if-eqz p1, :cond_89

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v2

    if-eqz v2, :cond_89

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_89

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    if-ne v2, v3, :cond_89

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_89

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    iget-wide v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_49

    goto :goto_89

    .line 160
    :cond_49
    :try_start_49
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v3, "media_session"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 161
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_5f

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 162
    :cond_5f
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 163
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 164
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_81

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    if-nez p1, :cond_81

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_81} :catch_82

    .line 165
    :cond_81
    goto :goto_88

    :catch_82
    move-exception p1

    const-string p1, "\u89c2\u5bdf\u4ea4\u8fd8\u5c1a\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 166
    :goto_88
    return-void

    .line 158
    :cond_89
    :goto_89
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

    .line 139
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    const-string v1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u81ea\u52a8\u6062\u590d"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 140
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 141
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

    .line 143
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

    .line 144
    :cond_37
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 145
    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_45

    goto :goto_6b

    .line 146
    :cond_45
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 147
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v1, :cond_5b

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 148
    :cond_5b
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 149
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 150
    goto :goto_7d

    .line 145
    :cond_6b
    :goto_6b
    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u5c1a\u672a\u786e\u8ba4\u64ad\u653e"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 143
    :cond_71
    :goto_71
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u5305\u540d\u4e0d\u7b26"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_76} :catch_77

    return-void

    .line 150
    :catch_77
    move-exception p1

    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 151
    :goto_7d
    return-void

    .line 141
    :cond_7e
    :goto_7e
    const-string p1, "\u5e94\u7528\u8eab\u4efd\u6216\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;
    .registers 12

    .line 168
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 169
    :cond_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoverableSelection()Z

    move-result v0

    if-eqz v0, :cond_24

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const/4 v10, 0x1

    const/4 v3, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;-><init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJJZ)V

    move-object v1, v2

    :cond_24
    return-object v1

    .line 170
    :cond_25
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    if-nez v0, :cond_b7

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_2f

    goto/16 :goto_b7

    .line 172
    :cond_2f
    :try_start_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 173
    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b4

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_b4

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_b4

    .line 174
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_62

    goto :goto_b4

    .line 175
    :cond_62
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 176
    if-nez v0, :cond_70

    move-object v0, v1

    goto :goto_74

    :cond_70
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 177
    :goto_74
    if-eqz v0, :cond_b3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x40

    if-le v2, v3, :cond_7f

    goto :goto_b3

    .line 178
    :cond_7f
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 179
    if-eqz v0, :cond_b2

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_96

    goto :goto_b2

    .line 180
    :cond_96
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_ac

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_ac

    const/4 v0, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v0, 0x0

    :goto_ad
    move v10, v0

    invoke-direct/range {v2 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;-><init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJJZ)V
    :try_end_b1
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_b1} :catch_b5

    return-object v2

    .line 179
    :cond_b2
    :goto_b2
    return-object v1

    .line 177
    :cond_b3
    :goto_b3
    return-object v1

    .line 174
    :cond_b4
    :goto_b4
    return-object v1

    .line 181
    :catch_b5
    move-exception v0

    return-object v1

    .line 170
    :cond_b7
    :goto_b7
    return-object v1
.end method

.method expectedInstalled()J
    .registers 3

    .line 130
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    return-wide v0
.end method

.method expectedUid()I
    .registers 2

    .line 128
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    return v0
.end method

.method expectedUpdated()J
    .registers 3

    .line 129
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    return-wide v0
.end method

.method matchesToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 3

    .line 184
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

    .line 339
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

    .line 341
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

    .line 203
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

    .line 204
    :cond_1d
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v5, 0x0

    move-wide v1, v0

    const/4 v0, 0x4

    move-object v3, p0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 205
    :goto_28
    return-void
.end method

.method recoverableSelection()Z
    .registers 7

    .line 132
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_48

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_48

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ltz v0, :cond_48

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_48

    .line 133
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_48

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_48

    .line 134
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 135
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_48

    const/4 v0, 0x1

    goto :goto_49

    :cond_48
    const/4 v0, 0x0

    .line 132
    :goto_49
    return v0
.end method

.method returnObservationBeforeRetirement()V
    .registers 4

    .line 288
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 289
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 290
    :cond_f
    return-void
.end method

.method strictMembershipSensitive()Z
    .registers 2

    .line 201
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
