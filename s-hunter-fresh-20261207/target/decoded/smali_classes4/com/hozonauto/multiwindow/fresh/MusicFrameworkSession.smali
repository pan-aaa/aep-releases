.class public final Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;
.super Ljava/lang/Object;
.source "MusicFrameworkSession.java"


# static fields
.field private static final LYRIC_KEYS:[Ljava/lang/String;


# instance fields
.field private browser:Landroid/media/browse/MediaBrowser;

.field private final callback:Landroid/media/session/MediaController$Callback;

.field private final candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private controller:Landroid/media/session/MediaController;

.field private extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

.field private extraIsCollect:Z

.field private extraOperation:J

.field private extraSequence:J

.field private final extraTimeout:Ljava/lang/Runnable;

.field private extraTrack:Ljava/lang/String;

.field private final generation:J

.field private installed:J

.field private final main:Landroid/os/Handler;

.field private final observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

.field private operation:J

.field private pending:I

.field private final pendingTimeout:Ljava/lang/Runnable;

.field private previousTrack:Ljava/lang/String;

.field private publicSession:Z

.field private requestedPlaying:Z

.field private requestedPosition:J

.field private final tick:Ljava/lang/Runnable;

.field private final timeout:Ljava/lang/Runnable;

.field private uid:I

.field private updated:J


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 291
    const-string v0, "lyric"

    const-string v1, "lrc"

    const-string v2, "android.media.metadata.LYRICS"

    const-string v3, "android.media.metadata.LYRIC"

    const-string v4, "lyrics"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->LYRIC_KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;J)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    .line 28
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->previousTrack:Ljava/lang/String;

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$1;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    .line 34
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    .line 42
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    .line 49
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$4;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    .line 215
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$6;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTimeout:Ljava/lang/Runnable;

    .line 251
    const-wide/32 v0, 0xf4240

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraSequence:J

    .line 57
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->generation:J

    .line 58
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z
    .locals 0

    .line 17
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/session/MediaController;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/content/Context;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Landroid/media/session/MediaController;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->attach(Landroid/media/session/MediaController;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;
    .locals 0

    .line 17
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fallback()V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)I
    .locals 0

    .line 17
    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    return p0
.end method

.method static synthetic access$302(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;I)I
    .locals 0

    .line 17
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    return p1
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publish()V

    return-void
.end method

.method static synthetic access$600(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/os/Handler;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Landroid/media/browse/MediaBrowser;
    .locals 0

    .line 17
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    return-object p0
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)Z
    .locals 0

    .line 17
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    return p0
.end method

.method private attach(Landroid/media/session/MediaController;)V
    .locals 3

    .line 138
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 142
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 143
    :cond_2
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 144
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 145
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v2, :cond_3

    const/4 v2, 0x2

    goto :goto_0

    :cond_3
    const/4 v2, 0x1

    :goto_0
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 146
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 147
    return-void

    .line 140
    :cond_4
    :goto_1
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u8eab\u4efd\u4e0d\u7b26"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void
.end method

.method private static empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
    .locals 14

    .line 306
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-string v2, ""

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    invoke-direct/range {v0 .. v13}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V

    return-object v0
.end method

.method private fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    .locals 3

    .line 312
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 313
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p2, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 314
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->close()V

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 315
    return-void
.end method

.method private fallback()V
    .locals 2

    .line 123
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 125
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 126
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 127
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u672a\u8fde\u63a5\uff0c\u4e14\u5f53\u524d\u6ca1\u6709\u7cfb\u7edf\u4f1a\u8bdd\u8bfb\u53d6\u6388\u6743\uff1b\u53ef\u5148\u6253\u5f00\u97f3\u4e50\u5e94\u7528\u540e\u91cd\u8bd5"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 130
    :cond_2
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    .line 131
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v0

    .line 132
    if-nez v0, :cond_3

    const-string v0, "\u6240\u9009\u5e94\u7528\u6ca1\u6709\u552f\u4e00\u53ef\u8bfb\u64ad\u653e\u4f1a\u8bdd\uff0c\u8bf7\u5148\u6253\u5f00\u5e94\u7528\u64ad\u653e\u540e\u91cd\u8bd5"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_not_ready:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 133
    :cond_3
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->attach(Landroid/media/session/MediaController;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 134
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 135
    :goto_0
    return-void

    .line 123
    :cond_4
    :goto_1
    return-void
.end method

.method private identity()Z
    .locals 6

    .line 104
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 105
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-boolean v2, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->uid:I

    if-ne v2, v3, :cond_0

    iget-wide v2, v1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->updated:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    iget-wide v1, v1, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->installed:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    .line 106
    invoke-static {v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->signers(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 105
    :goto_0
    return v0

    .line 107
    :catch_0
    move-exception v1

    return v0
.end method

.method private log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 8

    .line 309
    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->generation:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 310
    return-void
.end method

.method private logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    .locals 9

    .line 223
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    if-ne p1, v0, :cond_0

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_0
    move-object v1, v0

    .line 224
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraIsCollect:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    goto :goto_1

    :cond_1
    const/4 v0, 0x5

    :goto_1
    move v4, v0

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->generation:J

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraOperation:J

    .line 223
    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 225
    return-void
.end method

.method private static lyrics(Landroid/media/MediaMetadata;)Ljava/lang/String;
    .locals 6

    .line 293
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->LYRIC_KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 294
    invoke-virtual {p0, v3}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 296
    :cond_0
    :try_start_0
    invoke-virtual {p0, v3}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 297
    if-eqz v3, :cond_1

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/high16 v5, 0x10000

    if-gt v4, v5, :cond_1

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 298
    :catch_0
    move-exception v3

    :cond_1
    nop

    .line 293
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 300
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method private publish()V
    .locals 26

    .line 150
    move-object/from16 v1, p0

    const-string v0, "\n"

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v2, :cond_1c

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-nez v2, :cond_0

    goto/16 :goto_10

    .line 152
    :cond_0
    :try_start_0
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v0, "\u5e94\u7528\u5df2\u66f4\u65b0\u6216\u8eab\u4efd\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 153
    :cond_1
    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v2, :cond_3

    .line 154
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v2

    .line 155
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 156
    :cond_2
    const-string v0, "\u6240\u9009\u5e94\u7528\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 159
    :cond_3
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v2

    .line 160
    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 161
    const-wide/16 v4, 0x0

    if-nez v3, :cond_4

    move-wide v6, v4

    goto :goto_0

    :cond_4
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v6

    .line 162
    :goto_0
    const/4 v8, 0x3

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v11, v8, :cond_5

    const/16 v17, 0x1

    goto :goto_1

    :cond_5
    const/16 v17, 0x0

    .line 163
    :goto_1
    const-string v11, ""

    if-nez v2, :cond_6

    move-object v14, v11

    goto :goto_2

    :cond_6
    :try_start_1
    const-string v12, "android.media.metadata.TITLE"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v14, v12

    .line 164
    :goto_2
    if-nez v2, :cond_7

    move-object v15, v11

    goto :goto_3

    :cond_7
    const-string v12, "android.media.metadata.ARTIST"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v15, v12

    .line 165
    :goto_3
    if-nez v2, :cond_8

    :goto_4
    goto :goto_5

    :cond_8
    const-string v11, "android.media.metadata.MEDIA_ID"

    invoke-virtual {v2, v11}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_4

    .line 166
    :goto_5
    if-nez v2, :cond_9

    move-wide v12, v4

    goto :goto_6

    :cond_9
    const-string v12, "android.media.metadata.DURATION"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 167
    :goto_6
    if-nez v3, :cond_a

    move-wide v9, v4

    goto :goto_7

    :cond_a
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v9

    invoke-static {v4, v5, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 168
    :goto_7
    if-eqz v17, :cond_b

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v18

    cmp-long v18, v18, v4

    if-ltz v18, :cond_b

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v18

    cmp-long v18, v18, v4

    if-lez v18, :cond_b

    .line 169
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v20

    move-wide/from16 v22, v4

    sub-long v4, v18, v20

    .line 170
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v18

    .line 171
    cmp-long v19, v4, v22

    if-lez v19, :cond_c

    const/16 v19, 0x0

    cmpl-float v19, v18, v19

    if-lez v19, :cond_c

    const/high16 v19, 0x41000000    # 8.0f

    cmpg-float v19, v18, v19

    if-gtz v19, :cond_c

    long-to-float v4, v4

    mul-float v4, v4, v18

    float-to-long v4, v4

    add-long/2addr v9, v4

    goto :goto_8

    .line 168
    :cond_b
    move-wide/from16 v22, v4

    .line 173
    :cond_c
    :goto_8
    cmp-long v4, v12, v22

    if-lez v4, :cond_d

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    :cond_d
    move-wide/from16 v22, v9

    .line 174
    move-wide/from16 v24, v12

    new-instance v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    if-nez v3, :cond_e

    const-string v5, "\u4f1a\u8bdd\u5df2\u8fde\u63a5\uff0c\u7b49\u5f85\u64ad\u653e\u72b6\u6001"

    goto :goto_9

    :cond_e
    const-string v5, "\u5df2\u8fde\u63a5\u6240\u9009\u5e94\u7528\u5a92\u4f53\u4f1a\u8bdd"

    :goto_9
    move-object v13, v5

    .line 175
    if-eqz v17, :cond_f

    const-wide/16 v9, 0x2

    goto :goto_a

    :cond_f
    const-wide/16 v9, 0x4

    :goto_a
    invoke-static {v6, v7, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v5

    if-nez v5, :cond_11

    .line 176
    const-wide/16 v9, 0x200

    invoke-static {v6, v7, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v5

    if-eqz v5, :cond_10

    goto :goto_b

    :cond_10
    const/16 v18, 0x0

    goto :goto_c

    :cond_11
    :goto_b
    const/16 v18, 0x1

    :goto_c
    const-wide/16 v9, 0x10

    invoke-static {v6, v7, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v19

    .line 177
    const-wide/16 v9, 0x20

    invoke-static {v6, v7, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v20

    if-lez v4, :cond_12

    const-wide/16 v4, 0x100

    invoke-static {v6, v7, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v4

    if-eqz v4, :cond_12

    const/16 v21, 0x1

    goto :goto_d

    :cond_12
    const/16 v21, 0x0

    :goto_d
    const/16 v16, 0x1

    invoke-direct/range {v12 .. v25}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V

    .line 179
    if-eqz v2, :cond_14

    .line 180
    const-string v4, "android.media.metadata.ALBUM"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;

    .line 181
    iput-object v11, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->mediaId:Ljava/lang/String;

    .line 182
    const-string v4, "com.luna.music.car"

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishui:Z

    .line 183
    iget-boolean v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishui:Z

    if-eqz v4, :cond_13

    .line 184
    const-string v4, "android.media.metadata.MEDIA_URI"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->shareId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    .line 185
    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-static {v11}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->shareId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    .line 187
    :cond_13
    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->lyrics(Landroid/media/MediaMetadata;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->lyrics:Ljava/lang/String;

    .line 188
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-static {v4, v3, v2}, Lcom/hozonauto/multiwindow/fresh/MusicActions;->available(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)Lcom/hozonauto/multiwindow/fresh/MusicActions;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    .line 189
    const-string v4, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 190
    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    if-nez v4, :cond_14

    const-string v4, "android.media.metadata.ART"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 192
    :cond_14
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-interface {v2, v12}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 193
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz v2, :cond_15

    iget-object v2, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    if-eqz v2, :cond_15

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTrack:Ljava/lang/String;

    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicActions;->track:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    iget-object v2, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz v2, :cond_15

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraIsCollect:Z

    if-eqz v2, :cond_15

    iget-object v2, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->actions:Lcom/hozonauto/multiwindow/fresh/MusicActions;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->heart:Z

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-boolean v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->heart:Z

    if-eq v2, v4, :cond_15

    .line 196
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v2, v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 197
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    .line 198
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTimeout:Ljava/lang/Runnable;

    invoke-virtual {v2, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    :cond_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 201
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ltz v2, :cond_1b

    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    const/4 v4, 0x2

    if-nez v2, :cond_17

    if-eqz v3, :cond_17

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPlaying:Z

    if-eqz v2, :cond_16

    .line 202
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    if-ne v2, v8, :cond_17

    goto :goto_e

    :cond_16
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    if-eq v2, v4, :cond_1a

    :cond_17
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    const/4 v5, 0x1

    if-eq v2, v5, :cond_18

    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ne v2, v4, :cond_19

    :cond_18
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->previousTrack:Ljava/lang/String;

    .line 203
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_19
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ne v0, v8, :cond_1b

    if-eqz v3, :cond_1b

    .line 204
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v2

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    sub-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v4, 0x5dc

    cmp-long v0, v2, v4

    if-gez v0, :cond_1b

    .line 205
    :cond_1a
    :goto_e
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 206
    const/4 v0, -0x1

    iput v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 208
    :cond_1b
    goto :goto_f

    :catch_0
    move-exception v0

    const-string v0, "\u5a92\u4f53\u72b6\u6001\u8bfb\u53d6\u5931\u8d25"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 209
    :goto_f
    return-void

    .line 150
    :cond_1c
    :goto_10
    return-void
.end method

.method private static supported(JJ)Z
    .locals 0

    .line 303
    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static text(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 304
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x100

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method private unique()Landroid/media/session/MediaController;
    .locals 6

    .line 111
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    const-string v1, "media_session"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 112
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 113
    :cond_0
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 114
    nop

    .line 115
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/session/MediaController;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 116
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 117
    :cond_1
    move-object v2, v3

    .line 115
    :cond_2
    goto :goto_0

    .line 119
    :cond_3
    return-object v2
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 317
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 318
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->superseded:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 319
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    .line 320
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    .line 321
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 322
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-eqz v1, :cond_1

    :try_start_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    .line 323
    :cond_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    :try_start_1
    invoke-virtual {v1}, Landroid/media/browse/MediaBrowser;->disconnect()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 324
    :cond_2
    :goto_1
    return-void
.end method

.method public command(IJ)V
    .locals 13

    .line 254
    const-string v0, "\n"

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v1, :cond_16

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 255
    :cond_0
    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ltz v1, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void

    .line 257
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v1

    if-nez v1, :cond_2

    const-string p1, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 258
    :cond_2
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v1, :cond_4

    .line 259
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v1

    .line 260
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 261
    :cond_3
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 264
    :cond_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 265
    const-wide/16 v2, 0x0

    if-nez v1, :cond_5

    move-wide v4, v2

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v4

    .line 266
    :goto_0
    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    if-ne v1, v7, :cond_6

    move v1, v8

    goto :goto_1

    :cond_6
    move v1, v6

    .line 267
    :goto_1
    const/4 v9, 0x2

    if-nez p1, :cond_8

    if-eqz v1, :cond_7

    const-wide/16 v10, 0x2

    goto :goto_2

    :cond_7
    const-wide/16 v10, 0x4

    goto :goto_2

    .line 268
    :cond_8
    if-ne p1, v8, :cond_9

    const-wide/16 v10, 0x10

    goto :goto_2

    :cond_9
    if-ne p1, v9, :cond_a

    const-wide/16 v10, 0x20

    goto :goto_2

    .line 269
    :cond_a
    if-ne p1, v7, :cond_b

    const-wide/16 v10, 0x100

    goto :goto_2

    :cond_b
    move-wide v10, v2

    .line 270
    :goto_2
    cmp-long v12, v10, v2

    if-eqz v12, :cond_15

    invoke-static {v4, v5, v10, v11}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v10

    if-nez v10, :cond_c

    if-nez p1, :cond_15

    const-wide/16 v10, 0x200

    invoke-static {v4, v5, v10, v11}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v4

    if-nez v4, :cond_c

    goto/16 :goto_6

    .line 273
    :cond_c
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v4

    .line 274
    if-nez v4, :cond_d

    const-string v0, "\n\n"

    goto :goto_3

    .line 275
    :cond_d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "android.media.metadata.MEDIA_ID"

    .line 274
    invoke-virtual {v4, v10}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "android.media.metadata.TITLE"

    .line 275
    invoke-virtual {v4, v10}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "android.media.metadata.ARTIST"

    invoke-virtual {v4, v5}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->previousTrack:Ljava/lang/String;

    .line 276
    if-nez v1, :cond_e

    move v6, v8

    :cond_e
    iput-boolean v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPlaying:Z

    .line 277
    if-nez v4, :cond_f

    move-wide v4, v2

    goto :goto_4

    :cond_f
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {v4, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 278
    :goto_4
    if-ne p1, v7, :cond_10

    cmp-long v0, v4, v2

    if-gtz v0, :cond_10

    return-void

    .line 279
    :cond_10
    move-wide v6, p2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    .line 280
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    .line 281
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v2, v3, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 282
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 283
    if-nez p1, :cond_12

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_5

    :cond_11
    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_5

    .line 284
    :cond_12
    if-ne p1, v8, :cond_13

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_5

    .line 285
    :cond_13
    if-ne p1, v9, :cond_14

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_5

    .line 286
    :cond_14
    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    .line 287
    :goto_5
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 288
    goto :goto_7

    .line 271
    :cond_15
    :goto_6
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 288
    :catch_0
    move-exception v0

    const-string p1, "\u5a92\u4f53\u63a7\u5236\u8bf7\u6c42\u5931\u8d25"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 289
    :goto_7
    return-void

    .line 254
    :cond_16
    :goto_8
    return-void
.end method

.method public connect()V
    .locals 6

    .line 62
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    .line 63
    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 66
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 67
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->uid:I

    iget-wide v3, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iput-wide v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->updated:J

    iget-wide v0, v0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->installed:J

    .line 68
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 69
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    const-string v1, "\u6b63\u5728\u8fde\u63a5\u6240\u9009\u5e94\u7528\u7684\u5a92\u4f53\u670d\u52a1"

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 70
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->system:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fallback()V

    return-void

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 72
    nop

    .line 73
    :try_start_1
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 74
    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->follow_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v3, v4, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    move-object v0, v1

    .line 75
    :goto_0
    if-eqz v0, :cond_2

    .line 76
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    .line 77
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->attach(Landroid/media/session/MediaController;)V

    .line 78
    return-void

    .line 81
    :cond_2
    new-instance v0, Landroid/media/browse/MediaBrowser;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;

    invoke-direct {v4, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    invoke-direct {v0, v2, v3, v4, v1}, Landroid/media/browse/MediaBrowser;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/media/browse/MediaBrowser$ConnectionCallback;Landroid/os/Bundle;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    .line 97
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->connect()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2

    .line 64
    :cond_3
    :goto_1
    const-string v0, "\u5e94\u7528\u8eab\u4efd\u6216\u5a92\u4f53\u670d\u52a1\u5df2\u53d8\u5316\uff0c\u8bf7\u5237\u65b0\u91cd\u9009"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    .line 99
    :catch_1
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u5931\u8d25"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    goto :goto_3

    .line 98
    :catch_2
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8bbf\u95ee\u88ab\u62d2\u7edd"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 99
    :goto_2
    nop

    .line 100
    :goto_3
    return-void
.end method

.method extra(Lcom/hozonauto/multiwindow/fresh/MusicActions;Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)V
    .locals 6

    .line 228
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 230
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    .line 231
    :goto_0
    const/4 v2, 0x4

    if-eqz v1, :cond_7

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->session:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    .line 232
    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto/16 :goto_4

    .line 235
    :cond_2
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicActions;->available(Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Landroid/media/MediaMetadata;)Lcom/hozonauto/multiwindow/fresh/MusicActions;

    move-result-object v3

    .line 236
    if-eqz v3, :cond_6

    iget-object v4, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->track:Ljava/lang/String;

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicActions;->track:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3, p2}, Lcom/hozonauto/multiwindow/fresh/MusicActions;->supports(Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_3

    .line 239
    :cond_3
    iput-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->track:Ljava/lang/String;

    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTrack:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicActions;->collect:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-ne p2, p1, :cond_4

    const/4 p1, 0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraIsCollect:Z

    .line 240
    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraSequence:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraSequence:J

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraOperation:J

    .line 241
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 242
    iget-object p1, p2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->action:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    iget-boolean p2, p2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->heart:Z

    invoke-static {p2}, Landroid/media/Rating;->newHeartRating(Z)Landroid/media/Rating;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/session/MediaController$TransportControls;->setRating(Landroid/media/Rating;)V

    goto :goto_2

    .line 243
    :cond_5
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    iget-object p2, p2, Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;->action:Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 244
    :goto_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 248
    goto :goto_5

    .line 237
    :cond_6
    :goto_3
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void

    .line 233
    :cond_7
    :goto_4
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 245
    :catch_0
    move-exception p1

    .line 246
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    if-eqz p1, :cond_8

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object p2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->logExtra(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 247
    :cond_8
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->extraAction:Lcom/hozonauto/multiwindow/fresh/MusicActions$Choice;

    .line 249
    :goto_5
    return-void

    .line 228
    :cond_9
    :goto_6
    return-void
.end method
