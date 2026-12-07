.class public final Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;
.super Ljava/lang/Object;
.source "MusicDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;,
        Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;
    }
.end annotation


# static fields
.field public static final MAX_CANDIDATES:I = 0x20

.field private static final MAX_QUERY_ITEMS:I = 0x80

.field public static final PACKAGE:Ljava/lang/String; = "io.neta.music"

.field public static final RESEARCH_COMMIT:Ljava/lang/String; = "7cd0d4c0bfbbaf28c9d143a89d622dfde83bc1d5"

.field public static final SERVICE:Ljava/lang/String; = "io.neta.music.playback.PlaybackService"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 12

    .line 88
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 89
    const v3, 0x8000004

    invoke-virtual {v0, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 91
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 92
    nop

    .line 93
    iget-object v5, v3, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    iget-object v5, v3, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    array-length v8, v5

    move v9, v6

    :goto_0
    if-ge v9, v8, :cond_1

    aget-object v10, v5, v9

    .line 94
    iget-object v11, v10, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {p2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    iget-object v11, v10, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    move-object v7, v10

    .line 93
    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    .line 95
    :cond_1
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getApplicationEnabledSetting(Ljava/lang/String;)I

    move-result v5

    .line 96
    const/4 v8, 0x1

    if-eq v5, v8, :cond_3

    if-nez v5, :cond_2

    if-eqz v4, :cond_2

    iget-boolean v5, v4, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move v5, v6

    goto :goto_2

    :cond_3
    :goto_1
    move v5, v8

    .line 98
    :goto_2
    nop

    .line 99
    if-eqz v7, :cond_6

    .line 100
    new-instance v9, Landroid/content/ComponentName;

    invoke-direct {v9, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v9

    .line 101
    if-eq v9, v8, :cond_5

    if-nez v9, :cond_4

    iget-boolean v9, v7, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz v9, :cond_4

    goto :goto_3

    :cond_4
    move v9, v6

    goto :goto_4

    :cond_5
    :goto_3
    move v9, v8

    goto :goto_4

    .line 99
    :cond_6
    move v9, v6

    .line 104
    :goto_4
    if-nez v4, :cond_7

    move-object v0, p1

    goto :goto_5

    :cond_7
    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 105
    :goto_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v10, 0x50

    if-le v4, v10, :cond_8

    invoke-virtual {v0, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 106
    :cond_8
    if-nez v7, :cond_9

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    goto :goto_6

    .line 107
    :cond_9
    if-eqz v5, :cond_a

    if-eqz v9, :cond_a

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    goto :goto_6

    :cond_a
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->disabled:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    .line 108
    :goto_6
    move-object v5, v3

    move-object v3, v0

    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->signerSnapshot(Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v5

    if-eqz v7, :cond_b

    iget-boolean v9, v7, Landroid/content/pm/ServiceInfo;->exported:Z

    if-eqz v9, :cond_b

    move v9, v8

    goto :goto_7

    :cond_b
    move v9, v6

    :goto_7
    if-eqz v7, :cond_c

    iget-object v7, v7, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz v7, :cond_c

    goto :goto_8

    :cond_c
    move v8, v6

    :goto_8
    move-object v1, p1

    move-object v2, p2

    move-object v6, v4

    move-object v4, v5

    move v7, v9

    move-object v5, p3

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZ)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 114
    :catch_0
    move-exception v0

    .line 115
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {p1, p2, p3, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    return-object v0

    .line 112
    :catch_1
    move-exception v0

    .line 113
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {p1, p2, p3, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    return-object v0

    .line 110
    :catch_2
    move-exception v0

    .line 111
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-static {p1, p2, p3, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    return-object v0
.end method

.method private static missing(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 9

    .line 119
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v4, ""

    move-object v3, p0

    move-object v1, p0

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;ZZ)V

    return-object v0
.end method

.method public static scan(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;
    .locals 18

    .line 54
    move-object/from16 v1, p0

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 55
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 56
    nop

    .line 57
    nop

    .line 58
    const-string v0, "io.neta.music.playback.PlaybackService"

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->research:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    const-string v5, "io.neta.music"

    invoke-static {v1, v5, v0, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v0

    .line 59
    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->denied:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-ne v4, v5, :cond_0

    move v5, v6

    move v4, v7

    move v8, v4

    goto :goto_0

    .line 60
    :cond_0
    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->failed:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v4, v5, :cond_1

    move v8, v6

    move v4, v7

    move v5, v4

    goto :goto_0

    .line 61
    :cond_1
    move v4, v6

    move v5, v7

    move v8, v5

    .line 62
    :goto_0
    iget-object v9, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->absent_or_hidden:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-eq v9, v10, :cond_2

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    :cond_2
    const-string v0, "androidx.media3.session.MediaSessionService"

    const-string v9, "android.media.browse.MediaBrowserService"

    filled-new-array {v0, v9}, [Ljava/lang/String;

    move-result-object v9

    .line 64
    const/4 v10, 0x2

    new-array v11, v10, [Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->media3:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    aput-object v0, v11, v7

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->browser:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    aput-object v0, v11, v6

    .line 65
    move v14, v4

    move v15, v5

    move v4, v7

    move/from16 v17, v4

    move/from16 v16, v8

    :goto_1
    if-ge v4, v10, :cond_a

    .line 67
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    aget-object v5, v9, v4

    invoke-direct {v0, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v7}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 68
    add-int/lit8 v14, v14, 0x1

    .line 69
    if-nez v0, :cond_3

    goto/16 :goto_5

    .line 70
    :cond_3
    nop

    .line 71
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v5, v7

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/ResolveInfo;

    .line 72
    add-int/lit8 v12, v5, 0x1

    const/16 v13, 0x80

    if-lt v5, v13, :cond_4

    move/from16 v17, v6

    goto/16 :goto_4

    .line 73
    :cond_4
    iget-object v5, v8, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 74
    if-eqz v5, :cond_8

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v13, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    iget-object v8, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 75
    const/16 v13, 0xff

    invoke-static {v8, v13}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v8

    if-eqz v8, :cond_8

    iget-object v8, v5, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    const/16 v13, 0x200

    invoke-static {v8, v13}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_3

    .line 76
    :cond_5
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, "/"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v13, v5, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 77
    invoke-virtual {v3, v8}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_3

    .line 78
    :cond_6
    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v13

    const/16 v6, 0x20

    if-lt v13, v6, :cond_7

    move v5, v12

    const/4 v6, 0x1

    const/16 v17, 0x1

    goto :goto_2

    .line 79
    :cond_7
    iget-object v6, v5, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v5, v5, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    aget-object v13, v11, v4

    invoke-static {v1, v6, v5, v13}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v5

    invoke-virtual {v3, v8, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    nop

    .line 71
    :cond_8
    :goto_3
    move v5, v12

    const/4 v6, 0x1

    goto :goto_2

    .line 82
    :catch_0
    move-exception v0

    add-int/lit8 v16, v16, 0x1

    goto :goto_5

    .line 81
    :catch_1
    move-exception v0

    add-int/lit8 v15, v15, 0x1

    .line 82
    :cond_9
    :goto_4
    nop

    .line 65
    :goto_5
    add-int/lit8 v4, v4, 0x1

    const/4 v6, 0x1

    goto/16 :goto_1

    .line 84
    :cond_a
    new-instance v12, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    new-instance v13, Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v13, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct/range {v12 .. v17}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;-><init>(Ljava/util/List;IIIZ)V

    return-object v12
.end method

.method private static signerSnapshot(Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .locals 13

    .line 122
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 123
    :cond_0
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 124
    if-eqz p0, :cond_6

    array-length v0, p0

    if-eqz v0, :cond_6

    array-length v0, p0

    const/16 v2, 0x8

    if-le v0, v2, :cond_1

    goto/16 :goto_3

    .line 125
    :cond_1
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 127
    :try_start_0
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 128
    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, p0, v5

    .line 129
    new-instance v7, Ljava/lang/StringBuilder;

    const/16 v8, 0x40

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 130
    invoke-virtual {v6}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v6

    array-length v8, v6

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_2

    aget-byte v10, v6, v9

    .line 131
    ushr-int/lit8 v11, v10, 0x4

    and-int/lit8 v11, v11, 0xf

    const/16 v12, 0x10

    invoke-static {v11, v12}, Ljava/lang/Character;->forDigit(II)C

    move-result v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 132
    and-int/lit8 v10, v10, 0xf

    invoke-static {v10, v12}, Ljava/lang/Character;->forDigit(II)C

    move-result v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 130
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 134
    :cond_2
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 136
    :cond_3
    nop

    .line 137
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    invoke-virtual {v0}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x2c

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 139
    :cond_5
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :catch_0
    move-exception p0

    return-object v1

    .line 124
    :cond_6
    :goto_3
    return-object v1
.end method

.method public static validName(Ljava/lang/String;I)Z
    .locals 1

    .line 142
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_0

    const-string p1, "[A-Za-z0-9_.$]+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static validSigners(Ljava/lang/String;)Z
    .locals 1

    .line 145
    if-eqz p0, :cond_0

    const-string v0, "[0-9a-f]{64}(,[0-9a-f]{64}){0,7}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
