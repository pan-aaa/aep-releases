.class final Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;
.super Ljava/lang/Object;
.source "BrowserSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;,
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

.field private delegateAt:J

.field private delegateCandidates:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/media/session/MediaSession$Token;",
            ">;"
        }
    .end annotation
.end field

.field private delegateConfirmed:I

.field private delegateLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field private delegateResult:I

.field private destroyedToken:Z

.field private diagnosticInput:J

.field private diagnosticSource:I

.field private final diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

.field private diagnosticTrack:J

.field private diagnosticValidReason:I

.field private final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field private final expectedInstalled:J

.field private final expectedUid:I

.field private final expectedUpdated:J

.field private final followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private metadata:Landroid/media/MediaMetadata;

.field private netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

.field private observedRoute:Z

.field private publicRoute:Z

.field private publicationDeferred:Z

.field private recoveredSelection:Z

.field private restoredDisplay:Z

.field private restoredTrack:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;

.field private restoredTrackEpoch:J

.field private restoredTrackRead:Z

.field private final sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private final sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

.field private sinkTrackEpoch:J

.field private final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private state:Landroid/media/session/PlaybackState;

.field private strictAttempt:J

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;)V
    .registers 7

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    .line 39
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sinkTrackEpoch:J

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 116
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    .line 139
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 267
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateResult:I

    .line 155
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    .line 156
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p3

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 157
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

    .line 158
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;IJJ)V
    .registers 12

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    .line 39
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sinkTrackEpoch:J

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->lane()Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    .line 116
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    .line 139
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 267
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateResult:I

    .line 204
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    .line 205
    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 206
    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    .line 207
    return-void
.end method

.method static synthetic access$000(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 20
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateText(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 20
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoverNetaControls()V

    return-void
.end method

.method static synthetic access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    return-void
.end method

.method static synthetic access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 6

    .line 20
    invoke-direct/range {p0 .. p5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)I
    .registers 1

    .line 20
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return p0
.end method

.method static synthetic access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V
    .registers 8

    .line 20
    invoke-direct/range {p0 .. p7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    return-void
.end method

.method static synthetic access$1502(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    return-object p1
.end method

.method static synthetic access$1602(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;J)J
    .registers 3

    .line 20
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    return-wide p1
.end method

.method static synthetic access$1702(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;I)I
    .registers 2

    .line 20
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticSource:I

    return p1
.end method

.method static synthetic access$1800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish(Z)V

    return-void
.end method

.method static synthetic access$1902(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Z)Z
    .registers 2

    .line 20
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    return p1
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/session/MediaController;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/util/List;)Landroid/media/session/MediaController;
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/session/MediaController;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/media/browse/MediaBrowser;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Landroid/content/Context;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 20
    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;II)V
    .registers 3

    .line 20
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Ljava/lang/String;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)Z
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result p0

    return p0
.end method

.method static synthetic access$902(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    return-object p1
.end method

.method private attach(Landroid/media/session/MediaController;)V
    .registers 16

    .line 386
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_7

    const-wide/16 v0, 0x0

    goto :goto_b

    :cond_7
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->beginStrictAppRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)J

    move-result-wide v0

    :goto_b
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    .line 387
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 388
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 389
    :cond_24
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 390
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 391
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    const/4 p1, 0x2

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticSource:I

    .line 392
    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    const-wide/16 v3, 0x0

    const/4 v5, 0x2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v8

    iget-wide v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    iget-object v11, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v7, 0x9

    move-object v6, v0

    invoke-direct/range {v6 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    .line 393
    iget-boolean p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz p1, :cond_74

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result p1

    if-nez p1, :cond_74

    const-string p1, "\u8be5\u5e94\u7528\u5b58\u5728\u591a\u4e2a\u6216\u53d8\u5316\u4e2d\u7684\u7cfb\u7edf\u4f1a\u8bdd"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 394
    :cond_74
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz p1, :cond_82

    const/16 p1, 0x1c

    goto :goto_84

    :cond_82
    const/16 p1, 0x14

    :goto_84
    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    const/16 v2, 0xb

    if-nez p1, :cond_90

    move p1, v2

    goto :goto_91

    :cond_90
    move p1, v1

    :goto_91
    const/16 v3, 0x19

    invoke-direct {p0, v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    if-nez p1, :cond_9b

    move v1, v2

    :cond_9b
    const/16 p1, 0x1a

    invoke-direct {p0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 395
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const-string v1, "io.neta.music"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c4

    .line 396
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v5, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    iput-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 397
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->start()V

    .line 399
    :cond_c4
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    .line 400
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-nez p1, :cond_d3

    .line 401
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publishStrictOwner()V

    .line 402
    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteAttached(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 404
    :cond_d3
    return-void
.end method

.method private compatible(Ljava/lang/String;)V
    .registers 14

    .line 419
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_15b

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-nez v0, :cond_15b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_13

    move-object v7, p0

    goto/16 :goto_15c

    .line 420
    :cond_13
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 421
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_30

    const-string p1, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 422
    :cond_30
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1c

    if-eqz v0, :cond_57

    .line 423
    const/4 v0, 0x3

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 424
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

    .line 426
    :cond_57
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 427
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    .line 428
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 429
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    const/4 v3, 0x0

    if-eqz v2, :cond_74

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v2}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 430
    :cond_74
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 431
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v2, :cond_86

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v2, v4}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    .line 432
    :cond_86
    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 434
    :try_start_8a
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v4, "media_session"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 435
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_b1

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

    .line 436
    :cond_b1
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    invoke-virtual {v2, v4, v3, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 437
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 438
    if-nez v0, :cond_10c

    .line 439
    const/16 v0, 0x19

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff1b\u7b49\u5f85\u8be5\u5e94\u7528\u5efa\u7acb\u552f\u4e00\u7cfb\u7edf\u4f1a\u8bdd"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 441
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v9
    :try_end_ed
    .catch Ljava/lang/SecurityException; {:try_start_8a .. :try_end_ed} :catch_141
    .catch Ljava/lang/RuntimeException; {:try_start_8a .. :try_end_ed} :catch_128

    const/4 v11, 0x0

    const-wide/16 v7, 0x0

    move-object v6, p0

    :try_start_f1
    invoke-direct/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v0
    :try_end_f5
    .catch Ljava/lang/SecurityException; {:try_start_f1 .. :try_end_f5} :catch_109
    .catch Ljava/lang/RuntimeException; {:try_start_f1 .. :try_end_f5} :catch_106

    move-object v7, v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v6, v0

    :try_start_f9
    invoke-interface/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    .line 442
    iget-object v0, v7, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, v7, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 447
    :catch_106
    move-exception v0

    move-object v7, v6

    goto :goto_12a

    .line 446
    :catch_109
    move-exception v0

    move-object v7, v6

    goto :goto_143

    .line 444
    :cond_10c
    move-object v7, p0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 445
    iget-boolean v1, v7, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v1, :cond_159

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v0

    if-nez v0, :cond_159

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u97f3\u6e90"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_123
    .catch Ljava/lang/SecurityException; {:try_start_f9 .. :try_end_123} :catch_126
    .catch Ljava/lang/RuntimeException; {:try_start_f9 .. :try_end_123} :catch_124

    goto :goto_159

    .line 447
    :catch_124
    move-exception v0

    goto :goto_12a

    .line 446
    :catch_126
    move-exception v0

    goto :goto_143

    .line 447
    :catch_128
    move-exception v0

    move-object v7, p0

    :goto_12a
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

    goto :goto_15a

    .line 446
    :catch_141
    move-exception v0

    move-object v7, p0

    :goto_143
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

    .line 447
    :cond_159
    :goto_159
    nop

    .line 448
    :goto_15a
    return-void

    .line 419
    :cond_15b
    move-object v7, p0

    :goto_15c
    return-void
.end method

.method private delegateConfirm(ILjava/util/ArrayList;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Landroid/media/session/MediaSession$Token;",
            ">;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;",
            ")I"
        }
    .end annotation

    .line 277
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 278
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateResult:I

    const/4 v3, 0x1

    if-ne v2, p1, :cond_27

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    if-ne v2, p3, :cond_27

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateCandidates:Ljava/util/ArrayList;

    if-eqz v2, :cond_27

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateCandidates:Ljava/util/ArrayList;

    .line 279
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v2, v4, :cond_27

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateCandidates:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_27

    move v2, v3

    goto :goto_28

    :cond_27
    const/4 v2, 0x0

    .line 280
    :goto_28
    if-nez v2, :cond_35

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateResult:I

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateCandidates:Ljava/util/ArrayList;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateAt:J

    iput v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmed:I

    goto :goto_47

    .line 281
    :cond_35
    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateAt:J

    cmp-long p2, v0, p2

    if-ltz p2, :cond_47

    iget-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateAt:J

    sub-long/2addr v0, p2

    const-wide/16 p2, 0x5dc

    cmp-long p2, v0, p2

    if-ltz p2, :cond_47

    const/4 p2, 0x2

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmed:I

    .line 282
    :cond_47
    :goto_47
    return p1
.end method

.method private delegateIdentity()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 285
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 286
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 287
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const/high16 v4, 0x8000000

    invoke-virtual {v0, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 288
    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v0

    .line 289
    iget-boolean v4, v1, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v4, :cond_d0

    iget v4, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v5, 0x40000000    # 2.0f

    and-int/2addr v4, v5

    if-nez v4, :cond_d0

    const/4 v4, 0x2

    if-eq v0, v4, :cond_d0

    const/4 v4, 0x3

    if-eq v0, v4, :cond_d0

    const/4 v4, 0x4

    if-eq v0, v4, :cond_d0

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ltz v0, :cond_d0

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-ltz v0, :cond_d0

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v4, v6

    if-ltz v0, :cond_d0

    iget v0, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ne v0, v1, :cond_d0

    iget-wide v0, v3, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_d0

    iget-wide v0, v3, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v0, v4

    if-eqz v0, :cond_5e

    goto :goto_d0

    .line 295
    :cond_5e
    iget-object v0, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    const-string v1, "delegate_signer_unknown"

    if-eqz v0, :cond_ca

    .line 296
    iget-object v0, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result v0

    if-eqz v0, :cond_6d

    return v2

    .line 297
    :cond_6d
    iget-object v0, v3, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object v0

    .line 298
    if-eqz v0, :cond_c4

    array-length v3, v0

    if-eqz v3, :cond_c4

    aget-object v3, v0, v2

    if-eqz v3, :cond_c4

    .line 300
    array-length v1, v0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_81

    return v2

    .line 301
    :cond_81
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 302
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v3, 0x40

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 303
    array-length v3, v0

    :goto_99
    if-ge v2, v3, :cond_b7

    aget-byte v4, v0, v2

    ushr-int/lit8 v5, v4, 0x4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    and-int/lit8 v4, v4, 0xf

    invoke-static {v4, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_99

    .line 304
    :cond_b7
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 299
    :cond_c4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 295
    :cond_ca
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 294
    :cond_d0
    :goto_d0
    return v2
.end method

.method private delegateReset(I)I
    .registers 4

    .line 273
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateResult:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmed:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateAt:J

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateCandidates:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateLease:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    .line 274
    return p1
.end method

.method private static delegateSameMetadata(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;)Z
    .registers 8

    .line 316
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_35

    if-nez p1, :cond_7

    goto :goto_35

    .line 318
    :cond_7
    const-string v2, "android.media.metadata.MEDIA_ID"

    invoke-static {p0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameText(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result v2

    .line 319
    const-string v3, "android.media.metadata.TITLE"

    invoke-static {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameText(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result v3

    and-int/2addr v2, v3

    .line 320
    const-string v3, "android.media.metadata.ARTIST"

    invoke-static {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameText(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result v3

    and-int/2addr v2, v3

    .line 321
    const-string v3, "android.media.metadata.ALBUM"

    invoke-static {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameText(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result v3

    and-int/2addr v2, v3

    .line 322
    const-string v3, "android.media.metadata.DURATION"

    invoke-virtual {p0, v3}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {p1, v3}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide p0

    cmp-long p0, v4, p0

    if-nez p0, :cond_31

    goto :goto_32

    :cond_31
    move v0, v1

    :goto_32
    and-int p0, v2, v0

    .line 318
    return p0

    .line 316
    :cond_35
    :goto_35
    if-ne p0, p1, :cond_38

    goto :goto_39

    :cond_38
    move v0, v1

    :goto_39
    return v0
.end method

.method private static delegateSamePlayback(Landroid/media/session/PlaybackState;Landroid/media/session/PlaybackState;)Z
    .registers 6

    .line 325
    if-eqz p0, :cond_46

    if-eqz p1, :cond_46

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    if-ne v0, v1, :cond_46

    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_46

    .line 326
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_46

    .line 327
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    if-ne v0, v1, :cond_46

    .line 328
    invoke-virtual {p0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v0

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide p0

    cmp-long p0, v0, p0

    if-nez p0, :cond_46

    const/4 p0, 0x1

    goto :goto_47

    :cond_46
    const/4 p0, 0x0

    .line 325
    :goto_47
    return p0
.end method

.method private static delegateSameText(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;Ljava/lang/String;)Z
    .registers 3

    .line 313
    invoke-static {p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateText(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateText(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p0, :cond_10

    if-nez p1, :cond_e

    const/4 p0, 0x1

    goto :goto_14

    :cond_e
    const/4 p0, 0x0

    goto :goto_14

    :cond_10
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_14
    return p0
.end method

.method private static delegateText(Landroid/media/MediaMetadata;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 307
    invoke-virtual {p0, p1}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    .line 308
    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 309
    :cond_8
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/16 v0, 0x200

    if-gt p1, v0, :cond_15

    .line 310
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 309
    :cond_15
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "delegate_metadata_bound"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
    .registers 15

    .line 103
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-eqz v1, :cond_9

    const/4 v1, 0x3

    :goto_7
    move v5, v1

    goto :goto_11

    :cond_9
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v1, :cond_f

    const/4 v1, 0x2

    goto :goto_7

    :cond_f
    const/4 v1, 0x1

    goto :goto_7

    :goto_11
    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrack:J

    move-wide v1, p1

    move-wide v3, p3

    move v6, p5

    invoke-static/range {v0 .. v8}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->link(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;JJIIJ)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object p1

    return-object p1
.end method

.method private static diagnosticReason(Ljava/lang/String;)I
    .registers 2

    .line 572
    const-string v0, "\u5a92\u4f53\u8fde\u63a5\u8d85\u65f6\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x2

    return p0

    .line 573
    :cond_a
    const-string v0, "\u672a\u83b7\u5a92\u4f53\u670d\u52a1\u6743\u9650"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x3

    return p0

    .line 574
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

    .line 575
    :cond_2d
    const-string v0, "\u5e94\u7528\u7b7e\u540d\u4e0e\u5df2\u6838\u5bf9\u7248\u672c\u4e0d\u540c"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 p0, 0x5

    return p0

    .line 576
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

    .line 577
    :cond_48
    const-string v0, "\u6b64\u97f3\u6e90\u672a\u63d0\u4f9b\u53ef\u8bbf\u95ee\u7684\u5a92\u4f53\u670d\u52a1\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u64ad\u653e"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    const/16 p0, 0xb

    return p0

    .line 578
    :cond_53
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u62d2\u7edd\u8fde\u63a5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    const/4 p0, 0x7

    return p0

    .line 579
    :cond_5d
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u4e2d\u65ad"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_68

    const/16 p0, 0x8

    return p0

    .line 580
    :cond_68
    const-string v0, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u5173\u95ed\uff0c\u53ef\u6253\u5f00\u5e94\u7528\u540e\u91cd\u8bd5"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_73

    const/16 p0, 0x9

    return p0

    .line 581
    :cond_73
    const/16 p0, 0xf

    return p0

    .line 576
    :cond_76
    :goto_76
    const/4 p0, 0x6

    return p0

    .line 574
    :cond_78
    :goto_78
    const/4 p0, 0x4

    return p0
.end method

.method private fail(Ljava/lang/String;)V
    .registers 11

    .line 516
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_c

    const/16 p1, 0x16

    const/16 v0, 0xa

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return-void

    .line 517
    :cond_c
    const/16 v0, 0x14

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticReason(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->close()V

    .line 518
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 519
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 520
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v6

    const/4 v8, 0x0

    const-wide/16 v4, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p1

    invoke-interface/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    .line 522
    :cond_44
    return-void
.end method

.method private follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V
    .registers 33

    .line 107
    move-object/from16 v1, p0

    :try_start_2
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->currentCardLease()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object v0

    .line 108
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observationOwner()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object v2

    .line 109
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->followLane:Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 110
    const-wide/16 v5, 0x0

    if-nez v0, :cond_15

    move-wide/from16 v18, v5

    goto :goto_19

    :cond_15
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->desktopEpoch:J

    move-wide/from16 v18, v7

    :goto_19
    if-nez v0, :cond_1e

    move-wide/from16 v20, v5

    goto :goto_22

    :cond_1e
    iget-wide v7, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->epoch:J

    move-wide/from16 v20, v7

    .line 111
    :goto_22
    if-nez v2, :cond_25

    goto :goto_29

    :cond_25
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticObservationEpoch()J

    move-result-wide v5

    :goto_29
    move-wide/from16 v22, v5

    if-nez v2, :cond_2f

    const/4 v0, 0x0

    goto :goto_33

    :cond_2f
    invoke-virtual {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->diagnosticIntentOrigin()I

    move-result v0

    :goto_33
    move/from16 v24, v0

    .line 109
    const-wide/16 v10, -0x1

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    move/from16 v5, p1

    move-object/from16 v6, p2

    move-wide/from16 v7, p3

    move-object/from16 v9, p5

    move/from16 v16, p6

    move/from16 v17, p7

    invoke-static/range {v3 .. v24}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->record(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;JJJIIJJJI)V
    :try_end_4a
    .catchall {:try_start_2 .. :try_end_4a} :catchall_4b

    goto :goto_4c

    .line 112
    :catchall_4b
    move-exception v0

    :goto_4c
    nop

    .line 113
    return-void
.end method

.method private log(II)V
    .registers 4

    .line 114
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    invoke-static {p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void
.end method

.method private observeDisplayTrack(Landroid/media/MediaMetadata;)V
    .registers 6

    .line 58
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;

    invoke-direct {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;-><init>(Landroid/media/MediaMetadata;)V

    move-object p1, v0

    .line 59
    :goto_a
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrackRead:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrack:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;

    if-nez v0, :cond_15

    if-eqz p1, :cond_29

    goto :goto_1d

    :cond_15
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrack:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;->same(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;)Z

    move-result v0

    if-nez v0, :cond_29

    .line 60
    :cond_1d
    :goto_1d
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrack:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$RestoredTrack;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrackRead:Z

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrackEpoch:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrackEpoch:J

    .line 62
    :cond_29
    return-void
.end method

.method private packageInstalled()J
    .registers 4

    .line 199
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

    .line 200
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

    .line 195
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

    .line 196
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
    .registers 2

    .line 483
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish(Z)V

    return-void
.end method

.method private publish(Z)V
    .registers 20

    .line 485
    move-object/from16 v1, p0

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    .line 486
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v4

    .line 487
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticSource:I

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v3

    .line 488
    move-wide v9, v4

    const/4 v11, 0x0

    if-nez v0, :cond_1a

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    :goto_18
    move v7, v2

    goto :goto_21

    :cond_1a
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v2, :cond_20

    const/4 v2, 0x7

    goto :goto_18

    :cond_20
    move v7, v11

    .line 489
    :goto_21
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    const/4 v2, 0x3

    const-wide/16 v4, 0x0

    move/from16 v8, p1

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    .line 490
    move-object v7, v3

    if-eqz v0, :cond_e9

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_e9

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicationDeferred:Z

    if-eqz v0, :cond_38

    goto/16 :goto_e9

    .line 491
    :cond_38
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_6e

    .line 494
    :try_start_3c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    .line 495
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-nez v0, :cond_5b

    goto :goto_61

    .line 496
    :cond_5b
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observeDisplayTrack(Landroid/media/MediaMetadata;)V

    .line 497
    goto :goto_6e

    .line 495
    :cond_61
    :goto_61
    const-string v0, "\u9009\u4e2d\u97f3\u6e90\u5c1a\u672a\u5c31\u7eea"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_66
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_66} :catch_67

    return-void

    .line 497
    :catch_67
    move-exception v0

    const-string v0, "\u66f2\u76ee\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 499
    :cond_6e
    :goto_6e
    nop

    .line 500
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 501
    nop

    .line 503
    const/4 v8, 0x2

    if-eqz p1, :cond_7f

    :try_start_75
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0, v3, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->observe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    goto :goto_88

    .line 504
    :cond_7f
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0, v3, v4, v7}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->extrasChanged(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V

    .line 505
    :goto_88
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->diagnosticTrackEpoch(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticTrack:J

    .line 506
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    invoke-static {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->metadata(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    move-result-object v14

    .line 507
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-static {v0, v3, v14, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->connected(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;)V

    .line 508
    iget-object v15, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;
    :try_end_a7
    .catchall {:try_start_75 .. :try_end_a7} :catchall_d5

    :try_start_a7
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    iget v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticSource:I

    move-wide v4, v9

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v17
    :try_end_b0
    .catchall {:try_start_a7 .. :try_end_b0} :catchall_d0

    .line 509
    const/4 v2, 0x1

    :try_start_b1
    iget-object v12, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sink:Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;

    iget-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->route()Ljava/lang/String;

    move-result-object v16

    invoke-interface/range {v12 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;->changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    :try_end_bc
    .catchall {:try_start_b1 .. :try_end_bc} :catchall_cb

    .line 510
    nop

    .line 512
    or-int/lit8 v8, p1, 0x2

    const/4 v2, 0x4

    const-wide/16 v4, 0x0

    const/4 v7, 0x0

    move-object v6, v15

    move-object/from16 v3, v17

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    .line 513
    nop

    .line 514
    return-void

    .line 512
    :catchall_cb
    move-exception v0

    move-object v6, v15

    move-object/from16 v3, v17

    goto :goto_d9

    :catchall_d0
    move-exception v0

    move-object v3, v7

    move v2, v11

    move-object v6, v15

    goto :goto_d9

    :catchall_d5
    move-exception v0

    move-object v6, v2

    move-object v3, v7

    move v2, v11

    :goto_d9
    if-eqz v2, :cond_dc

    move v11, v8

    :cond_dc
    or-int v8, p1, v11

    const/4 v2, 0x4

    const-wide/16 v4, 0x0

    const/16 v7, 0x8

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    .line 513
    throw v0

    .line 490
    :cond_e9
    :goto_e9
    return-void
.end method

.method private recoverNetaControls()V
    .registers 10

    .line 407
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->retryable()Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_11

    goto :goto_2a

    .line 408
    :cond_11
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;-><init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 409
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->start()V

    .line 410
    return-void

    .line 407
    :cond_2a
    :goto_2a
    return-void
.end method

.method private route()Ljava/lang/String;
    .registers 3

    .line 115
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

    .line 450
    nop

    .line 451
    const/4 v0, 0x0

    if-nez p1, :cond_5

    return-object v0

    .line 452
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

    .line 453
    if-eqz v2, :cond_a

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    goto :goto_a

    .line 454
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

    .line 455
    :cond_38
    nop

    .line 456
    move-object v1, v2

    goto :goto_a

    .line 457
    :cond_3b
    return-object v1
.end method

.method private uniqueToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 4

    .line 460
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 461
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
    .registers 10

    .line 464
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_b4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_b4

    .line 465
    :cond_10
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_29

    .line 466
    :cond_1f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 467
    :goto_29
    if-eqz v0, :cond_32

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    const/4 v0, 0x2

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v2

    .line 468
    :cond_32
    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_ab

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v3

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v3, v7

    if-nez v0, :cond_ab

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->recoveredSelection:Z

    if-eqz v0, :cond_59

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v3, v5

    if-ltz v0, :cond_ab

    .line 469
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v3, v5

    if-eqz v0, :cond_59

    goto :goto_ab

    .line 472
    :cond_59
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_78

    .line 473
    const-string v0, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    const/4 v0, 0x4

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v2

    .line 475
    :cond_78
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-eqz v0, :cond_91

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_91

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followTokenValid(Landroid/media/session/MediaController;)Z

    move-result v0

    if-nez v0, :cond_91

    .line 476
    const-string v0, "\u81ea\u52a8\u8ddf\u968f\u4f1a\u8bdd\u4e0d\u518d\u660e\u786e\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    const/4 v0, 0x5

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v2

    .line 478
    :cond_91
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_a8

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v3, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_a8

    .line 479
    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u6388\u6743\u5df2\u5931\u6548"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    const/4 v0, 0x6

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v2

    .line 481
    :cond_a8
    iput v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v1

    .line 470
    :cond_ab
    :goto_ab
    const-string v0, "\u5e94\u7528\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    const/4 v0, 0x3

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    return v2

    .line 464
    :cond_b4
    :goto_b4
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticValidReason:I

    const/16 v0, 0x16

    const/16 v1, 0xa

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    return v2
.end method


# virtual methods
.method activateRestoredDisplay()V
    .registers 2

    .line 89
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 90
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicationDeferred:Z

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_19

    .line 91
    :cond_12
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicationDeferred:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    .line 92
    return-void

    .line 90
    :cond_19
    :goto_19
    return-void
.end method

.method authorizeNetaWrite(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;I)Z
    .registers 5

    .line 594
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_18

    .line 595
    const/4 v0, 0x3

    if-ne p2, v0, :cond_f

    const/4 p2, 0x7

    goto :goto_10

    :cond_f
    const/4 p2, 0x6

    .line 594
    :goto_10
    const-wide/16 v0, 0x0

    invoke-static {p1, p0, p2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->consumeUiControl(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result p1

    if-eqz p1, :cond_1a

    :cond_18
    const/4 p1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    return p1
.end method

.method close()V
    .registers 5

    .line 562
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

    .line 563
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v2, 0x0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 564
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->close(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string v3, "\u8fde\u63a5\u5df2\u5173\u95ed"

    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V

    .line 565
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

    .line 566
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

    .line 567
    :cond_52
    :goto_52
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 568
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

    .line 569
    :cond_63
    :goto_63
    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    .line 570
    return-void
.end method

.method closed()Z
    .registers 2

    .line 583
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    return v0
.end method

.method command(IJ)Z
    .registers 5

    .line 528
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->command(IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    return p1
.end method

.method command(IJLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    .registers 23

    .line 530
    move-object/from16 v1, p0

    move/from16 v0, p1

    move-wide/from16 v2, p2

    move-object/from16 v4, p4

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 531
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_ec

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v5, :cond_ec

    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v5, :cond_22

    invoke-static {v4, v1, v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->uiControlCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result v5

    if-nez v5, :cond_22

    goto/16 :goto_ec

    .line 533
    :cond_22
    :try_start_22
    iget-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v5, :cond_38

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v5

    if-nez v5, :cond_38

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u97f3\u6e90"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v6

    .line 534
    :cond_38
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v5

    .line 535
    const-wide/16 v7, 0x0

    if-nez v5, :cond_44

    move-wide v9, v7

    goto :goto_48

    :cond_44
    invoke-virtual {v5}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v9

    .line 536
    :goto_48
    const/4 v5, 0x4

    const/4 v11, 0x3

    const/4 v12, 0x2

    const/4 v13, 0x5

    const/4 v14, 0x1

    if-ne v0, v14, :cond_52

    const-wide/16 v15, 0x4

    goto :goto_67

    .line 537
    :cond_52
    if-ne v0, v12, :cond_57

    const-wide/16 v15, 0x2

    goto :goto_67

    .line 538
    :cond_57
    if-ne v0, v11, :cond_5c

    const-wide/16 v15, 0x20

    goto :goto_67

    .line 539
    :cond_5c
    if-ne v0, v5, :cond_61

    const-wide/16 v15, 0x10

    goto :goto_67

    .line 540
    :cond_61
    if-ne v0, v13, :cond_66

    const-wide/16 v15, 0x100

    goto :goto_67

    :cond_66
    move-wide v15, v7

    .line 541
    :goto_67
    cmp-long v17, v15, v7

    if-eqz v17, :cond_e4

    and-long/2addr v9, v15

    cmp-long v9, v9, v7

    if-eqz v9, :cond_e4

    if-ne v0, v13, :cond_78

    cmp-long v9, v2, v7

    if-gez v9, :cond_78

    goto/16 :goto_e4

    .line 542
    :cond_78
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v9, v0}, Lcom/hozonauto/netahome/dockcard/media/ExternalLyrics;->beforeCommand(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;I)V

    .line 543
    iget-boolean v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v9, :cond_b1

    .line 545
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v9

    if-eqz v9, :cond_b0

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v9, :cond_b0

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v9}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v9

    invoke-direct {v1, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->uniqueToken(Landroid/media/session/MediaSession$Token;)Z

    move-result v9

    if-eqz v9, :cond_b0

    .line 546
    invoke-static {v4, v1, v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->uiControlCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result v9

    if-nez v9, :cond_9e

    goto :goto_b0

    .line 547
    :cond_9e
    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v9}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v9

    .line 548
    if-eqz v9, :cond_af

    invoke-virtual {v9}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v9

    and-long/2addr v9, v15

    cmp-long v7, v9, v7

    if-nez v7, :cond_b1

    :cond_af
    return v6

    .line 546
    :cond_b0
    :goto_b0
    return v6

    .line 550
    :cond_b1
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v7

    .line 551
    if-eqz v7, :cond_e3

    iget-boolean v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v8, :cond_c4

    invoke-static {v4, v1, v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->consumeUiControl(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result v4

    if-nez v4, :cond_c4

    goto :goto_e3

    .line 552
    :cond_c4
    if-ne v0, v14, :cond_ca

    invoke-virtual {v7}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_e1

    .line 553
    :cond_ca
    if-ne v0, v12, :cond_d0

    invoke-virtual {v7}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_e1

    .line 554
    :cond_d0
    if-ne v0, v11, :cond_d6

    invoke-virtual {v7}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_e1

    .line 555
    :cond_d6
    if-ne v0, v5, :cond_dc

    invoke-virtual {v7}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_e1

    .line 556
    :cond_dc
    if-ne v0, v13, :cond_e2

    invoke-virtual {v7, v2, v3}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V
    :try_end_e1
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_e1} :catch_e5

    .line 558
    :goto_e1
    return v14

    .line 557
    :cond_e2
    return v6

    .line 551
    :cond_e3
    :goto_e3
    return v6

    .line 541
    :cond_e4
    :goto_e4
    return v6

    .line 559
    :catch_e5
    move-exception v0

    const-string v0, "\u63a7\u5236\u5df2\u65ad\u5f00"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v6

    .line 531
    :cond_ec
    :goto_ec
    return v6
.end method

.method connect()V
    .registers 6

    .line 160
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->log(II)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 161
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_1e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 163
    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->browserRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_2e

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    return-void

    .line 166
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

    .line 179
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->connect()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_51} :catch_52

    .line 180
    goto :goto_58

    :catch_52
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u4e0d\u53ef\u8fde\u63a5"

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->compatible(Ljava/lang/String;)V

    .line 181
    :goto_58
    return-void
.end method

.method connectContinuedObserved(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;)V
    .registers 8

    .line 234
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    .line 235
    const/4 v1, 0x0

    if-eqz p1, :cond_12

    iget v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->scope:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_12

    move v2, v0

    goto :goto_13

    :cond_12
    move v2, v1

    :goto_13
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    .line 236
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicationDeferred:Z

    .line 237
    if-eqz p1, :cond_24

    iget-boolean v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->explicitPublic:Z

    if-nez v2, :cond_24

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-nez v2, :cond_24

    move v1, v0

    :cond_24
    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    const-string v1, "\u5df2\u9009\u97f3\u6e90\u89c2\u5bdf\u4ea4\u8fd8"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 238
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 239
    const-string v1, "\u89c2\u5bdf\u4ea4\u8fd8\u51ed\u636e\u5df2\u5931\u6548"

    if-eqz p1, :cond_9c

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v2

    if-eqz v2, :cond_9c

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_9c

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->uid:I

    if-ne v2, v3, :cond_9c

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->updated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_9c

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    iget-wide v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->installed:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_5c

    goto :goto_9c

    .line 242
    :cond_5c
    :try_start_5c
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v3, "media_session"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    iput-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 243
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v2, :cond_72

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 244
    :cond_72
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 245
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 246
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_94

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, p1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result p1

    if-nez p1, :cond_94

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_94
    .catch Ljava/lang/RuntimeException; {:try_start_5c .. :try_end_94} :catch_95

    .line 247
    :cond_94
    goto :goto_9b

    :catch_95
    move-exception p1

    const-string p1, "\u89c2\u5bdf\u4ea4\u8fd8\u5c1a\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 248
    :goto_9b
    return-void

    .line 240
    :cond_9c
    :goto_9c
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method connectObserved(Landroid/media/session/MediaController;)V
    .registers 7

    .line 184
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    const-string v1, "\u5b9e\u9645\u64ad\u653e\u81ea\u52a8\u8ddf\u968f"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 185
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 186
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followTokenValid(Landroid/media/session/MediaController;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string p1, "\u81ea\u52a8\u8ddf\u968f\u4f1a\u8bdd\u4e0d\u518d\u552f\u4e00\u6216\u8eab\u4efd\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 188
    :cond_1d
    :try_start_1d
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 189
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

    .line 190
    :cond_3c
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 191
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 192
    goto :goto_58

    .line 189
    :cond_4c
    :goto_4c
    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_51} :catch_52

    return-void

    .line 192
    :catch_52
    move-exception p1

    const-string p1, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u6388\u6743\u6216\u8eab\u4efd\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 193
    :goto_58
    return-void
.end method

.method connectSelectedObserved(Landroid/media/session/MediaController;)V
    .registers 7

    .line 219
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    const-string v1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u81ea\u52a8\u6062\u590d"

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->browserFailure:Ljava/lang/String;

    .line 220
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 221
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

    .line 223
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

    .line 224
    :cond_37
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 225
    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_45

    goto :goto_6b

    .line 226
    :cond_45
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaSessionManager;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    .line 227
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v1, :cond_5b

    const-string p1, "\u7cfb\u7edf\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 228
    :cond_5b
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sessionListener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->main:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->listening:Z

    .line 229
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->attach(Landroid/media/session/MediaController;)V

    .line 230
    goto :goto_7d

    .line 225
    :cond_6b
    :goto_6b
    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u5c1a\u672a\u786e\u8ba4\u64ad\u653e"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void

    .line 223
    :cond_71
    :goto_71
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u5305\u540d\u4e0d\u7b26"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V
    :try_end_76
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_76} :catch_77

    return-void

    .line 230
    :catch_77
    move-exception p1

    const-string p1, "\u9009\u4e2d\u97f3\u6e90\u4f1a\u8bdd\u6062\u590d\u672a\u786e\u8ba4"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    .line 231
    :goto_7d
    return-void

    .line 221
    :cond_7e
    :goto_7e
    const-string p1, "\u5e94\u7528\u8eab\u4efd\u6216\u7248\u672c\u5df2\u53d8\u5316"

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-void
.end method

.method continuationSeed()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;
    .registers 12

    .line 250
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return-object v1

    .line 251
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

    .line 252
    :cond_25
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->destroyedToken:Z

    if-nez v0, :cond_bb

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-nez v0, :cond_2f

    goto/16 :goto_bb

    .line 254
    :cond_2f
    :try_start_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_b8

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 255
    invoke-static {v0, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b8

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_b8

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_b8

    .line 256
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_62

    goto :goto_b8

    .line 257
    :cond_62
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 258
    if-nez v0, :cond_70

    move-object v0, v1

    goto :goto_74

    :cond_70
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 259
    :goto_74
    if-eqz v0, :cond_b7

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x40

    if-le v2, v3, :cond_7f

    goto :goto_b7

    .line 260
    :cond_7f
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->unique(Ljava/util/List;)Landroid/media/session/MediaController;

    move-result-object v0

    .line 261
    if-eqz v0, :cond_b6

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_96

    goto :goto_b6

    .line 262
    :cond_96
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_b0

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_b0

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-nez v0, :cond_b0

    const/4 v0, 0x1

    goto :goto_b1

    :cond_b0
    const/4 v0, 0x0

    :goto_b1
    move v10, v0

    invoke-direct/range {v2 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Seed;-><init>(Landroid/media/session/MediaController;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;IJJZ)V
    :try_end_b5
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_b5} :catch_b9

    return-object v2

    .line 261
    :cond_b6
    :goto_b6
    return-object v1

    .line 259
    :cond_b7
    :goto_b7
    return-object v1

    .line 256
    :cond_b8
    :goto_b8
    return-object v1

    .line 263
    :catch_b9
    move-exception v0

    return-object v1

    .line 252
    :cond_bb
    :goto_bb
    return-object v1
.end method

.method currentDisplayTrackEpoch()J
    .registers 4

    .line 65
    const-wide/16 v0, -0x1

    :try_start_2
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v2

    if-nez v2, :cond_9

    return-wide v0

    .line 66
    :cond_9
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observeDisplayTrack(Landroid/media/MediaMetadata;)V

    .line 67
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredTrackEpoch:J
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_14} :catch_15

    return-wide v0

    .line 68
    :catch_15
    move-exception v2

    const-string v2, "\u66f2\u76ee\u4fe1\u606f\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return-wide v0
.end method

.method delegateConfirmation()I
    .registers 2

    .line 271
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirmed:I

    return v0
.end method

.method displayCurrent()Z
    .registers 4

    .line 78
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_22

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;->issuer:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    .line 79
    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->valid(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Landroid/media/session/MediaController;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    .line 78
    :goto_23
    return v0
.end method

.method displayProof()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;
    .registers 2

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return-object v0
.end method

.method expectedInstalled()J
    .registers 3

    .line 210
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    return-wide v0
.end method

.method expectedUid()I
    .registers 2

    .line 208
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    return v0
.end method

.method expectedUpdated()J
    .registers 3

    .line 209
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    return-wide v0
.end method

.method liveToggleCommand()I
    .registers 4

    .line 83
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v1

    if-nez v1, :cond_8

    return v0

    .line 84
    :cond_8
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 85
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_18} :catch_1f

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1d

    const/4 v0, 0x2

    goto :goto_1e

    :cond_1d
    const/4 v0, 0x1

    :cond_1e
    :goto_1e
    return v0

    .line 86
    :catch_1f
    move-exception v1

    const-string v1, "\u64ad\u653e\u72b6\u6001\u4e0d\u53ef\u8bfb\u53d6"

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    return v0
.end method

.method matchesToken(Landroid/media/session/MediaSession$Token;)Z
    .registers 3

    .line 383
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

    .line 585
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaClick(ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    return p1
.end method

.method netaClick(ZLcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    .registers 6

    .line 587
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 588
    if-eqz p1, :cond_7

    const/4 v0, 0x7

    goto :goto_8

    :cond_7
    const/4 v0, 0x6

    .line 589
    :goto_8
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v1

    if-eqz v1, :cond_28

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    if-eqz v1, :cond_28

    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v1, :cond_1e

    .line 590
    const-wide/16 v1, 0x0

    invoke-static {p2, p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->uiControlCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;IJ)Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_1e
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->netaControls:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    .line 591
    invoke-virtual {v0, p1, p0, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->click(ZLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    goto :goto_29

    :cond_28
    const/4 p1, 0x0

    .line 589
    :goto_29
    return p1
.end method

.method netaState()Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    .registers 3

    .line 598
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

    .line 413
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revokeRoute(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;)V

    return-void

    .line 414
    :cond_8
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_25

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    iget-wide v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    move-object v2, p0

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->commitStrictAppRoute(JLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V

    goto :goto_30

    .line 415
    :cond_25
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->strictAttempt:J

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v5, 0x0

    move-wide v1, v0

    const/4 v0, 0x4

    move-object v3, p0

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->rejected(IJLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V

    .line 416
    :goto_30
    return-void
.end method

.method reconcileDelegated(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I
    .registers 23

    .line 331
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 332
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v2

    const/16 v10, 0x9

    if-nez v2, :cond_18

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 333
    :cond_18
    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v2, :cond_27

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->displayCurrent()Z

    move-result v2

    if-nez v2, :cond_27

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 334
    :cond_27
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    const/4 v7, 0x2

    if-nez v2, :cond_31

    invoke-direct {v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 336
    :cond_31
    const/4 v11, 0x3

    :try_start_32
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v3, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v2, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_49

    .line 337
    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_43

    const/16 v0, 0x8

    goto :goto_44

    :cond_43
    move v0, v11

    :goto_44
    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 338
    :cond_49
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateIdentity()Z

    move-result v2

    const/4 v3, 0x7

    if-nez v2, :cond_55

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 339
    :cond_55
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    const-string v4, "media_session"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaSessionManager;

    .line 340
    const/4 v4, 0x0

    if-nez v2, :cond_64

    move-object v2, v4

    goto :goto_68

    :cond_64
    invoke-virtual {v2, v4}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v2

    .line 341
    :goto_68
    if-eqz v2, :cond_1fc

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x40

    if-le v5, v6, :cond_74

    goto/16 :goto_1fc

    .line 342
    :cond_74
    nop

    .line 343
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 344
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 345
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_83
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v12, 0x1

    if-eqz v8, :cond_f9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/session/MediaController;

    .line 346
    if-eqz v8, :cond_f4

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v14

    if-eqz v14, :cond_f4

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_9f

    goto :goto_f4

    .line 347
    :cond_9f
    nop

    .line 348
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_a4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_d4

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/media/session/MediaController;

    invoke-virtual {v15}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v7

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v13

    invoke-virtual {v7, v13}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d2

    .line 349
    invoke-virtual {v15}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d1

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 350
    :cond_d1
    goto :goto_d5

    .line 348
    :cond_d2
    const/4 v7, 0x2

    goto :goto_a4

    :cond_d4
    const/4 v12, 0x0

    .line 352
    :goto_d5
    if-eqz v12, :cond_d9

    const/4 v7, 0x2

    goto :goto_83

    .line 353
    :cond_d9
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 354
    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f2

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v4, v8

    .line 355
    :cond_f2
    const/4 v7, 0x2

    goto :goto_83

    .line 346
    :cond_f4
    :goto_f4
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 356
    :cond_f9
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v2

    if-nez v2, :cond_106

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 358
    :cond_106
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v12, :cond_112

    const/4 v0, 0x6

    invoke-direct {v1, v0, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirm(ILjava/util/ArrayList;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I

    move-result v0

    return v0

    .line 359
    :cond_112
    if-nez v4, :cond_11a

    const/4 v0, 0x4

    invoke-direct {v1, v0, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirm(ILjava/util/ArrayList;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I

    move-result v0

    return v0

    .line 360
    :cond_11a
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_130

    const/4 v0, 0x5

    invoke-direct {v1, v0, v6, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateConfirm(ILjava/util/ArrayList;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)I

    move-result v0

    return v0

    .line 361
    :cond_130
    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    .line 362
    invoke-virtual {v4}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v2

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v7

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v13

    .line 363
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-eqz v4, :cond_154

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->displayState(Landroid/media/session/PlaybackState;)Z

    move-result v4

    if-nez v4, :cond_154

    const-string v0, "\u9009\u4e2d\u97f3\u6e90\u5c1a\u672a\u5c31\u7eea"

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->fail(Ljava/lang/String;)V

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 364
    :cond_154
    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-nez v4, :cond_15c

    if-eqz v2, :cond_1f7

    if-eqz v13, :cond_1f7

    :cond_15c
    if-eqz v7, :cond_1f7

    invoke-static {v2, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameMetadata(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;)Z

    move-result v2

    if-nez v2, :cond_166

    goto/16 :goto_1f7

    .line 365
    :cond_166
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    invoke-static {v2, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSameMetadata(Landroid/media/MediaMetadata;Landroid/media/MediaMetadata;)Z

    move-result v2

    if-nez v2, :cond_170

    move v14, v12

    goto :goto_171

    :cond_170
    const/4 v14, 0x0

    :goto_171
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    invoke-static {v2, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateSamePlayback(Landroid/media/session/PlaybackState;Landroid/media/session/PlaybackState;)Z

    move-result v2

    if-nez v2, :cond_17b

    move v15, v12

    goto :goto_17c

    :cond_17b
    const/4 v15, 0x0

    .line 366
    :goto_17c
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateIdentity()Z

    move-result v2

    if-nez v2, :cond_187

    invoke-direct {v1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 367
    :cond_187
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v2

    if-nez v2, :cond_194

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 368
    :cond_194
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->next()J

    move-result-wide v2

    .line 369
    const-wide/16 v4, 0x0

    const/4 v6, 0x3

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticLink(JJI)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    move-result-object v4

    .line 370
    if-eqz v15, :cond_1a4

    const/16 v16, 0x2

    goto :goto_1a6

    :cond_1a4
    const/16 v16, 0x0

    :goto_1a6
    or-int v8, v14, v16

    .line 369
    move-wide/from16 v18, v2

    move-object v3, v4

    move-wide/from16 v4, v18

    const/16 v2, 0x8

    move-object v6, v7

    const/4 v7, 0x0

    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->follow(ILcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;JLandroid/media/session/PlaybackState;II)V

    move-wide v2, v4

    .line 371
    if-nez v14, :cond_1be

    if-nez v15, :cond_1be

    const/16 v17, 0x0

    return v17

    :cond_1be
    const/16 v17, 0x0

    .line 372
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->valid()Z

    move-result v4

    if-nez v4, :cond_1cb

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 373
    :cond_1cb
    if-eqz v14, :cond_1cf

    iput-object v13, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->metadata:Landroid/media/MediaMetadata;

    .line 374
    :cond_1cf
    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->state:Landroid/media/session/PlaybackState;

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticInput:J

    iput v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->diagnosticSource:I

    .line 376
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publish()V

    .line 378
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0, v1, v2, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->delegateCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)Z

    move-result v0

    if-nez v0, :cond_1e5

    invoke-direct {v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 379
    :cond_1e5
    if-eqz v14, :cond_1ea

    const/16 v2, 0x100

    goto :goto_1ec

    :cond_1ea
    move/from16 v2, v17

    :goto_1ec
    or-int/lit8 v0, v2, 0x1

    if-eqz v15, :cond_1f3

    const/16 v13, 0x200

    goto :goto_1f5

    :cond_1f3
    move/from16 v13, v17

    :goto_1f5
    or-int/2addr v0, v13

    return v0

    .line 364
    :cond_1f7
    :goto_1f7
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0

    .line 341
    :cond_1fc
    :goto_1fc
    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0
    :try_end_200
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_200} :catch_201

    return v0

    .line 380
    :catch_201
    move-exception v0

    invoke-direct {v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->delegateReset(I)I

    move-result v0

    return v0
.end method

.method recoverableSelection()Z
    .registers 7

    .line 212
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->publicRoute:Z

    if-eqz v0, :cond_4c

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->observedRoute:Z

    if-nez v0, :cond_4c

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    if-nez v0, :cond_4c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_4c

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    if-ltz v0, :cond_4c

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_4c

    .line 213
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageUpdated()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUpdated:J

    cmp-long v0, v0, v4

    if-nez v0, :cond_4c

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_4c

    .line 214
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->packageInstalled()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedInstalled:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_4c

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->expectedUid:I

    .line 215
    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4c

    const/4 v0, 0x1

    goto :goto_4d

    :cond_4c
    const/4 v0, 0x0

    .line 212
    :goto_4d
    return v0
.end method

.method restoredDisplay()Z
    .registers 2

    .line 75
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->restoredDisplay:Z

    return v0
.end method

.method restoredTrackChangedForSink()Z
    .registers 5

    .line 71
    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->currentDisplayTrackEpoch()J

    move-result-wide v0

    .line 72
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_13

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sinkTrackEpoch:J

    cmp-long v2, v0, v2

    if-eqz v2, :cond_11

    goto :goto_13

    :cond_11
    const/4 v2, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v2, 0x1

    .line 73
    :goto_14
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->sinkTrackEpoch:J

    return v2
.end method

.method returnObservationBeforeRetirement()V
    .registers 4

    .line 525
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 526
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->closed:Z

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->browserRouteFailed(Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Z)V

    .line 527
    :cond_f
    return-void
.end method

.method strictMembershipSensitive()Z
    .registers 2

    .line 411
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->continuation:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Proof;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
