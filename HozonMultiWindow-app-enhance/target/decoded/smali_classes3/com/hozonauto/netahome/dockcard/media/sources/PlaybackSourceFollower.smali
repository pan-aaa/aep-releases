.class final Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
.super Ljava/lang/Object;
.source "PlaybackSourceFollower.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;,
        Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    }
.end annotation


# static fields
.field private static final LIMIT:I = 0x40


# instance fields
.field private boundToken:Landroid/media/session/MediaSession$Token;

.field private final changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private oemConflict:Z

.field private pendingAt:J

.field private pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private pendingToken:Landroid/media/session/MediaSession$Token;

.field private recoveryAt:J

.field private recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private recoveryToken:Landroid/media/session/MediaSession$Token;

.field private recoveryVisited:Z

.field private running:Z

.field private scheduledAt:J

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private suppressed:Landroid/media/session/MediaSession$Token;

.field private final watches:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;J)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 2

    .line 18
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/media/session/MediaSession$Token;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    return-object p0
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    return-object p0
.end method

.method private active()Z
    .registers 2

    .line 38
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z

    if-nez v0, :cond_c

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followerActive(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private clearRecovery()V
    .registers 3

    .line 217
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    return-void
.end method

.method private clearWatches()V
    .registers 3

    .line 307
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    goto :goto_6

    :cond_16
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 16

    .line 302
    const/16 v0, 0x9

    if-ne p1, v0, :cond_20

    if-eqz p3, :cond_20

    iget v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    if-eqz v0, :cond_20

    .line 303
    iget v1, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    iget v2, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    iget v3, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullOrigin:I

    iget v4, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSource:I

    iget v5, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullIndex:I

    iget v6, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUid:I

    iget-wide v7, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullUpdated:J

    iget-object v9, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullSelection:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v10, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->nullMonoMs:J

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->missing(IIIIIIJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;J)V

    goto :goto_35

    .line 305
    :cond_20
    const/4 v0, 0x0

    if-nez p3, :cond_25

    move v1, v0

    goto :goto_27

    :cond_25
    iget v1, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    :goto_27
    if-nez p3, :cond_2b

    move v2, v0

    goto :goto_2d

    :cond_2b
    iget v2, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    :goto_2d
    if-nez p3, :cond_30

    goto :goto_32

    :cond_30
    iget v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    :goto_32
    invoke-static {p1, p2, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 306
    :goto_35
    return-void
.end method

.method private read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 21

    .line 145
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1d

    .line 146
    if-eqz p1, :cond_11

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 147
    :cond_11
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v2

    .line 150
    :cond_1d
    :try_start_1d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_2d

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "media_session"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    .line 151
    :cond_2d
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_3d

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v2

    .line 152
    :cond_3d
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_50

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-nez v3, :cond_50

    .line 153
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    .line 155
    :cond_50
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v3, v0}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v3

    .line 156
    if-nez v3, :cond_64

    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v4

    .line 157
    :cond_64
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x40

    if-le v4, v5, :cond_80

    if-eqz p1, :cond_71

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    :cond_71
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x3

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 159
    :cond_80
    const/4 v4, 0x0

    if-eqz p1, :cond_c2

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_8a
    if-ltz v5, :cond_c2

    .line 160
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 161
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_98
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/media/session/MediaController;

    if-eqz v8, :cond_98

    iget-object v9, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v8}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_98

    move v7, v2

    goto :goto_b5

    :cond_b4
    move v7, v4

    .line 162
    :goto_b5
    if-nez v7, :cond_bf

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 159
    :cond_bf
    add-int/lit8 v5, v5, -0x1

    goto :goto_8a

    .line 164
    :cond_c2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 165
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 166
    if-eqz v7, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    if-eqz v8, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e6

    goto :goto_13e

    .line 168
    :cond_e6
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v8

    .line 169
    if-nez v8, :cond_115

    .line 170
    if-nez p1, :cond_102

    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v10, 0xa

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v9

    .line 171
    :cond_102
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-direct {v8, v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    iget-object v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v9, v10, v11}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 173
    :cond_115
    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_134

    new-instance v12, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v14

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v13, 0x8

    const/4 v15, 0x0

    move-object/from16 v17, v8

    invoke-direct/range {v12 .. v18}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v12

    .line 174
    :cond_134
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13d

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    :cond_13d
    goto :goto_cb

    .line 167
    :cond_13e
    :goto_13e
    new-instance v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v10, 0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v9 .. v15}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v9

    .line 176
    :cond_14d
    if-eqz p1, :cond_172

    .line 177
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_156
    if-ltz v3, :cond_172

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16f

    .line 178
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 177
    :cond_16f
    add-int/lit8 v3, v3, -0x1

    goto :goto_156

    .line 181
    :cond_172
    if-eqz p1, :cond_177

    invoke-direct {v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoverSelected(Ljava/util/List;)V

    .line 182
    :cond_177
    nop

    .line 183
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v4

    move v14, v9

    :goto_17e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1c7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 184
    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v6

    if-nez v6, :cond_19f

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 185
    :cond_19f
    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 186
    if-nez v6, :cond_1ba

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    .line 187
    if-eqz p1, :cond_1b0

    goto :goto_1b1

    :cond_1b0
    const/4 v2, 0x2

    :goto_1b1
    move v13, v2

    const/16 v7, 0x9

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v6 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;II)V

    .line 186
    return-object v6

    .line 188
    :cond_1ba
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1c4

    add-int/lit8 v9, v9, 0x1

    move-object v0, v11

    .line 189
    :cond_1c4
    add-int/lit8 v14, v14, 0x1

    .line 190
    goto :goto_17e

    .line 191
    :cond_1c7
    if-nez v9, :cond_1f8

    .line 193
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1cd
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1cd

    move-object v0, v6

    .line 194
    :cond_1e4
    if-nez v0, :cond_1f6

    new-instance v10, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x4

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v16}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v10

    :cond_1f6
    move-object v11, v0

    goto :goto_1f9

    .line 191
    :cond_1f8
    move-object v11, v0

    .line 196
    :goto_1f9
    if-le v9, v2, :cond_209

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x5

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 197
    :cond_209
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v10, v4

    :cond_20e
    :goto_20e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_227

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20e

    add-int/lit8 v10, v10, 0x1

    goto :goto_20e

    .line 198
    :cond_227
    iget-object v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v12

    .line 199
    if-eq v10, v2, :cond_23a

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x6

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 200
    :cond_23a
    if-eqz v12, :cond_26d

    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_26d

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_249

    goto :goto_26d

    .line 202
    :cond_249
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    iget v2, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    invoke-static {v0, v12, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_25f

    .line 203
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 204
    :cond_25f
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-nez v9, :cond_264

    const/4 v4, 0x4

    :cond_264
    move v7, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 201
    :cond_26d
    :goto_26d
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x7

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_277
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_277} :catch_28d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_277} :catch_278

    return-object v6

    .line 208
    :catch_278
    move-exception v0

    .line 209
    if-eqz p1, :cond_281

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 210
    :cond_281
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v7

    .line 205
    :catch_28d
    move-exception v0

    .line 206
    if-eqz p1, :cond_296

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 207
    :cond_296
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v8
.end method

.method private recoverSelected(Ljava/util/List;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;",
            ">;)V"
        }
    .end annotation

    .line 220
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    .line 221
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->selectedRecoveryStamp(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    .line 222
    const/4 v1, 0x0

    if-nez v0, :cond_c

    move-object v2, v1

    goto :goto_12

    :cond_c
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 223
    :goto_12
    if-nez v2, :cond_18

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 224
    :cond_18
    nop

    .line 225
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x25

    if-eqz v3, :cond_42

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v5, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    iget-object v6, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_41

    .line 226
    if-eqz v1, :cond_40

    const/16 p1, 0x18

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 227
    :cond_40
    move-object v1, v3

    .line 225
    :cond_41
    goto :goto_1d

    .line 229
    :cond_42
    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result p1

    if-nez p1, :cond_4b

    goto :goto_a5

    .line 230
    :cond_4b
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object p1

    .line 231
    if-eqz p1, :cond_98

    invoke-virtual {p1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v2

    const/4 v3, 0x3

    if-eq v2, v3, :cond_5b

    goto :goto_98

    .line 232
    :cond_5b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 233
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v5, 0x96

    if-ne p1, v0, :cond_88

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    if-eqz p1, :cond_88

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p1, v7}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_74

    goto :goto_88

    .line 238
    :cond_74
    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    sub-long/2addr v2, v7

    cmp-long p1, v2, v5

    if-gez p1, :cond_7f

    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 239
    :cond_7f
    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->recoverSelected(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;)Z

    .line 240
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 241
    return-void

    .line 234
    :cond_88
    :goto_88
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryToken:Landroid/media/session/MediaSession$Token;

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryAt:J

    .line 235
    const/4 p1, 0x0

    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 236
    invoke-direct {p0, v5, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 231
    :cond_98
    :goto_98
    if-nez p1, :cond_9d

    const/16 p1, 0x13

    goto :goto_9e

    :cond_9d
    const/4 p1, 0x7

    :goto_9e
    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void

    .line 229
    :cond_a5
    :goto_a5
    if-nez v1, :cond_aa

    const/16 p1, 0x19

    goto :goto_ab

    :cond_aa
    const/4 p1, 0x4

    :goto_ab
    invoke-static {v4, p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    return-void
.end method

.method private reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 4

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 80
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_11

    :cond_e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 81
    :cond_11
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_1d

    :cond_19
    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_1d
    invoke-direct {p0, v0, v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 82
    return-void
.end method

.method private static repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 3

    .line 214
    nop

    .line 215
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p2

    .line 214
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->repair(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    .line 216
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 41
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 42
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 43
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_1b

    return-void

    .line 44
    :cond_1b
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v2, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    cmp-long v2, v0, v4

    if-nez v2, :cond_26

    const-wide/16 v0, 0x1

    :cond_26
    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 45
    return-void
.end method

.method private unlisten()V
    .registers 3

    .line 309
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_11

    :try_start_8
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_f} :catch_10

    goto :goto_11

    :catch_10
    move-exception v0

    .line 310
    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 311
    return-void
.end method

.method private watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 5

    .line 141
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v2, p1}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    .line 142
    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method acceptsOem(IZ)Z
    .registers 21

    .line 106
    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_f

    return v3

    .line 107
    :cond_f
    nop

    .line 109
    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_13
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v7, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v7}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_22

    .line 110
    move v7, v3

    move v10, v7

    move v4, v5

    goto/16 :goto_7f

    .line 112
    :cond_22
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v7, "media_session"

    invoke-virtual {v0, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 113
    if-nez v0, :cond_30

    move-object v0, v6

    goto :goto_34

    :cond_30
    invoke-virtual {v0, v6}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 114
    :goto_34
    if-nez v0, :cond_39

    move v7, v3

    move v10, v7

    goto :goto_7f

    .line 115
    :cond_39
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7
    :try_end_3d
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_3d} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_3d} :catch_7c

    const/16 v8, 0x40

    const/4 v9, 0x3

    if-le v7, v8, :cond_45

    move v10, v3

    move v4, v9

    goto :goto_7f

    .line 116
    :cond_45
    :try_start_45
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8
    :try_end_49
    .catch Ljava/lang/SecurityException; {:try_start_45 .. :try_end_49} :catch_79
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_49} :catch_76

    move v0, v3

    move v10, v0

    :goto_4b
    :try_start_4b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_70

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/media/session/MediaController;
    :try_end_57
    .catch Ljava/lang/SecurityException; {:try_start_4b .. :try_end_57} :catch_74
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_57} :catch_72

    .line 119
    if-nez v11, :cond_5b

    move-object v11, v6

    goto :goto_5f

    :cond_5b
    :try_start_5b
    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 120
    :goto_5f
    if-nez v11, :cond_64

    const/16 v0, 0x9

    goto :goto_6c

    .line 121
    :cond_64
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_68} :catch_6d
    .catch Ljava/lang/SecurityException; {:try_start_5b .. :try_end_68} :catch_74

    if-ne v11, v9, :cond_6c

    add-int/lit8 v10, v10, 0x1

    .line 122
    :cond_6c
    :goto_6c
    goto :goto_6f

    :catch_6d
    move-exception v0

    move v0, v4

    .line 123
    :goto_6f
    goto :goto_4b

    .line 116
    :cond_70
    move v4, v0

    goto :goto_7f

    .line 126
    :catch_72
    move-exception v0

    goto :goto_7f

    .line 125
    :catch_74
    move-exception v0

    goto :goto_84

    .line 126
    :catch_76
    move-exception v0

    move v10, v3

    goto :goto_7f

    .line 125
    :catch_79
    move-exception v0

    move v10, v3

    goto :goto_84

    .line 126
    :catch_7c
    move-exception v0

    move v7, v3

    move v10, v7

    :goto_7f
    move v12, v4

    goto :goto_85

    .line 125
    :catch_81
    move-exception v0

    move v7, v3

    move v10, v7

    .line 126
    :goto_84
    move v12, v5

    :goto_85
    move v13, v7

    move v14, v10

    .line 127
    new-instance v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/16 v16, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v17

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 128
    if-gtz v14, :cond_b7

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_9c

    if-eqz v12, :cond_9c

    goto :goto_b7

    .line 132
    :cond_9c
    if-eqz p2, :cond_a9

    if-eqz v12, :cond_a9

    .line 133
    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    invoke-direct {v1, v12, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v3

    .line 137
    :cond_a9
    if-eqz v12, :cond_b0

    const/16 v0, 0x13

    invoke-direct {v1, v0, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 138
    :cond_b0
    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    return v5

    .line 129
    :cond_b7
    :goto_b7
    iput-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 130
    const/16 v0, 0xe

    invoke-direct {v1, v0, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v3
.end method

.method declared-synchronized close()V
    .registers 4

    monitor-enter p0

    .line 313
    :try_start_1
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_2d

    if-eqz v0, :cond_a

    monitor-exit p0

    return-void

    :cond_a
    const/4 v0, 0x1

    :try_start_b
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z

    .line 314
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 315
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 316
    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_2d

    .line 317
    monitor-exit p0

    return-void

    .line 312
    :catchall_2d
    move-exception v0

    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw v0
.end method

.method manualSelection()V
    .registers 3

    .line 95
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 96
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v1, :cond_20

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    :cond_20
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 97
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 5

    .line 99
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 100
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    .line 101
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->replaced:Z

    goto :goto_c

    .line 102
    :cond_24
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 103
    return-void
.end method

.method permits(Landroid/media/session/MediaController;)Z
    .registers 6

    .line 85
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 86
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    if-eqz p1, :cond_52

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_11

    goto :goto_52

    .line 87
    :cond_11
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    .line 88
    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v2, :cond_1e

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_40

    :cond_1e
    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v2, :cond_40

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    .line 89
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    const/4 p1, 0x1

    goto :goto_41

    :cond_40
    move p1, v1

    .line 91
    :goto_41
    if-nez p1, :cond_51

    iget v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    iget-object v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    if-nez v3, :cond_4a

    goto :goto_4e

    :cond_4a
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_4e
    invoke-direct {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 92
    :cond_51
    return p1

    .line 86
    :cond_52
    :goto_52
    return v1
.end method

.method public run()V
    .registers 14

    .line 47
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    .line 48
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    return-void

    .line 49
    :cond_e
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    const-wide/16 v1, 0x96

    if-eqz v0, :cond_18

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 50
    :cond_18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    const/4 v3, 0x0

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    .line 52
    const-wide/16 v4, 0x7d0

    :try_start_20
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v6

    iput-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 53
    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    const/4 v8, 0x0

    if-nez v7, :cond_34

    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v9, 0x4

    if-ne v7, v9, :cond_34

    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    .line 54
    :cond_34
    iget v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v7, :cond_4b

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_3b} :catch_133
    .catchall {:try_start_20 .. :try_end_3b} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_42

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_42
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 54
    return-void

    .line 55
    :cond_4b
    :try_start_4b
    iget-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v7, :cond_68

    const/16 v0, 0xe

    invoke-virtual {v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->withReason(I)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_58
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_58} :catch_133
    .catchall {:try_start_4b .. :try_end_58} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_5f

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_5f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 55
    return-void

    .line 56
    :cond_68
    :try_start_68
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v7, :cond_93

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v9, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v9}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_93

    .line 57
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0x11

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_68 .. :try_end_83} :catch_133
    .catchall {:try_start_68 .. :try_end_83} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_8a

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_8a
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 57
    return-void

    .line 59
    :cond_93
    :try_start_93
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v7

    .line 60
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    .line 61
    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v11, :cond_10b

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v12, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v12, v12, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v11, v12}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10b

    iget-object v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v11, v7, :cond_b0

    goto :goto_10b

    .line 65
    :cond_b0
    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    sub-long/2addr v9, v11

    cmp-long v7, v9, v1

    if-gez v7, :cond_ca

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_ba
    .catch Ljava/lang/RuntimeException; {:try_start_93 .. :try_end_ba} :catch_133
    .catchall {:try_start_93 .. :try_end_ba} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_c1

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_c1
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 65
    return-void

    .line 66
    :cond_ca
    :try_start_ca
    iget-object v1, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 68
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v1, :cond_f1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v2, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f1

    .line 69
    iput-object v8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    const/16 v2, 0x24

    invoke-static {v2, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->repair(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    .line 71
    :cond_f1
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 72
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0xc

    invoke-direct {p0, v1, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_106
    .catch Ljava/lang/RuntimeException; {:try_start_ca .. :try_end_106} :catch_133
    .catchall {:try_start_ca .. :try_end_106} :catchall_131

    .line 76
    :cond_106
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_149

    goto :goto_146

    .line 62
    :cond_10b
    :goto_10b
    :try_start_10b
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    .line 63
    iget-object v0, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v7, 0xb

    invoke-direct {p0, v7, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_121
    .catch Ljava/lang/RuntimeException; {:try_start_10b .. :try_end_121} :catch_133
    .catchall {:try_start_10b .. :try_end_121} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_128

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_128
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 63
    return-void

    .line 76
    :catchall_131
    move-exception v0

    goto :goto_152

    .line 74
    :catch_133
    move-exception v0

    .line 75
    :try_start_134
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_142
    .catchall {:try_start_134 .. :try_end_142} :catchall_131

    .line 76
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v0, :cond_149

    :goto_146
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_149
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 77
    return-void

    .line 76
    :goto_152
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->recoveryVisited:Z

    if-nez v1, :cond_159

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearRecovery()V

    :cond_159
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    throw v0
.end method

.method start()V
    .registers 3

    .line 39
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void
.end method
