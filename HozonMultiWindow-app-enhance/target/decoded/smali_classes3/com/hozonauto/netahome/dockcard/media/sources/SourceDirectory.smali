.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;
.super Ljava/lang/Object;
.source "SourceDirectory.java"


# static fields
.field private static final MEMBERS:Ljava/lang/String; = "managed_apps_v2"

.field private static final OEM_MEMBERS:Ljava/lang/String; = "oem_members_v3"

.field private static final ORDER:Ljava/lang/String; = "ordered_keys"

.field private static final SELECTED:Ljava/lang/String; = "selected_key"

.field private static final STORE:Ljava/lang/String; = "music_sources_v1"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 65
    if-nez p0, :cond_8

    return-object v0

    .line 66
    :cond_8
    const-string v1, "iconList"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 67
    if-eqz p0, :cond_3f

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_3e

    .line 68
    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "getMediaSource"

    invoke-static {v1, v4, v3, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 69
    if-eqz v1, :cond_3e

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 67
    :cond_3e
    goto :goto_16

    .line 71
    :cond_3f
    return-object v0
.end method

.method private static add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            "Z",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 145
    invoke-static {p1, p2, p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p4, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    goto :goto_1d

    :cond_15
    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p5, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_22

    :goto_1d
    iget-object p1, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 146
    :cond_22
    return-void
.end method

.method static array(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 2

    .line 33
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception p0

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method static available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z
    .registers 4

    .line 47
    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p0

    iget-boolean p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-eqz p0, :cond_1b

    goto :goto_19

    :cond_11
    iget p0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 p1, 0x8

    if-ne p0, p1, :cond_19

    if-eqz p2, :cond_1b

    :cond_19
    :goto_19
    const/4 p0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    :goto_1c
    return p0
.end method

.method public static bindIcon(Landroid/widget/ImageView;I)Z
    .registers 4

    .line 157
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2d

    .line 158
    :cond_d
    :try_start_d
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_1e} :catch_1f

    .line 159
    goto :goto_26

    :catch_1f
    move-exception v0

    const v0, 0x1080093

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 160
    :goto_26
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0

    .line 157
    :cond_2d
    :goto_2d
    const/4 p0, 0x0

    return p0
.end method

.method public static compact(Ljava/lang/Object;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 163
    check-cast p0, Ljava/util/List;

    const/4 v0, 0x2

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static externalName(I)Ljava/lang/String;
    .registers 2

    .line 164
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    goto :goto_10

    :cond_f
    const/4 p0, 0x0

    :goto_10
    return-object p0
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 2

    .line 74
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    .line 75
    :catch_b
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static legacyJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    .line 188
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 190
    :try_start_5
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getMediaSource"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 191
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-eqz v4, :cond_33

    goto :goto_b

    .line 192
    :cond_33
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "mediaSource"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "sourceName"

    const-string v5, "getSourceName"

    new-array v6, v3, [Ljava/lang/Class;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v5, v6, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_b

    .line 193
    :cond_50
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_54
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_54} :catch_55
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    return-object p0

    .line 194
    :catch_55
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method static members(Landroid/content/Context;)Ljava/util/LinkedHashSet;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 50
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 51
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "[]"

    const-string v3, "managed_apps_v2"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 52
    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_63

    .line 53
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_28

    goto :goto_60

    .line 54
    :cond_28
    const-string v6, "package"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->restore(Landroid/content/Context;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    move-result-object v8

    .line 55
    if-nez v8, :cond_37

    goto :goto_60

    .line 56
    :cond_37
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    .line 57
    if-nez v9, :cond_4f

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    const-string v9, "service"

    invoke-virtual {v5, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "signer"

    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v8, v9, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    .line 58
    :cond_4f
    invoke-virtual {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_60

    iget-object v6, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_60

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 52
    :cond_60
    :goto_60
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 60
    :cond_63
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eq v4, v1, :cond_80

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    :cond_80
    return-object v0
.end method

.method static membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V
    .registers 12

    .line 78
    const-string v0, "managed_apps_v2"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    return-void

    .line 80
    :cond_10
    :try_start_10
    const-string v1, "mContext"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 81
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v2

    .line 82
    if-nez p2, :cond_31

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    const/16 v3, 0x35

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 83
    :cond_31
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v3

    if-nez v3, :cond_9e

    .line 84
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 85
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_40
    :goto_40
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    if-eqz v4, :cond_40

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-nez v4, :cond_40

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_40

    .line 86
    :cond_5c
    if-eqz p2, :cond_64

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_69

    :cond_64
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 87
    :goto_69
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_72
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_72

    .line 88
    :cond_82
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "oem_members_v3"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    return-void

    .line 91
    :cond_9e
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "[]"

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 92
    nop

    .line 93
    const/4 v4, 0x0

    move v5, v4

    :goto_b4
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6
    :try_end_b8
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_10 .. :try_end_b8} :catch_120
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_b8} :catch_120

    const-string v7, "package"

    if-ge v4, v6, :cond_de

    :try_start_bc
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_c3

    goto :goto_db

    .line 94
    :cond_c3
    iget-object v8, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d8

    if-eqz p2, :cond_db

    if-nez v5, :cond_db

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const/4 v5, 0x1

    goto :goto_db

    .line 95
    :cond_d8
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 93
    :cond_db
    :goto_db
    add-int/lit8 v4, v4, 0x1

    goto :goto_b4

    .line 97
    :cond_de
    if-eqz p2, :cond_105

    if-nez v5, :cond_105

    invoke-static {v1, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p2

    iget-boolean p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-eqz p2, :cond_105

    .line 98
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "service"

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    invoke-virtual {p2, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "signer"

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {p2, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 100
    :cond_105
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V
    :try_end_11e
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_bc .. :try_end_11e} :catch_120
    .catch Lorg/json/JSONException; {:try_start_bc .. :try_end_11e} :catch_120

    .line 101
    nop

    .line 102
    return-void

    .line 101
    :catch_120
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static merge(Ljava/lang/Object;)V
    .registers 20

    .line 104
    move-object/from16 v0, p0

    const-string v1, "iconList"

    const-string v2, "oem_members_v3"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 105
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 106
    invoke-static {v0, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    return-void

    .line 108
    :cond_14
    :try_start_14
    const-string v4, "mContext"

    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Landroid/content/Context;

    if-nez v6, :cond_20

    return-void

    .line 109
    :cond_20
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v8

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->members(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v9

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 110
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 111
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4
    :try_end_3a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_14 .. :try_end_3a} :catch_251

    const-string v7, "[]"

    const/4 v11, 0x0

    if-eqz v4, :cond_5c

    .line 112
    :try_start_3f
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 113
    move v12, v11

    :goto_4c
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_80

    invoke-virtual {v4, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_4c

    .line 114
    :cond_5c
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_64
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_80

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 115
    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v13

    if-eqz v13, :cond_7f

    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v13

    if-nez v13, :cond_7f

    invoke-virtual {v10, v12}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 116
    :cond_7f
    goto :goto_64

    .line 114
    :cond_80
    nop

    .line 117
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b7

    .line 118
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v10}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_94
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v4, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_94

    .line 119
    :cond_a4
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v12, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    :cond_b7
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseSource8(Ljava/lang/Object;)I

    move-result v2

    .line 122
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v12, "ordered_keys"

    invoke-interface {v4, v12, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 123
    move v12, v11

    :goto_ca
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v12, v7, :cond_de

    invoke-virtual {v4, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    invoke-static/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_ca

    .line 124
    :cond_de
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 125
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;
    :try_end_e9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3f .. :try_end_e9} :catch_251

    .line 126
    const-string v12, "getMediaSource"

    if-eqz v7, :cond_13b

    :try_start_ed
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_f1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_13b

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    if-eqz v14, :cond_12e

    .line 127
    new-array v15, v11, [Ljava/lang/Class;

    move-object/from16 v16, v5

    new-array v5, v11, [Ljava/lang/Object;

    invoke-static {v14, v12, v15, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v5

    .line 128
    if-eqz v5, :cond_129

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    const-string v15, "getSourceName"

    move-object/from16 v17, v6

    new-array v6, v11, [Ljava/lang/Class;

    move-object/from16 v18, v7

    new-array v7, v11, [Ljava/lang/Object;

    invoke-static {v14, v15, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_134

    :cond_129
    move-object/from16 v17, v6

    move-object/from16 v18, v7

    goto :goto_134

    .line 126
    :cond_12e
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    :goto_134
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    goto :goto_f1

    :cond_13b
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    .line 130
    if-eqz v18, :cond_176

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_147
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_176

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_16d

    new-array v6, v11, [Ljava/lang/Class;

    new-array v7, v11, [Ljava/lang/Object;

    invoke-static {v5, v12, v6, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    invoke-static/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_171

    :cond_16d
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    :goto_171
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    goto :goto_147

    :cond_176
    move-object/from16 v5, v16

    move-object/from16 v6, v17

    .line 131
    invoke-virtual {v10}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_17e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_192

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    invoke-static/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_17e

    .line 132
    :cond_192
    invoke-virtual {v9}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_196
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1aa

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    invoke-static/range {v5 .. v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_196

    .line 133
    :cond_1aa
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v9, "selected_key"

    const-string v10, ""

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 134
    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1c8

    new-instance v9, Ljava/util/LinkedHashSet;

    invoke-direct {v9}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v9, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9, v5}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    move-object v5, v9

    .line 135
    :cond_1c8
    const-string v7, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v9, v11

    const-class v10, Ljava/lang/String;

    const/4 v11, 0x1

    aput-object v10, v9, v11

    invoke-virtual {v7, v9}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v7

    .line 136
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 137
    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1e7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_216

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v12

    iget v13, v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v4, v11}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_208

    invoke-virtual {v4, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    goto :goto_20a

    :cond_208
    iget-object v11, v12, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    :goto_20a
    filled-new-array {v13, v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e7

    .line 138
    :cond_216
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v4

    iget-object v4, v4, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_227

    const/16 v4, 0x35

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 139
    :cond_227
    invoke-static {v0, v1, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v6, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->save(Landroid/content/Context;Ljava/lang/Iterable;)V

    .line 140
    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_235

    const/4 v1, 0x0

    goto :goto_243

    :cond_235
    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    :goto_243
    invoke-static {v0, v3, v1, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryChanged(Ljava/lang/Object;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V

    .line 141
    const-string v0, "oem:netease"

    invoke-virtual {v5, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v8, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseDirectory(ZIZ)V
    :try_end_24f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_ed .. :try_end_24f} :catch_251

    .line 142
    nop

    .line 143
    return-void

    .line 142
    :catch_251
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Source directory ABI mismatch"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static netease(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 32
    const-string v0, "hasNetEaseSource"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static persist(Ljava/lang/Object;I)V
    .registers 8

    .line 150
    :try_start_0
    const-string v0, "mContext"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 151
    const-string v2, "iconList"

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_19
    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const-string v3, "getMediaSource"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2, v3, v5, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    if-eqz v2, :cond_19

    iget-object v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 152
    :cond_40
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->save(Landroid/content/Context;Ljava/lang/Iterable;)V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    .line 153
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "selected_key"

    if-nez p0, :cond_56

    const-string p0, ""

    goto :goto_58

    :cond_56
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    :goto_58
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_5f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_5f} :catch_61

    .line 154
    nop

    .line 155
    return-void

    .line 154
    :catch_61
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 31
    const-string v0, "music_sources_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static refreshView(Ljava/lang/Object;)V
    .registers 9

    .line 175
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 177
    :cond_b
    :try_start_b
    const-string v0, "soundIconViewAdapter"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_14

    return-void

    .line 178
    :cond_14
    const-string v0, "isIconExp"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 179
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 180
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 181
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_41

    const-string v2, "showCurIcon"

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v2, v5, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    :cond_41
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "showIconView"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v4

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x2

    aput-object v6, v5, v7

    invoke-virtual {v1, v2, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 183
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v2, v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_71
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_b .. :try_end_71} :catch_73

    .line 184
    nop

    .line 185
    return-void

    .line 184
    :catch_73
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static restoreLegacy(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 37
    const/4 v2, 0x2

    :try_start_b
    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-virtual {p1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 38
    move v2, v4

    :goto_20
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_68

    .line 39
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2e

    const/4 v5, 0x0

    goto :goto_38

    :cond_2e
    const-string v5, "mediaSource"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v5

    .line 41
    :goto_38
    if-eqz v5, :cond_65

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_65

    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_65

    iget v6, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "sourceName"

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    invoke-virtual {v3, v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_65
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_b .. :try_end_65} :catch_69

    .line 38
    :cond_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 43
    :cond_68
    return-object v0

    .line 44
    :catch_69
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static restoredId(Ljava/lang/Object;I)I
    .registers 6

    .line 167
    :try_start_0
    const-string v0, "mContext"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "selected_key"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 168
    if-eqz v1, :cond_2d

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v2

    if-eqz v2, :cond_2d

    iget p0, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    return p0

    .line 169
    :cond_2d
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    .line 170
    if-eqz v1, :cond_44

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v2

    if-eqz v2, :cond_44

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v0

    if-eqz v0, :cond_44

    return p1

    .line 171
    :cond_44
    const-string p1, "iconList"

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_54

    :goto_53
    goto :goto_69

    :cond_54
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "getMediaSource"

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, p1, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_68
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_68} :catch_6a

    goto :goto_53

    :goto_69
    return v0

    .line 172
    :catch_6a
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static save(Landroid/content/Context;Ljava/lang/Iterable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 147
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9

    :cond_19
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "ordered_keys"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 27
    return-void
.end method
