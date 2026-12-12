.class final Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;
.super Ljava/lang/Object;
.source "PlaybackSourceFollower.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Watch"
.end annotation


# instance fields
.field final callback:Landroid/media/session/MediaController$Callback;

.field final controller:Landroid/media/session/MediaController;

.field destroyed:Z

.field final packageName:Ljava/lang/String;

.field replaced:Z

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V
    .registers 6

    .line 257
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    .line 258
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 259
    nop

    .line 261
    const/4 p2, -0x1

    :try_start_1c
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 262
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 263
    iget p2, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_3d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_3d} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_3d} :catch_3e

    .line 264
    goto :goto_43

    :catch_3e
    move-exception p1

    goto :goto_41

    :catch_40
    move-exception p1

    :goto_41
    const-wide/16 v0, -0x1

    .line 265
    :goto_43
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    .line 266
    return-void
.end method


# virtual methods
.method identity()Z
    .registers 7

    .line 268
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->destroyed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_50

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->replaced:Z

    if-nez v0, :cond_50

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    if-ltz v0, :cond_50

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_16

    goto :goto_50

    .line 270
    :cond_16
    :try_start_16
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 271
    iget v2, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    if-ne v2, v3, :cond_4a

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    .line 272
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J
    :try_end_44
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_44} :catch_4e
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_44} :catch_4c

    cmp-long v0, v2, v4

    if-nez v0, :cond_4a

    const/4 v1, 0x1

    goto :goto_4b

    :cond_4a
    nop

    .line 271
    :goto_4b
    return v1

    .line 273
    :catch_4c
    move-exception v0

    goto :goto_4f

    :catch_4e
    move-exception v0

    :goto_4f
    return v1

    .line 268
    :cond_50
    :goto_50
    return v1
.end method

.method release()V
    .registers 3

    .line 275
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_9

    :catch_8
    move-exception v0

    :goto_9
    return-void
.end method
