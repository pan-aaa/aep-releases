.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;
.super Ljava/lang/Object;
.source "SourceDiscovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static inspect(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ServiceInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;"
        }
    .end annotation

    .line 95
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 96
    const/16 v1, 0x200

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 97
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x78

    if-le v2, v4, :cond_1f

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1f
    move-object v2, v1

    .line 99
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 100
    if-eqz v1, :cond_44

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-eqz v4, :cond_38

    iget v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v5, -0x7d0

    if-le v4, v5, :cond_33

    goto :goto_38

    :cond_33
    move-object v5, v1

    move-object v1, p1

    move-object p1, v5

    move-object v5, p3

    goto :goto_48

    .line 101
    :cond_38
    :goto_38
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    iget-object v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    iget-object v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    move-object v1, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 100
    :cond_44
    move-object v5, v1

    move-object v1, p1

    move-object p1, v5

    move-object v5, p3

    .line 102
    :goto_48
    if-nez p1, :cond_4d

    const-string p3, ""

    goto :goto_4f

    :cond_4d
    iget-object p3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    .line 103
    :goto_4f
    if-eqz p2, :cond_90

    .line 104
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5a
    :goto_5a
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_80

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ServiceInfo;

    iget-boolean v7, v6, Landroid/content/pm/ServiceInfo;->exported:Z

    if-eqz v7, :cond_5a

    iget-boolean v7, v6, Landroid/content/pm/ServiceInfo;->enabled:Z

    if-eqz v7, :cond_5a

    iget-object v7, v6, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    if-eqz v7, :cond_7a

    iget-object v7, v6, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    .line 106
    invoke-virtual {p0, v7}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_5a

    :cond_7a
    iget-object v6, v6, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5a

    .line 107
    :cond_80
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p2, 0x1

    if-ne p0, p2, :cond_90

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object p3, p0

    check-cast p3, Ljava/lang/String;

    move-object v3, p3

    goto :goto_91

    .line 109
    :cond_90
    move-object v3, p3

    :goto_91
    move-object p0, v0

    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    if-nez p1, :cond_9b

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->signer(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_9d

    :cond_9b
    iget-object p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    :goto_9d
    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_a1} :catch_a2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_a1} :catch_a2

    return-object v0

    .line 110
    :catch_a2
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method static restore(Landroid/content/Context;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;
    .registers 4

    .line 91
    const/4 v0, 0x0

    const-string v1, "\u5df2\u4fdd\u5b58\u7684\u7528\u6237\u97f3\u6e90"

    invoke-static {p0, p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    move-result-object p0

    return-object p0
.end method

.method static scan(Landroid/content/Context;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;
    .registers 15

    .line 39
    const-string v0, "android.media.browse.MediaBrowserService"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 40
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 41
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 42
    nop

    .line 44
    const/16 v4, 0x200

    const/4 v5, 0x1

    :try_start_14
    const-string v6, "androidx.media3.session.MediaSessionService"

    const-string v7, "androidx.media3.session.MediaLibraryService"

    filled-new-array {v0, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    move v8, v7

    :goto_1e
    const/4 v9, 0x3

    if-ge v8, v9, :cond_6c

    aget-object v9, v6, v8

    .line 46
    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10, v4}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v10

    .line 47
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_30
    :goto_30
    nop

    :goto_31
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_69

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/ResolveInfo;

    iget-object v12, v11, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v12, :cond_30

    .line 48
    iget-object v11, v11, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 49
    iget-object v12, v11, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    const-string v13, "\u516c\u5f00\u5a92\u4f53\u670d\u52a1"

    invoke-interface {v2, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_51

    goto :goto_31

    .line 52
    :cond_51
    iget-object v12, v11, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 53
    if-nez v12, :cond_65

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v13, v11, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v13, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    :cond_65
    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_68
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_68} :catch_6d

    goto :goto_30

    .line 44
    :cond_69
    add-int/lit8 v8, v8, 0x1

    goto :goto_1e

    .line 57
    :cond_6c
    goto :goto_6f

    :catch_6d
    move-exception v0

    move v7, v5

    .line 58
    :goto_6f
    const-string v0, "android.permission.MEDIA_CONTENT_CONTROL"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a8

    .line 60
    :try_start_77
    const-string v0, "media_session"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    .line 61
    const/4 v6, 0x0

    if-nez v0, :cond_83

    goto :goto_87

    :cond_83
    invoke-virtual {v0, v6}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v6

    .line 62
    :goto_87
    if-eqz v6, :cond_a5

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8d
    :goto_8d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/media/session/MediaController;

    .line 63
    if-eqz v6, :cond_8d

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v8, "\u5df2\u6388\u6743\u7684\u7cfb\u7edf\u64ad\u653e\u4f1a\u8bdd"

    invoke-interface {v2, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a4
    .catch Ljava/lang/SecurityException; {:try_start_77 .. :try_end_a4} :catch_a6

    goto :goto_8d

    .line 64
    :cond_a5
    goto :goto_a8

    :catch_a6
    move-exception v0

    move v7, v5

    .line 67
    :cond_a8
    :goto_a8
    :try_start_a8
    new-instance v0, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    invoke-direct {v0, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v6, "android.intent.category.APP_MUSIC"

    invoke-virtual {v0, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 68
    invoke-virtual {v1, v0, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_bd
    :goto_bd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 69
    iget-object v8, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v8, :cond_bd

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v8, "\u97f3\u4e50\u542f\u52a8\u5165\u53e3"

    invoke-interface {v2, v6, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d6
    .catch Ljava/lang/SecurityException; {:try_start_a8 .. :try_end_d6} :catch_d8

    goto :goto_bd

    .line 70
    :cond_d7
    goto :goto_da

    :catch_d8
    move-exception v0

    move v7, v5

    .line 72
    :goto_da
    :try_start_da
    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e2
    :goto_e2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_fa

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 73
    iget v4, v1, Landroid/content/pm/ApplicationInfo;->category:I

    if-ne v4, v5, :cond_e2

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v4, "\u7cfb\u7edf\u97f3\u9891\u5206\u7c7b"

    invoke-interface {v2, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f9
    .catch Ljava/lang/SecurityException; {:try_start_da .. :try_end_f9} :catch_fc

    goto :goto_e2

    .line 74
    :cond_fa
    move v5, v7

    goto :goto_fd

    :catch_fc
    move-exception v0

    .line 75
    :goto_fd
    const-string v0, "com.luna.music.car"

    const-string v1, "\u5df2\u77e5\u9002\u914d"

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.fenghuolun.audio.player"

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    const-string v0, "com.tencent.qqmusiccar"

    const-string v1, "\u539f\u5382\u5e94\u7528"

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.netease.cloudmusic.iot"

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_122
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 79
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13d

    goto :goto_122

    .line 80
    :cond_13d
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0, v4, v6, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    move-result-object v2

    .line 81
    if-eqz v2, :cond_15c

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 82
    :cond_15c
    goto :goto_122

    .line 84
    :cond_15d
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->entries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_165
    :goto_165
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_180

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-virtual {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v2

    if-nez v2, :cond_165

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    invoke-direct {v2, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_165

    .line 85
    :cond_180
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$1;

    invoke-direct {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 88
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    if-eqz v5, :cond_18f

    const-string v1, "\u90e8\u5206\u5e94\u7528\u4fe1\u606f\u4e0d\u53ef\u8bbf\u95ee\uff0c\u4ec5\u663e\u793a\u5f53\u524d\u7528\u6237\u53ef\u53d1\u73b0\u7684\u97f3\u6e90"

    goto :goto_19a

    :cond_18f
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_198

    const-string v1, "\u5f53\u524d\u7528\u6237\u672a\u53d1\u73b0\u53ef\u8bc6\u522b\u7684\u97f3\u6e90\u5e94\u7528"

    goto :goto_19a

    :cond_198
    const-string v1, "\u6309\u516c\u5f00\u5a92\u4f53\u670d\u52a1\u3001\u97f3\u4e50\u5165\u53e3\u3001\u97f3\u9891\u5206\u7c7b\u53ca\u5df2\u6709\u6388\u6743\u7684\u64ad\u653e\u4f1a\u8bdd\u53d1\u73b0\uff1b\u6dfb\u52a0\u540e\u53ef\u7528\u80fd\u529b\u4ee5\u5b9e\u9645\u8fde\u63a5\u4e3a\u51c6"

    :goto_19a
    invoke-direct {p0, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;-><init>(Ljava/util/List;Ljava/lang/String;)V

    return-object p0
.end method

.method static signer(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 114
    const-string v0, ""

    const/high16 v1, 0x8000000

    :try_start_4
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 115
    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    if-eqz p1, :cond_5f

    iget-object p1, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p1}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    move-result p1

    if-eqz p1, :cond_15

    goto :goto_5f

    .line 116
    :cond_15
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    .line 117
    if-eqz p0, :cond_5e

    array-length p1, p0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_22

    goto :goto_5e

    .line 118
    :cond_22
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/4 v1, 0x0

    aget-object p0, p0, v1

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v2, 0x40

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 120
    array-length v2, p0

    :goto_3b
    if-ge v1, v2, :cond_59

    aget-byte v3, p0, v1

    ushr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3b

    .line 121
    :cond_59
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_5d} :catch_60

    return-object p0

    .line 117
    :cond_5e
    :goto_5e
    return-object v0

    .line 115
    :cond_5f
    :goto_5f
    return-object v0

    .line 122
    :catch_60
    move-exception p0

    return-object v0
.end method
