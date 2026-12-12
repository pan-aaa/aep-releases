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

.field final installed:J

.field final packageName:Ljava/lang/String;

.field replaced:Z

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Landroid/media/session/MediaController;)V
    .registers 8

    .line 317
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 306
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->callback:Landroid/media/session/MediaController$Callback;

    .line 318
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->controller:Landroid/media/session/MediaController;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    .line 319
    nop

    .line 321
    const/4 p2, -0x1

    const-wide/16 v0, -0x1

    :try_start_1e
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 322
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 323
    iget p2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_3f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1e .. :try_end_3f} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_3f} :catch_46

    :try_start_3f
    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_41
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3f .. :try_end_41} :catch_44
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_41} :catch_42

    goto :goto_4a

    .line 324
    :catch_42
    move-exception p1

    goto :goto_4a

    :catch_44
    move-exception p1

    goto :goto_4a

    :catch_46
    move-exception p1

    goto :goto_49

    :catch_48
    move-exception p1

    :goto_49
    move-wide v2, v0

    :goto_4a
    nop

    .line 325
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    .line 326
    return-void
.end method


# virtual methods
.method captureComplete()Z
    .registers 5

    .line 327
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method identity()Z
    .registers 8

    .line 329
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->destroyed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_5c

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->replaced:Z

    if-nez v0, :cond_5c

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    if-ltz v0, :cond_5c

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_5c

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_1c

    goto :goto_5c

    .line 331
    :cond_1c
    :try_start_1c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 332
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 333
    iget v3, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->uid:I

    if-ne v3, v4, :cond_57

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v0, :cond_57

    iget-wide v3, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->updated:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_57

    iget-wide v2, v2, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$Watch;->installed:J
    :try_end_52
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1c .. :try_end_52} :catch_5a
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_52} :catch_58

    cmp-long v0, v2, v4

    if-nez v0, :cond_57

    const/4 v1, 0x1

    :cond_57
    return v1

    .line 334
    :catch_58
    move-exception v0

    goto :goto_5b

    :catch_5a
    move-exception v0

    :goto_5b
    return v1

    .line 329
    :cond_5c
    :goto_5c
    return v1
.end method

.method release()V
    .registers 3

    .line 336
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
