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

    .line 33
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

    .line 29
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 33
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

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/media/session/MediaSession$Token;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    return-object p0
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;
    .registers 1

    .line 18
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    return-object p0
.end method

.method private active()Z
    .registers 2

    .line 34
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

.method private clearWatches()V
    .registers 3

    .line 246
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
    .registers 7

    .line 244
    const/4 v0, 0x0

    if-nez p3, :cond_5

    move v1, v0

    goto :goto_7

    :cond_5
    iget v1, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->count:I

    :goto_7
    if-nez p3, :cond_b

    move v2, v0

    goto :goto_d

    :cond_b
    iget v2, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    :goto_d
    if-nez p3, :cond_10

    goto :goto_12

    :cond_10
    iget v0, p3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->tokens:I

    :goto_12
    invoke-static {p1, p2, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->record(IIIII)V

    .line 245
    return-void
.end method

.method private read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;
    .registers 21

    .line 136
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v2, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1d

    .line 137
    if-eqz p1, :cond_11

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 138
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

    .line 141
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

    .line 142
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

    .line 143
    :cond_3d
    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_50

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    if-nez v3, :cond_50

    .line 144
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->changed:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v5}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    .line 146
    :cond_50
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    invoke-virtual {v3, v0}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v3

    .line 147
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

    .line 148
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

    .line 150
    :cond_80
    const/4 v4, 0x0

    if-eqz p1, :cond_c2

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_8a
    if-ltz v5, :cond_c2

    .line 151
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 152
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

    .line 153
    :goto_b5
    if-nez v7, :cond_bf

    iget-object v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 150
    :cond_bf
    add-int/lit8 v5, v5, -0x1

    goto :goto_8a

    .line 155
    :cond_c2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 156
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_cb
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/media/session/MediaController;

    .line 157
    if-eqz v7, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    if-eqz v8, :cond_13e

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e6

    goto :goto_13e

    .line 159
    :cond_e6
    invoke-virtual {v7}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    move-result-object v8

    .line 160
    if-nez v8, :cond_115

    .line 161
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

    .line 162
    :cond_102
    new-instance v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-direct {v8, v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V

    iget-object v9, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v9, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    iget-object v10, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v11, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v9, v10, v11}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 164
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

    .line 165
    :cond_134
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13d

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    :cond_13d
    goto :goto_cb

    .line 158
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

    .line 167
    :cond_14d
    if-eqz p1, :cond_172

    .line 168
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

    .line 169
    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    invoke-virtual {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->release()V

    .line 168
    :cond_16f
    add-int/lit8 v3, v3, -0x1

    goto :goto_156

    .line 172
    :cond_172
    nop

    .line 173
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v4

    :goto_178
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1ba

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    .line 174
    invoke-virtual {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->identity()Z

    move-result v6

    if-nez v6, :cond_199

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 175
    :cond_199
    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 176
    if-nez v6, :cond_1af

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v7, 0x9

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 177
    :cond_1af
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1b9

    add-int/lit8 v9, v9, 0x1

    move-object v0, v11

    .line 178
    :cond_1b9
    goto :goto_178

    .line 179
    :cond_1ba
    if-nez v9, :cond_1eb

    .line 181
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1c0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1d7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v7, v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iget-object v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v7, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1c0

    move-object v0, v6

    .line 182
    :cond_1d7
    if-nez v0, :cond_1e9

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

    :cond_1e9
    move-object v11, v0

    goto :goto_1ec

    .line 179
    :cond_1eb
    move-object v11, v0

    .line 184
    :goto_1ec
    if-le v9, v2, :cond_1fc

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x5

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 185
    :cond_1fc
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v10, v4

    :cond_201
    :goto_201
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v6, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_201

    add-int/lit8 v10, v10, 0x1

    goto :goto_201

    .line 186
    :cond_21a
    iget-object v0, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v12

    .line 187
    if-eq v10, v2, :cond_22d

    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x6

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 188
    :cond_22d
    if-eqz v12, :cond_260

    invoke-virtual {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_260

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-nez v0, :cond_23c

    goto :goto_260

    .line 190
    :cond_23c
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    iget v2, v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    invoke-static {v0, v12, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_252

    .line 191
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/16 v7, 0x8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 192
    :cond_252
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-nez v9, :cond_257

    const/4 v4, 0x4

    :cond_257
    move v7, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v6

    .line 189
    :cond_260
    :goto_260
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v7, 0x7

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    :try_end_26a
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_26a} :catch_27d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_26a} :catch_26b

    return-object v6

    .line 196
    :catch_26b
    move-exception v0

    .line 197
    if-eqz p1, :cond_271

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 198
    :cond_271
    new-instance v7, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    return-object v7

    .line 193
    :catch_27d
    move-exception v0

    .line 194
    if-eqz p1, :cond_283

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    .line 195
    :cond_283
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

.method private reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    .registers 4

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 72
    iget v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_e

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-nez v0, :cond_11

    :cond_e
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 73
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

    .line 74
    return-void
.end method

.method private request(J)V
    .registers 9

    .line 37
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 38
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 39
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1b

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    cmp-long v2, v2, v0

    if-gtz v2, :cond_1b

    return-void

    .line 40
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

    .line 41
    return-void
.end method

.method private unlisten()V
    .registers 3

    .line 248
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

    .line 249
    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->listening:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->clearWatches()V

    .line 250
    return-void
.end method

.method private watch(Landroid/media/session/MediaSession$Token;)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
    .registers 5

    .line 132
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

    .line 133
    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method acceptsOem(IZ)Z
    .registers 21

    .line 97
    move-object/from16 v1, p0

    move/from16 v2, p1

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_f

    return v3

    .line 98
    :cond_f
    nop

    .line 100
    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_13
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v7, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {v0, v7}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_22

    .line 101
    move v7, v3

    move v10, v7

    move v4, v5

    goto/16 :goto_7f

    .line 103
    :cond_22
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->context:Landroid/content/Context;

    const-string v7, "media_session"

    invoke-virtual {v0, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 104
    if-nez v0, :cond_30

    move-object v0, v6

    goto :goto_34

    :cond_30
    invoke-virtual {v0, v6}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 105
    :goto_34
    if-nez v0, :cond_39

    move v7, v3

    move v10, v7

    goto :goto_7f

    .line 106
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

    .line 107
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

    .line 110
    if-nez v11, :cond_5b

    move-object v11, v6

    goto :goto_5f

    :cond_5b
    :try_start_5b
    invoke-virtual {v11}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v11

    .line 111
    :goto_5f
    if-nez v11, :cond_64

    const/16 v0, 0x9

    goto :goto_6c

    .line 112
    :cond_64
    invoke-virtual {v11}, Landroid/media/session/PlaybackState;->getState()I

    move-result v11
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_68} :catch_6d
    .catch Ljava/lang/SecurityException; {:try_start_5b .. :try_end_68} :catch_74

    if-ne v11, v9, :cond_6c

    add-int/lit8 v10, v10, 0x1

    .line 113
    :cond_6c
    :goto_6c
    goto :goto_6f

    :catch_6d
    move-exception v0

    move v0, v4

    .line 114
    :goto_6f
    goto :goto_4b

    .line 107
    :cond_70
    move v4, v0

    goto :goto_7f

    .line 117
    :catch_72
    move-exception v0

    goto :goto_7f

    .line 116
    :catch_74
    move-exception v0

    goto :goto_84

    .line 117
    :catch_76
    move-exception v0

    move v10, v3

    goto :goto_7f

    .line 116
    :catch_79
    move-exception v0

    move v10, v3

    goto :goto_84

    .line 117
    :catch_7c
    move-exception v0

    move v7, v3

    move v10, v7

    :goto_7f
    move v12, v4

    goto :goto_85

    .line 116
    :catch_81
    move-exception v0

    move v7, v3

    move v10, v7

    .line 117
    :goto_84
    move v12, v5

    :goto_85
    move v13, v7

    move v14, v10

    .line 118
    new-instance v11, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/16 v16, 0x0

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v17

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    .line 119
    if-gtz v14, :cond_b7

    iget-boolean v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_9c

    if-eqz v12, :cond_9c

    goto :goto_b7

    .line 123
    :cond_9c
    if-eqz p2, :cond_a9

    if-eqz v12, :cond_a9

    .line 124
    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    invoke-direct {v1, v12, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v3

    .line 128
    :cond_a9
    if-eqz v12, :cond_b0

    const/16 v0, 0x13

    invoke-direct {v1, v0, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    .line 129
    :cond_b0
    iput-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    return v5

    .line 120
    :cond_b7
    :goto_b7
    iput-boolean v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    .line 121
    const/16 v0, 0xe

    invoke-direct {v1, v0, v2, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    return v3
.end method

.method declared-synchronized close()V
    .registers 4

    monitor-enter p0

    .line 252
    :try_start_1
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_2a

    if-eqz v0, :cond_a

    monitor-exit p0

    return-void

    :cond_a
    const/4 v0, 0x1

    :try_start_b
    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->closed:Z

    .line 253
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->unlisten()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->sessions:Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 255
    const/16 v1, 0x10

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_2a

    .line 256
    monitor-exit p0

    return-void

    .line 251
    :catchall_2a
    move-exception v0

    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v0
.end method

.method manualSelection()V
    .registers 3

    .line 87
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 88
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    if-eqz v1, :cond_1d

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    :cond_1d
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    .line 89
    return-void
.end method

.method packagesChanged(Ljava/lang/String;)V
    .registers 5

    .line 91
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 92
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->watches:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->replaced:Z

    goto :goto_9

    .line 93
    :cond_21
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followUnavailable(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 94
    return-void
.end method

.method permits(Landroid/media/session/MediaController;)Z
    .registers 6

    .line 77
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 78
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    if-eqz p1, :cond_52

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v0, :cond_11

    goto :goto_52

    .line 79
    :cond_11
    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    .line 80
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

    .line 81
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 82
    invoke-virtual {p1}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    const/4 p1, 0x1

    goto :goto_41

    :cond_40
    move p1, v1

    .line 83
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

    .line 84
    :cond_51
    return p1

    .line 78
    :cond_52
    :goto_52
    return v1
.end method

.method public run()V
    .registers 14

    .line 43
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->scheduledAt:J

    .line 44
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->active()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->close()V

    return-void

    .line 45
    :cond_e
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    const-wide/16 v1, 0x96

    if-eqz v0, :cond_18

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void

    .line 46
    :cond_18
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    .line 48
    const-wide/16 v3, 0x7d0

    const/4 v5, 0x0

    :try_start_1e
    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->read(Z)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->last:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    .line 49
    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->playing:I

    const/4 v7, 0x0

    if-nez v6, :cond_32

    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    const/4 v8, 0x4

    if-ne v6, v8, :cond_32

    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    .line 50
    :cond_32
    iget v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->reason:I

    if-eqz v6, :cond_42

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_39} :catch_ef
    .catchall {:try_start_1e .. :try_end_39} :catchall_ed

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 50
    return-void

    .line 51
    :cond_42
    :try_start_42
    iget-boolean v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->oemConflict:Z

    if-eqz v6, :cond_58

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->withReason(I)Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_4f} :catch_ef
    .catchall {:try_start_42 .. :try_end_4f} :catchall_ed

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 51
    return-void

    .line 52
    :cond_58
    :try_start_58
    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    if-eqz v6, :cond_7c

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->suppressed:Landroid/media/session/MediaSession$Token;

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v6, v8}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7c

    .line 53
    iput-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v2, 0x11

    invoke-direct {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_73} :catch_ef
    .catchall {:try_start_58 .. :try_end_73} :catchall_ed

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 53
    return-void

    .line 55
    :cond_7c
    :try_start_7c
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v6

    .line 56
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 57
    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    if-eqz v9, :cond_ce

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iget-object v10, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v10, v10, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {v9, v10}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ce

    iget-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-eq v9, v6, :cond_99

    goto :goto_ce

    .line 61
    :cond_99
    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    sub-long/2addr v7, v9

    cmp-long v6, v7, v1

    if-gez v6, :cond_ac

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_a3
    .catch Ljava/lang/RuntimeException; {:try_start_7c .. :try_end_a3} :catch_ef
    .catchall {:try_start_7c .. :try_end_a3} :catchall_ed

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 61
    return-void

    .line 62
    :cond_ac
    :try_start_ac
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-static {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 63
    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->boundToken:Landroid/media/session/MediaSession$Token;

    .line 64
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v2, 0xc

    invoke-direct {p0, v2, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    goto :goto_fe

    .line 58
    :cond_ce
    :goto_ce
    iget-object v9, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->only:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;

    iget-object v9, v9, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    iput-object v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingToken:Landroid/media/session/MediaSession$Token;

    iput-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingStamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->pendingAt:J

    .line 59
    iget-object v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v7, 0xb

    invoke-direct {p0, v7, v6, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->log(IILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V

    invoke-direct {p0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V
    :try_end_e4
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_e4} :catch_ef
    .catchall {:try_start_ac .. :try_end_e4} :catchall_ed

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 59
    return-void

    .line 68
    :catchall_ed
    move-exception v0

    goto :goto_107

    .line 66
    :catch_ef
    move-exception v0

    .line 67
    :try_start_f0
    new-instance v6, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;-><init>(IIIILcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-direct {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->reject(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Sample;)V
    :try_end_fe
    .catchall {:try_start_f0 .. :try_end_fe} :catchall_ed

    .line 68
    :cond_fe
    :goto_fe
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    .line 69
    return-void

    .line 68
    :goto_107
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observeOemWait(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V

    iput-boolean v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->running:Z

    invoke-direct {p0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    throw v0
.end method

.method start()V
    .registers 3

    .line 35
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->request(J)V

    return-void
.end method
