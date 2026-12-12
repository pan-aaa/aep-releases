.class public final Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;
.super Ljava/lang/Object;
.source "MusicFrameworkSession.java"


# instance fields
.field private browser:Landroid/media/browse/MediaBrowser;

.field private final callback:Landroid/media/session/MediaController$Callback;

.field private final candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private controller:Landroid/media/session/MediaController;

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

    .line 128
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 129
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

    .line 132
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V

    .line 133
    :cond_2
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 134
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 135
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

    .line 136
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 137
    return-void

    .line 130
    :cond_4
    :goto_1
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u8eab\u4efd\u4e0d\u7b26"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void
.end method

.method private static empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
    .locals 14

    .line 220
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

    .line 226
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 227
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p2, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 228
    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->close()V

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->empty(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 229
    return-void
.end method

.method private fallback()V
    .locals 2

    .line 113
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 115
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->disconnect()V

    .line 116
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    const-string v1, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 117
    const-string v0, "\u5a92\u4f53\u670d\u52a1\u672a\u8fde\u63a5\uff0c\u4e14\u5f53\u524d\u6ca1\u6709\u7cfb\u7edf\u4f1a\u8bdd\u8bfb\u53d6\u6388\u6743\uff1b\u53ef\u5148\u6253\u5f00\u97f3\u4e50\u5e94\u7528\u540e\u91cd\u8bd5"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 120
    :cond_2
    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    .line 121
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v0

    .line 122
    if-nez v0, :cond_3

    const-string v0, "\u6240\u9009\u5e94\u7528\u6ca1\u6709\u552f\u4e00\u53ef\u8bfb\u64ad\u653e\u4f1a\u8bdd\uff0c\u8bf7\u5148\u6253\u5f00\u5e94\u7528\u64ad\u653e\u540e\u91cd\u8bd5"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_not_ready:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 123
    :cond_3
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->attach(Landroid/media/session/MediaController;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 124
    goto :goto_0

    :catch_0
    move-exception v0

    const-string v0, "\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd\u4e0d\u53ef\u8bfb\u53d6"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 125
    :goto_0
    return-void

    .line 113
    :cond_4
    :goto_1
    return-void
.end method

.method private identity()Z
    .locals 6

    .line 94
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 95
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

    .line 96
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

    .line 95
    :goto_0
    return v0

    .line 97
    :catch_0
    move-exception v1

    return v0
.end method

.method private log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    .locals 8

    .line 223
    iget-wide v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->generation:J

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 224
    return-void
.end method

.method private publish()V
    .locals 26

    .line 140
    move-object/from16 v1, p0

    const-string v0, "\n"

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v2, :cond_17

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-nez v2, :cond_0

    goto/16 :goto_f

    .line 142
    :cond_0
    :try_start_0
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v0, "\u5e94\u7528\u5df2\u66f4\u65b0\u6216\u8eab\u4efd\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 143
    :cond_1
    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v2, :cond_3

    .line 144
    invoke-direct {v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v2

    .line 145
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 146
    :cond_2
    const-string v0, "\u6240\u9009\u5e94\u7528\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316\uff0c\u8bf7\u91cd\u65b0\u8fde\u63a5"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 149
    :cond_3
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v2

    .line 150
    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    .line 151
    const-wide/16 v4, 0x0

    if-nez v3, :cond_4

    move-wide v6, v4

    goto :goto_0

    :cond_4
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v6

    .line 152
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

    .line 153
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

    .line 154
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

    .line 155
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

    .line 156
    :goto_5
    if-nez v2, :cond_9

    move-wide/from16 v24, v4

    goto :goto_6

    :cond_9
    const-string v12, "android.media.metadata.DURATION"

    invoke-virtual {v2, v12}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    move-wide/from16 v24, v12

    .line 157
    :goto_6
    if-nez v3, :cond_a

    move-wide/from16 v22, v4

    goto :goto_7

    :cond_a
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v12

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    move-wide/from16 v22, v12

    .line 158
    :goto_7
    new-instance v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    if-nez v3, :cond_b

    const-string v13, "\u4f1a\u8bdd\u5df2\u8fde\u63a5\uff0c\u7b49\u5f85\u64ad\u653e\u72b6\u6001"

    goto :goto_8

    :cond_b
    const-string v13, "\u5df2\u8fde\u63a5\u6240\u9009\u5e94\u7528\u5a92\u4f53\u4f1a\u8bdd"

    .line 159
    :goto_8
    if-eqz v17, :cond_c

    const-wide/16 v18, 0x2

    goto :goto_9

    :cond_c
    const-wide/16 v18, 0x4

    :goto_9
    move-wide/from16 v20, v4

    move-wide/from16 v4, v18

    invoke-static {v6, v7, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v4

    if-nez v4, :cond_e

    .line 160
    const-wide/16 v4, 0x200

    invoke-static {v6, v7, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_a

    :cond_d
    const/16 v18, 0x0

    goto :goto_b

    :cond_e
    :goto_a
    const/16 v18, 0x1

    :goto_b
    const-wide/16 v4, 0x10

    invoke-static {v6, v7, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v19

    .line 161
    const-wide/16 v4, 0x20

    invoke-static {v6, v7, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v4

    cmp-long v5, v24, v20

    if-lez v5, :cond_f

    const-wide/16 v9, 0x100

    invoke-static {v6, v7, v9, v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->supported(JJ)Z

    move-result v6

    if-eqz v6, :cond_f

    const/16 v21, 0x1

    goto :goto_c

    :cond_f
    const/16 v21, 0x0

    :goto_c
    const/16 v16, 0x1

    move/from16 v20, v4

    invoke-direct/range {v12 .. v25}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZZZZZJJ)V

    .line 163
    if-eqz v2, :cond_10

    .line 164
    const-string v4, "android.media.metadata.ALBUM_ART"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 165
    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    if-nez v4, :cond_10

    const-string v4, "android.media.metadata.ART"

    invoke-virtual {v2, v4}, Landroid/media/MediaMetadata;->getBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v12, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artwork:Landroid/graphics/Bitmap;

    .line 167
    :cond_10
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->observer:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;

    invoke-interface {v2, v12}, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Observer;->changed(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 168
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

    .line 169
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ltz v2, :cond_16

    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    const/4 v4, 0x2

    if-nez v2, :cond_12

    if-eqz v3, :cond_12

    iget-boolean v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPlaying:Z

    if-eqz v2, :cond_11

    .line 170
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    if-ne v2, v8, :cond_12

    goto :goto_d

    :cond_11
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    if-eq v2, v4, :cond_15

    :cond_12
    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    const/4 v5, 0x1

    if-eq v2, v5, :cond_13

    iget v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ne v2, v4, :cond_14

    :cond_13
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->previousTrack:Ljava/lang/String;

    .line 171
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_14
    iget v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ne v0, v8, :cond_16

    if-eqz v3, :cond_16

    iget-wide v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    sub-long v22, v22, v2

    .line 172
    invoke-static/range {v22 .. v23}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/16 v4, 0x5dc

    cmp-long v0, v2, v4

    if-gez v0, :cond_16

    .line 173
    :cond_15
    :goto_d
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    iget v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 174
    const/4 v0, -0x1

    iput v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 176
    :cond_16
    goto :goto_e

    :catch_0
    move-exception v0

    const-string v0, "\u5a92\u4f53\u72b6\u6001\u8bfb\u53d6\u5931\u8d25"

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {v1, v0, v2}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 177
    :goto_e
    return-void

    .line 140
    :cond_17
    :goto_f
    return-void
.end method

.method private static supported(JJ)Z
    .locals 0

    .line 217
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

    .line 218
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

    .line 101
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    const-string v1, "media_session"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 102
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 103
    :cond_0
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 104
    nop

    .line 105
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

    .line 106
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 107
    :cond_1
    move-object v2, v3

    .line 105
    :cond_2
    goto :goto_0

    .line 109
    :cond_3
    return-object v2
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 231
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    .line 232
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    .line 234
    :cond_0
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    :try_start_1
    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->disconnect()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 235
    :cond_1
    :goto_1
    return-void
.end method

.method public command(IJ)V
    .locals 13

    .line 180
    const-string v0, "\n"

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->closed:Z

    if-nez v1, :cond_16

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 181
    :cond_0
    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    if-ltz v1, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->worker_busy:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    return-void

    .line 183
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->identity()Z

    move-result v1

    if-nez v1, :cond_2

    const-string p1, "\u5e94\u7528\u8eab\u4efd\u5df2\u53d8\u5316"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 184
    :cond_2
    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->publicSession:Z

    if-eqz v1, :cond_4

    .line 185
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->unique()Landroid/media/session/MediaController;

    move-result-object v1

    .line 186
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 187
    :cond_3
    const-string p1, "\u64ad\u653e\u4f1a\u8bdd\u5df2\u53d8\u5316"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    return-void

    .line 190
    :cond_4
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 191
    const-wide/16 v2, 0x0

    if-nez v1, :cond_5

    move-wide v4, v2

    goto :goto_0

    :cond_5
    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v4

    .line 192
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

    .line 193
    :goto_1
    const/4 v9, 0x2

    if-nez p1, :cond_8

    if-eqz v1, :cond_7

    const-wide/16 v10, 0x2

    goto :goto_2

    :cond_7
    const-wide/16 v10, 0x4

    goto :goto_2

    .line 194
    :cond_8
    if-ne p1, v8, :cond_9

    const-wide/16 v10, 0x10

    goto :goto_2

    :cond_9
    if-ne p1, v9, :cond_a

    const-wide/16 v10, 0x20

    goto :goto_2

    .line 195
    :cond_a
    if-ne p1, v7, :cond_b

    const-wide/16 v10, 0x100

    goto :goto_2

    :cond_b
    move-wide v10, v2

    .line 196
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

    .line 199
    :cond_c
    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v4

    .line 200
    if-nez v4, :cond_d

    const-string v0, "\n\n"

    goto :goto_3

    .line 201
    :cond_d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "android.media.metadata.MEDIA_ID"

    .line 200
    invoke-virtual {v4, v10}, Landroid/media/MediaMetadata;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "android.media.metadata.TITLE"

    .line 201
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

    .line 202
    if-nez v1, :cond_e

    move v6, v8

    :cond_e
    iput-boolean v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPlaying:Z

    .line 203
    if-nez v4, :cond_f

    move-wide v4, v2

    goto :goto_4

    :cond_f
    const-string v0, "android.media.metadata.DURATION"

    invoke-virtual {v4, v0}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 204
    :goto_4
    if-ne p1, v7, :cond_10

    cmp-long v0, v4, v2

    if-gtz v0, :cond_10

    return-void

    .line 205
    :cond_10
    move-wide v6, p2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    .line 206
    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pending:I

    iget-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->operation:J

    .line 207
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v2, v3, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V

    .line 208
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 209
    if-nez p1, :cond_12

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_5

    :cond_11
    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V

    goto :goto_5

    .line 210
    :cond_12
    if-ne p1, v8, :cond_13

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_5

    .line 211
    :cond_13
    if-ne p1, v9, :cond_14

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    goto :goto_5

    .line 212
    :cond_14
    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->requestedPosition:J

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController$TransportControls;->seekTo(J)V

    .line 213
    :goto_5
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->pendingTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 214
    goto :goto_7

    .line 197
    :cond_15
    :goto_6
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unsupported:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 214
    :catch_0
    move-exception v0

    const-string p1, "\u5a92\u4f53\u63a7\u5236\u8bf7\u6c42\u5931\u8d25"

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 215
    :goto_7
    return-void

    .line 180
    :cond_16
    :goto_8
    return-void
.end method

.method public connect()V
    .locals 5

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

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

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
    new-instance v0, Landroid/media/browse/MediaBrowser;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->context:Landroid/content/Context;

    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v3, v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->candidate:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;

    invoke-direct {v3, p0}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession$5;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;)V

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/media/browse/MediaBrowser;-><init>(Landroid/content/Context;Landroid/content/ComponentName;Landroid/media/browse/MediaBrowser$ConnectionCallback;Landroid/os/Bundle;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    .line 87
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->browser:Landroid/media/browse/MediaBrowser;

    invoke-virtual {v0}, Landroid/media/browse/MediaBrowser;->connect()V

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->timeout:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 64
    :cond_2
    :goto_0
    const-string v0, "\u5e94\u7528\u8eab\u4efd\u6216\u5a92\u4f53\u670d\u52a1\u5df2\u53d8\u5316\uff0c\u8bf7\u5237\u65b0\u91cd\u9009"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 89
    :catch_0
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8fde\u63a5\u5931\u8d25"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    goto :goto_2

    .line 88
    :catch_1
    move-exception v0

    const-string v0, "\u5a92\u4f53\u670d\u52a1\u8bbf\u95ee\u88ab\u62d2\u7edd"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicFrameworkSession;->fail(Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)V

    .line 89
    :goto_1
    nop

    .line 90
    :goto_2
    return-void
.end method
