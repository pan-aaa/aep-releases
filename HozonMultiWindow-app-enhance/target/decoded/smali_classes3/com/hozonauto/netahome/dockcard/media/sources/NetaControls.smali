.class final Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;
.super Ljava/lang/Object;
.source "NetaControls.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;
    }
.end annotation


# static fields
.field static final ACTION:Ljava/lang/String; = "io.neta.music.action.CONTROL"

.field static final PACKAGE:Ljava/lang/String; = "io.neta.music"

.field private static final RECEIVER:Ljava/lang/String; = "io.neta.music.playback.PlaybackBroadcastReceiver"

.field private static nextBinding:J


# instance fields
.field private final binding:J

.field private final callback:Landroid/media/session/MediaController$Callback;

.field private callbackRegistered:Z

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private final controller:Landroid/media/session/MediaController;

.field private endpoint:Z

.field private final entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

.field private final listener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private listening:Z

.field private final main:Landroid/os/Handler;

.field private manager:Landroid/media/session/MediaSessionManager;

.field private pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

.field private presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

.field private presentedTrackGeneration:J

.field private final processNonce:Ljava/lang/String;

.field private queriesStarted:Z

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private registered:Z

.field private final replyAction:Ljava/lang/String;

.field private sequence:J

.field private sessionDestroyed:Z

.field private final stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

.field private final timeout:Ljava/lang/Runnable;

.field private trackGeneration:J

.field private final uid:I

.field private final updated:J


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/session/MediaController;IJ)V
    .registers 12

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->nextBinding:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->nextBinding:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->binding:J

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    .line 34
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->processNonce:Ljava/lang/String;

    .line 38
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 39
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 50
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->timeout:Ljava/lang/Runnable;

    .line 55
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->receiver:Landroid/content/BroadcastReceiver;

    .line 56
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callback:Landroid/media/session/MediaController$Callback;

    .line 60
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$4;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 64
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    iput p5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->uid:I

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->updated:J

    .line 65
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ".NETA_CONTROL_RESULT."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->processNonce:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->replyAction:Ljava/lang/String;

    .line 66
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    return-object p0
.end method

.method static synthetic access$100(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Landroid/os/Handler;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;III)V
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void
.end method

.method static synthetic access$300(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->finish()V

    return-void
.end method

.method static synthetic access$400(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Landroid/content/Intent;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->receive(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$500(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Z)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    return-void
.end method

.method static synthetic access$602(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sessionDestroyed:Z

    return p1
.end method

.method static synthetic access$700(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;I)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Z
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method private cancelPending()V
    .registers 3

    .line 256
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private changed()V
    .registers 3

    .line 257
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$5;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private endpoint()Z
    .registers 9

    .line 85
    const-string v0, "io.neta.music.playback.PlaybackBroadcastReceiver"

    const-string v1, "io.neta.music"

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 86
    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, v1, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    .line 88
    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v4

    .line 89
    iget-boolean v6, v5, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v6, :cond_95

    iget-boolean v6, v5, Landroid/content/pm/ActivityInfo;->enabled:Z

    if-eqz v6, :cond_95

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v6, :cond_95

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->uid:I

    if-ne v6, v7, :cond_95

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 90
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_95

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_95

    iget-object v6, v5, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    if-eqz v6, :cond_48

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->permission:Ljava/lang/String;

    .line 91
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4d

    :cond_48
    const/4 v5, 0x1

    if-eqz v4, :cond_4e

    if-eq v4, v5, :cond_4e

    :cond_4d
    goto :goto_95

    .line 93
    :cond_4e
    new-instance v4, Landroid/content/Intent;

    const-string v6, "io.neta.music.action.CONTROL"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v3

    .line 94
    if-eqz v3, :cond_94

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/16 v6, 0x40

    if-le v4, v6, :cond_68

    goto :goto_94

    .line 95
    :cond_68
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_93

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    if-eqz v4, :cond_6c

    iget-object v6, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v6, :cond_6c

    iget-object v6, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 96
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_90
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_90} :catch_98
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_90} :catch_96

    if-eqz v4, :cond_6c

    return v5

    .line 97
    :cond_93
    return v2

    .line 94
    :cond_94
    :goto_94
    return v2

    .line 92
    :cond_95
    :goto_95
    return v2

    .line 98
    :catch_96
    move-exception v0

    goto :goto_99

    :catch_98
    move-exception v0

    :goto_99
    return v2
.end method

.method private finish()V
    .registers 5

    .line 251
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->cancelPending()V

    .line 252
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-nez v1, :cond_d

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    .line 253
    :cond_d
    iget-boolean v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-nez v1, :cond_28

    if-eqz v0, :cond_28

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_28

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canFavorite()Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x0

    const/4 v1, -0x1

    const-string v2, "query_favorite"

    const/4 v3, 0x2

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->send(Ljava/lang/String;ILjava/lang/String;I)Z

    .line 254
    :cond_28
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V

    .line 255
    return-void
.end method

.method private gate()Z
    .registers 8

    .line 101
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_d3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    if-eqz v0, :cond_d3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    const-string v2, "io.neta.music"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    .line 102
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followJoined(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v0

    if-eqz v0, :cond_d3

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->uid:I

    if-ltz v0, :cond_d3

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->updated:J

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-ltz v0, :cond_d3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_33

    goto/16 :goto_d3

    .line 104
    :cond_33
    :try_start_33
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->uid:I

    invoke-static {v0, v3, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_40

    return v1

    .line 105
    :cond_40
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v3

    const-wide/16 v5, 0x9

    cmp-long v3, v3, v5

    if-ltz v3, :cond_ce

    iget-wide v3, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->updated:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_ce

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_ce

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->uid:I

    if-ne v0, v3, :cond_ce

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    .line 107
    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ce

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    const-string v3, "android.permission.MEDIA_CONTENT_CONTROL"

    .line 108
    invoke-virtual {v0, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_7f

    goto :goto_ce

    .line 109
    :cond_7f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    .line 110
    if-eqz v0, :cond_cd

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x40

    if-le v4, v5, :cond_91

    goto :goto_cd

    .line 111
    :cond_91
    nop

    .line 112
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_96
    :goto_96
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/session/MediaController;

    if-eqz v4, :cond_96

    invoke-virtual {v4}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_96

    .line 113
    invoke-virtual {v4}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v4

    .line 114
    if-eqz v3, :cond_bb

    invoke-virtual {v3, v4}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bb

    return v1

    :cond_bb
    move-object v3, v4

    goto :goto_96

    .line 116
    :cond_bd
    if-eqz v3, :cond_cc

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/media/session/MediaSession$Token;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_33 .. :try_end_c9} :catch_d1
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_c9} :catch_cf

    if-eqz v0, :cond_cc

    const/4 v1, 0x1

    :cond_cc
    return v1

    .line 110
    :cond_cd
    :goto_cd
    return v1

    .line 108
    :cond_ce
    :goto_ce
    return v1

    .line 117
    :catch_cf
    move-exception v0

    goto :goto_d2

    :catch_d1
    move-exception v0

    :goto_d2
    return v1

    .line 102
    :cond_d3
    :goto_d3
    return v1
.end method

.method private invalidate(I)V
    .registers 4

    .line 258
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->close()V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V

    return-void
.end method

.method private log(III)V
    .registers 15

    .line 268
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->binding:J

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-nez v0, :cond_d

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sequence:J

    goto :goto_11

    :cond_d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->sequence:J

    :goto_11
    move-wide v7, v0

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-eqz v1, :cond_1a

    const/4 v1, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy(Z)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v10

    move v0, p1

    move v1, p2

    move v9, p3

    invoke-static/range {v0 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;JJJILcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)V

    return-void
.end method

.method private receive(Landroid/content/Intent;)V
    .registers 15

    .line 205
    const-string v0, "mode"

    const-string v1, "repeat_mode"

    const-string v2, "has_song"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    .line 207
    const/4 v4, 0x0

    const/16 v5, 0xb

    const/4 v6, 0x2

    :try_start_f
    iget-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    const/16 v8, 0xa

    if-nez v7, :cond_1df

    if-eqz v3, :cond_1df

    if-eqz p1, :cond_1df

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->replyAction:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1df

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    .line 208
    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1df

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v7

    if-eqz v7, :cond_1df

    iget-wide v9, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->generation:J

    iget-wide v11, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    cmp-long v7, v9, v11

    if-nez v7, :cond_1df

    .line 209
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    iget-wide v11, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->deadline:J

    cmp-long v7, v9, v11

    if-lez v7, :cond_4f

    goto/16 :goto_1df

    .line 212
    :cond_4f
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 213
    if-eqz p1, :cond_1d9

    iget-object v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->id:Ljava/lang/String;

    const-string v9, "request_id"

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1d9

    iget-object v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->command:Ljava/lang/String;

    const-string v9, "command"

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_73

    goto/16 :goto_1d9

    .line 216
    :cond_73
    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v7}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v7

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v7

    .line 217
    iget-boolean v8, v7, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    const/4 v9, 0x7

    if-eqz v8, :cond_1d0

    iget-object v8, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->track:Ljava/lang/String;

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    invoke-static {v8, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8e

    goto/16 :goto_1d0

    .line 220
    :cond_8e
    const-string v7, "success"

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "status"

    invoke-virtual {p1, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 221
    instance-of v10, v7, Ljava/lang/Boolean;

    if-eqz v10, :cond_1ca

    instance-of v10, v8, Ljava/lang/String;

    if-eqz v10, :cond_1ca

    const-string v10, "completed"

    .line 222
    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_a8
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_a8} :catch_1e9

    const-string v11, "error"

    if-nez v10, :cond_b4

    :try_start_ac
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b4

    goto/16 :goto_1ca

    .line 225
    :cond_b4
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v10, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1bf

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c4

    goto/16 :goto_1bf

    .line 228
    :cond_c4
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/Boolean;

    if-eqz v7, :cond_1b9

    const-string v7, "shuffle"

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/Boolean;

    if-eqz v7, :cond_1b9

    .line 229
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_1b9

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_1b9

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 230
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_f0
    .catch Ljava/lang/RuntimeException; {:try_start_ac .. :try_end_f0} :catch_1e9

    const-string v8, "song_id"

    const-string v10, "source"

    if-eqz v7, :cond_112

    :try_start_f6
    invoke-virtual {p1, v10}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_1b9

    .line 231
    invoke-virtual {p1, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_1b9

    const-string v7, "favorite"

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/Boolean;

    if-nez v7, :cond_112

    goto/16 :goto_1b9

    .line 234
    :cond_112
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 235
    if-eqz v2, :cond_140

    invoke-virtual {p1, v10}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v11, 0x80

    if-gt v7, v11, :cond_13a

    invoke-virtual {p1, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v11, 0x200

    if-le v7, v11, :cond_140

    .line 236
    :cond_13a
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 238
    :cond_140
    iget-object v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->track:Ljava/lang/String;

    if-eqz v7, :cond_146

    const/4 v7, 0x1

    goto :goto_147

    :cond_146
    move v7, v4

    :goto_147
    if-ne v2, v7, :cond_1b3

    if-eqz v2, :cond_173

    iget-object v2, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->track:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v10}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, ":"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {p1, v8}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_173

    goto :goto_1b3

    .line 241
    :cond_173
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 242
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->nextMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1ad

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19e

    const-string v0, "one"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19e

    const-string v0, "all"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19e

    goto :goto_1ad

    .line 245
    :cond_19e
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/16 v0, 0xe

    invoke-direct {p0, v6, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    .line 247
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    if-gt p1, v6, :cond_1ac

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->finish()V

    .line 248
    :cond_1ac
    goto :goto_1f2

    .line 243
    :cond_1ad
    :goto_1ad
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 239
    :cond_1b3
    :goto_1b3
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v9, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 232
    :cond_1b9
    :goto_1b9
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 226
    :cond_1bf
    :goto_1bf
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/16 v0, 0xc

    invoke-direct {p0, v6, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->finish()V

    return-void

    .line 223
    :cond_1ca
    :goto_1ca
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v5, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 218
    :cond_1d0
    :goto_1d0
    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v9, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 214
    :cond_1d9
    :goto_1d9
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    invoke-direct {p0, v6, v8, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return-void

    .line 210
    :cond_1df
    :goto_1df
    if-nez v3, :cond_1e3

    move p1, v4

    goto :goto_1e5

    :cond_1e3
    iget p1, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    :goto_1e5
    invoke-direct {p0, v6, v8, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V
    :try_end_1e8
    .catch Ljava/lang/RuntimeException; {:try_start_f6 .. :try_end_1e8} :catch_1e9

    return-void

    .line 248
    :catch_1e9
    move-exception p1

    if-nez v3, :cond_1ed

    goto :goto_1ef

    :cond_1ed
    iget v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    :goto_1ef
    invoke-direct {p0, v6, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    .line 249
    :goto_1f2
    return-void
.end method

.method private refresh(Z)V
    .registers 11

    .line 130
    const-string v0, "shuffle"

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v1

    if-nez v1, :cond_e

    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    return-void

    .line 133
    :cond_e
    :try_start_e
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v1

    .line 134
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-boolean v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    iget-boolean v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    if-eq v2, v3, :cond_43

    .line 135
    :cond_2c
    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    .line 136
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-eqz v2, :cond_43

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    iget v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/4 v3, 0x5

    const/4 v4, 0x7

    invoke-direct {p0, v3, v4, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->cancelPending()V

    .line 138
    :cond_43
    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 139
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-boolean v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4e

    move v1, v2

    goto :goto_4f

    :cond_4e
    const/4 v1, 0x6

    :goto_4f
    const/4 v3, 0x3

    invoke-direct {p0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    .line 140
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    .line 141
    const/4 v4, 0x1

    if-eqz p1, :cond_d0

    if-eqz v1, :cond_d0

    iget-wide v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->generation:J

    iget-wide v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    cmp-long p1, v5, v7

    if-nez p1, :cond_d0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->deadline:J

    cmp-long p1, v5, v7

    if-gtz p1, :cond_d0

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->track:Ljava/lang/String;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    .line 142
    invoke-static {p1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d0

    iget p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    if-ne p1, v3, :cond_84

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    iget v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->favorite:I

    if-eq p1, v5, :cond_c6

    :cond_84
    iget p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/4 v5, 0x4

    if-ne p1, v5, :cond_d0

    iget-object p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    .line 143
    invoke-static {p1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->same(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d0

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->shuffle:I

    .line 144
    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-ne p1, v5, :cond_d0

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->repeat:I

    .line 145
    const-string v5, "one"

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b1

    move v2, v4

    goto :goto_c4

    :cond_b1
    const-string v5, "all"

    iget-object v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c3

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c4

    :cond_c3
    const/4 v2, 0x2

    :cond_c4
    :goto_c4
    if-ne p1, v2, :cond_d0

    .line 146
    :cond_c6
    iget p1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/16 v0, 0xf

    invoke-direct {p0, v3, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->cancelPending()V

    .line 148
    :cond_d0
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V

    .line 149
    iget-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->queriesStarted:Z

    if-nez p1, :cond_ec

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-boolean p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->protocol:Z

    if-eqz p1, :cond_ec

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    if-eqz p1, :cond_ec

    .line 150
    iput-boolean v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->queriesStarted:Z

    const-string p1, "query_mode"

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-direct {p0, p1, v4, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->send(Ljava/lang/String;ILjava/lang/String;I)Z
    :try_end_ec
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_ec} :catch_ed

    .line 152
    :cond_ec
    goto :goto_f3

    :catch_ed
    move-exception p1

    const/16 p1, 0xb

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    .line 153
    :goto_f3
    return-void
.end method

.method private send(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 13

    .line 179
    const/4 v0, 0x2

    if-gt p2, v0, :cond_12

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->send(Ljava/lang/String;ILjava/lang/String;ILcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return p1
.end method

.method private send(Ljava/lang/String;ILjava/lang/String;ILcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    .registers 23

    .line 182
    move-object/from16 v1, p0

    move/from16 v10, p2

    move-object/from16 v0, p5

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    const/4 v13, 0x0

    if-nez v2, :cond_120

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-nez v2, :cond_120

    iget-boolean v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->registered:Z

    if-eqz v2, :cond_120

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v2

    if-eqz v2, :cond_120

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint()Z

    move-result v2

    if-nez v2, :cond_21

    goto/16 :goto_120

    .line 184
    :cond_21
    const/4 v14, 0x3

    const/4 v15, 0x1

    if-lt v10, v14, :cond_46

    :try_start_25
    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v3}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->sameValues(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)Z

    move-result v2

    if-nez v2, :cond_46

    .line 185
    invoke-direct {v1, v13}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    const/16 v0, 0xa

    invoke-direct {v1, v15, v0, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_3f} :catch_40

    return v13

    .line 187
    :catch_40
    move-exception v0

    const/4 v0, 0x4

    invoke-direct {v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    return v13

    :cond_46
    nop

    .line 188
    iget-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sequence:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sequence:J

    .line 189
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->processNonce:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->binding:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sequence:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 190
    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    iget-object v5, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-wide v6, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    iget-wide v8, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sequence:J

    move-object/from16 v4, p1

    move-object/from16 v11, p3

    move/from16 v12, p4

    invoke-direct/range {v2 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;JJILjava/lang/String;I)V

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    .line 191
    new-instance v2, Landroid/content/Intent;

    const-string v4, "io.neta.music.action.CONTROL"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "io.neta.music"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    new-instance v5, Landroid/content/ComponentName;

    const-string v6, "io.neta.music.playback.PlaybackBroadcastReceiver"

    invoke-direct {v5, v4, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v2

    .line 192
    const-string v4, "command"

    move-object/from16 v5, p1

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v4, "request_id"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    .line 193
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "reply_package"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "reply_action"

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->replyAction:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    .line 194
    if-eqz v11, :cond_e9

    const-string v3, "mode"

    invoke-virtual {v2, v3, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 195
    :cond_e9
    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->timeout:Ljava/lang/Runnable;

    const-wide/16 v5, 0xbb8

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 196
    invoke-direct {v1, v15, v13, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    .line 199
    if-lt v10, v14, :cond_108

    if-eqz v0, :cond_101

    move-object/from16 v3, p6

    :try_start_fb
    invoke-virtual {v0, v3, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;->authorizeNetaWrite(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;I)Z

    move-result v0

    if-nez v0, :cond_108

    :cond_101
    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->cancelPending()V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V

    return v13

    .line 200
    :cond_108
    iget-object v0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const/16 v0, 0xd

    invoke-direct {v1, v15, v0, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->changed()V
    :try_end_115
    .catch Ljava/lang/RuntimeException; {:try_start_fb .. :try_end_115} :catch_116

    return v15

    .line 202
    :catch_116
    move-exception v0

    const/16 v0, 0xc

    invoke-direct {v1, v15, v0, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    invoke-direct {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->finish()V

    return v13

    .line 182
    :cond_120
    :goto_120
    return v13
.end method


# virtual methods
.method click(ZLcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z
    .registers 16

    .line 155
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 156
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint:Z

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_ca

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->registered:Z

    if-eqz v0, :cond_ca

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v0

    if-nez v0, :cond_18

    move-object v5, p0

    goto/16 :goto_cb

    .line 157
    :cond_18
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-eqz v0, :cond_26

    if-eqz p1, :cond_1f

    goto :goto_20

    :cond_1f
    move v1, v2

    :goto_20
    const/16 p1, 0x9

    invoke-direct {p0, v3, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return v4

    .line 160
    :cond_26
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 161
    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presentedTrackGeneration:J

    .line 162
    if-eqz p1, :cond_33

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canFavorite()Z

    move-result v7

    if-nez v7, :cond_47

    goto :goto_39

    :cond_33
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->canMode()Z

    move-result v7

    if-nez v7, :cond_47

    .line 163
    :goto_39
    if-eqz p1, :cond_3d

    const/4 p2, 0x7

    goto :goto_3f

    :cond_3d
    const/16 p2, 0x8

    :goto_3f
    if-eqz p1, :cond_42

    goto :goto_43

    :cond_42
    move v1, v2

    :goto_43
    invoke-direct {p0, v3, p2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return v4

    .line 165
    :cond_47
    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    .line 166
    iget-boolean v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    const/16 v8, 0xa

    if-nez v7, :cond_c1

    iget-object v7, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-nez v7, :cond_c1

    iget-wide v9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    cmp-long v5, v5, v9

    if-nez v5, :cond_c1

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    invoke-virtual {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->sameValues(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)Z

    move-result v5

    if-nez v5, :cond_65

    move-object v5, p0

    goto/16 :goto_c2

    .line 171
    :cond_65
    :try_start_65
    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object v5

    .line 172
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v6

    if-eqz v6, :cond_ad

    invoke-virtual {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->sameValues(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)Z

    move-result v5

    if-nez v5, :cond_7d

    move-object v5, p0

    goto :goto_ae

    .line 173
    :cond_7d
    if-eqz p1, :cond_9b

    iget p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne p1, v3, :cond_86

    const-string p1, "unfavorite"

    goto :goto_88

    :cond_86
    const-string p1, "favorite"

    :goto_88
    move-object v6, p1

    iget p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->favorite:I

    if-ne p1, v3, :cond_8f

    move v9, v4

    goto :goto_90

    :cond_8f
    move v9, v3

    :goto_90
    const/4 v7, 0x3

    const/4 v8, 0x0

    move-object v5, p0

    move-object v10, p2

    move-object v11, p3

    invoke-direct/range {v5 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->send(Ljava/lang/String;ILjava/lang/String;ILcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    move-object v5, p0

    goto :goto_ac

    .line 174
    :cond_9b
    move-object v10, p2

    move-object v11, p3

    const-string v6, "set_mode"

    iget-object p1, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->mode:Ljava/lang/String;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->nextMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_a5
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_a5} :catch_bb

    const/4 v9, -0x1

    const/4 v7, 0x4

    move-object v5, p0

    :try_start_a8
    invoke-direct/range {v5 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->send(Ljava/lang/String;ILjava/lang/String;ILcom/hozonauto/netahome/dockcard/media/sources/BrowserSession;Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$UiControlProof;)Z

    move-result p1

    .line 173
    :goto_ac
    return p1

    .line 172
    :cond_ad
    move-object v5, p0

    :goto_ae
    invoke-direct {p0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V

    if-eqz p1, :cond_b4

    goto :goto_b5

    :cond_b4
    move v1, v2

    :goto_b5
    invoke-direct {p0, v3, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V
    :try_end_b8
    .catch Ljava/lang/RuntimeException; {:try_start_a8 .. :try_end_b8} :catch_b9

    return v4

    .line 175
    :catch_b9
    move-exception v0

    goto :goto_bd

    :catch_bb
    move-exception v0

    move-object v5, p0

    :goto_bd
    invoke-direct {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    return v4

    .line 166
    :cond_c1
    move-object v5, p0

    .line 167
    :goto_c2
    if-eqz p1, :cond_c5

    goto :goto_c6

    :cond_c5
    move v1, v2

    :goto_c6
    invoke-direct {p0, v3, v8, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return v4

    .line 156
    :cond_ca
    move-object v5, p0

    :goto_cb
    if-eqz p1, :cond_ce

    goto :goto_cf

    :cond_ce
    move v1, v2

    :goto_cf
    const/4 p1, 0x2

    invoke-direct {p0, v3, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    return v4
.end method

.method close()V
    .registers 4

    .line 262
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-eqz v0, :cond_8

    return-void

    .line 263
    :cond_8
    const/4 v0, 0x5

    const/16 v1, 0x11

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->cancelPending()V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 264
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callbackRegistered:Z

    if-eqz v0, :cond_2c

    :try_start_21
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_28} :catch_29

    goto :goto_2a

    :catch_29
    move-exception v0

    :goto_2a
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callbackRegistered:Z

    .line 265
    :cond_2c
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listening:Z

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_3f

    :try_start_34
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_3b} :catch_3c

    goto :goto_3d

    :catch_3c
    move-exception v0

    :goto_3d
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listening:Z

    .line 266
    :cond_3f
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->registered:Z

    if-eqz v0, :cond_4e

    :try_start_43
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_43 .. :try_end_4a} :catch_4b

    goto :goto_4c

    :catch_4b
    move-exception v0

    :goto_4c
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->registered:Z

    .line 267
    :cond_4e
    return-void
.end method

.method retryable()Z
    .registers 2

    .line 260
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->sessionDestroyed:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method snapshot(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;
    .registers 4

    .line 120
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 121
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->closed:Z

    if-nez v0, :cond_3e

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint:Z

    if-nez v0, :cond_c

    goto :goto_3e

    .line 122
    :cond_c
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v0

    if-nez v0, :cond_19

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    return-object p1

    .line 123
    :cond_19
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->trackGeneration:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presentedTrackGeneration:J

    .line 126
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->read(Landroid/media/MediaMetadata;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->sameValues(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;)Z

    move-result p1

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->state:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->pending:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    if-eqz v0, :cond_31

    const/4 v0, 0x1

    goto :goto_32

    :cond_31
    const/4 v0, 0x0

    :goto_32
    invoke-virtual {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->busy(Z)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    move-result-object p1

    goto :goto_39

    :cond_37
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    :goto_39
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    .line 127
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->presented:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    return-object p1

    .line 121
    :cond_3e
    :goto_3e
    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->UNKNOWN:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;

    return-object p1
.end method

.method start()V
    .registers 8

    .line 68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 70
    :try_start_3
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    const-string v1, "media_session"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    .line 71
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->gate()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_1a

    invoke-direct {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    return-void

    .line 72
    :cond_1a
    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint()Z

    move-result v0

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint:Z

    .line 73
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_27

    move v0, v2

    goto :goto_28

    :cond_27
    const/4 v0, 0x5

    :goto_28
    const/4 v3, 0x0

    invoke-direct {p0, v3, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->log(III)V

    .line 74
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->endpoint:Z

    if-nez v0, :cond_31

    return-void

    .line 75
    :cond_31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v0, v4, :cond_46

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->receiver:Landroid/content/BroadcastReceiver;

    new-instance v5, Landroid/content/IntentFilter;

    iget-object v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->replyAction:Ljava/lang/String;

    invoke-direct {v5, v6}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4, v5, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_54

    .line 76
    :cond_46
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->receiver:Landroid/content/BroadcastReceiver;

    new-instance v4, Landroid/content/IntentFilter;

    iget-object v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->replyAction:Ljava/lang/String;

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 77
    :goto_54
    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->registered:Z

    .line 78
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->manager:Landroid/media/session/MediaSessionManager;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listener:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->listening:Z

    .line 79
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callback:Landroid/media/session/MediaController$Callback;

    iget-object v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v4}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    iput-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->callbackRegistered:Z

    .line 80
    invoke-direct {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->refresh(Z)V
    :try_end_70
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_70} :catch_71

    .line 81
    goto :goto_77

    :catch_71
    move-exception v0

    const/16 v0, 0x13

    invoke-direct {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->invalidate(I)V

    .line 82
    :goto_77
    return-void
.end method
