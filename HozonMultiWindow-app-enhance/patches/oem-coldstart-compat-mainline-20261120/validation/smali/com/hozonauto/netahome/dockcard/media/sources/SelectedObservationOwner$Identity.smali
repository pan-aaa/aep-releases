.class final Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;
.super Ljava/lang/Object;
.source "SelectedObservationOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Identity"
.end annotation


# instance fields
.field final installed:J

.field final packageName:Ljava/lang/String;

.field replaced:Z

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V
    .registers 8

    .line 451
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 452
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    .line 453
    nop

    .line 454
    const/4 p2, -0x1

    const-wide/16 v0, -0x1

    :try_start_15
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget p2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 455
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v2, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 456
    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_36
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_36} :catch_3f
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_36} :catch_3d

    :try_start_36
    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_38
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_36 .. :try_end_38} :catch_3b
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_38} :catch_39

    goto :goto_41

    .line 457
    :catch_39
    move-exception p1

    goto :goto_41

    :catch_3b
    move-exception p1

    goto :goto_41

    :catch_3d
    move-exception p1

    goto :goto_40

    :catch_3f
    move-exception p1

    :goto_40
    move-wide v2, v0

    :goto_41
    nop

    .line 458
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    iput-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->installed:J

    .line 459
    return-void
.end method


# virtual methods
.method captureComplete()Z
    .registers 5

    .line 460
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->installed:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method valid()Z
    .registers 8

    .line 462
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->replaced:Z

    const/4 v1, 0x0

    if-nez v0, :cond_58

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    if-ltz v0, :cond_58

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_58

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->installed:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_18

    goto :goto_58

    .line 463
    :cond_18
    :try_start_18
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 464
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$1000(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 465
    iget-boolean v3, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v3, :cond_53

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    if-ne v0, v3, :cond_53

    iget-wide v3, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v5, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    cmp-long v0, v3, v5

    if-nez v0, :cond_53

    iget-wide v2, v2, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->installed:J
    :try_end_4e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_4e} :catch_56
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_4e} :catch_54

    cmp-long v0, v2, v4

    if-nez v0, :cond_53

    const/4 v1, 0x1

    :cond_53
    return v1

    .line 466
    :catch_54
    move-exception v0

    goto :goto_57

    :catch_56
    move-exception v0

    :goto_57
    return v1

    .line 462
    :cond_58
    :goto_58
    return v1
.end method
