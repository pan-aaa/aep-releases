.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;
    }
.end annotation


# static fields
.field public static final PACKAGE:Ljava/lang/String; = "io.neta.music"

.field public static final RESEARCH_COMMIT:Ljava/lang/String; = "7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5"

.field public static final SERVICE:Ljava/lang/String; = "io.neta.music.playback.PlaybackService"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static inspect(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;
    .locals 12

    .line 45
    const-string v0, "io.neta.music"

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V

    .line 48
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 49
    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 50
    iget-object v2, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 51
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    iget-boolean v2, v2, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    .line 52
    :goto_0
    nop

    .line 53
    iget-object v5, v1, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "io.neta.music.playback.PlaybackService"

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    :try_start_1
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    array-length v5, v1

    move v8, v4

    :goto_1
    if-ge v8, v5, :cond_2

    aget-object v9, v1, v8

    .line 54
    iget-object v10, v9, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    iget-object v10, v9, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    move-object v7, v9

    .line 53
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 56
    :cond_2
    nop

    .line 57
    if-eqz v7, :cond_5

    .line 58
    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, v0, v6}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result p0

    .line 59
    if-eq p0, v3, :cond_4

    if-nez p0, :cond_3

    iget-boolean p0, v7, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move p0, v4

    goto :goto_3

    :cond_4
    :goto_2
    move p0, v3

    goto :goto_3

    .line 57
    :cond_5
    move p0, v4

    .line 62
    :goto_3
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    move v5, v3

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    move v3, v4

    :goto_4
    if-eqz v7, :cond_7

    iget-boolean v6, v7, Landroid/content/pm/ServiceInfo;->exported:Z

    if-eqz v6, :cond_7

    move v6, v5

    goto :goto_5

    :cond_7
    move v6, v5

    move v5, v4

    :goto_5
    if-eqz v7, :cond_8

    iget-object v7, v7, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz v7, :cond_8

    goto :goto_6

    :cond_8
    move v6, v4

    :goto_6
    const/4 v7, 0x0

    move v4, p0

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZZZZLcom/hozonauto/multiwindow/fresh/MusicDiscovery$1;)V

    .line 65
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->contract_pending:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v10, -0x1

    const/4 v11, 0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    invoke-static/range {v1 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    .line 67
    return-object v0

    .line 72
    :catch_0
    move-exception v0

    .line 73
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;

    move-result-object p0

    return-object p0

    .line 70
    :catch_1
    move-exception v0

    .line 71
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->permission_denied:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;

    move-result-object p0

    return-object p0

    .line 68
    :catch_2
    move-exception v0

    .line 69
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->package_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;

    move-result-object p0

    return-object p0
.end method

.method private static missing(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;
    .locals 19

    .line 78
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-object/from16 v4, p1

    invoke-static/range {v0 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V

    .line 80
    new-instance v11, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v12, p0

    invoke-direct/range {v11 .. v18}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Snapshot;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZZZZLcom/hozonauto/multiwindow/fresh/MusicDiscovery$1;)V

    return-object v11
.end method
