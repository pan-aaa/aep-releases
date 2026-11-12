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
.field final packageName:Ljava/lang/String;

.field replaced:Z

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

.field final token:Landroid/media/session/MediaSession$Token;

.field final uid:I

.field final updated:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;Landroid/media/session/MediaController;)V
    .registers 6

    .line 343
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 344
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->token:Landroid/media/session/MediaSession$Token;

    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    .line 345
    nop

    .line 346
    const/4 p2, -0x1

    :try_start_13
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget p2, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 347
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    iget-wide v0, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J
    :try_end_34
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_13 .. :try_end_34} :catch_37
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_34} :catch_35

    .line 348
    goto :goto_3a

    :catch_35
    move-exception p1

    goto :goto_38

    :catch_37
    move-exception p1

    :goto_38
    const-wide/16 v0, -0x1

    .line 349
    :goto_3a
    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    .line 350
    return-void
.end method


# virtual methods
.method valid()Z
    .registers 7

    .line 352
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->replaced:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4a

    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    if-ltz v0, :cond_4a

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_12

    goto :goto_4a

    .line 353
    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 354
    iget-boolean v2, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v2, :cond_45

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->uid:I

    if-ne v0, v2, :cond_45

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-wide v2, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner$Identity;->updated:J
    :try_end_40
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_40} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_40} :catch_46

    cmp-long v0, v2, v4

    if-nez v0, :cond_45

    const/4 v1, 0x1

    :cond_45
    return v1

    .line 355
    :catch_46
    move-exception v0

    goto :goto_49

    :catch_48
    move-exception v0

    :goto_49
    return v1

    .line 352
    :cond_4a
    :goto_4a
    return v1
.end method
