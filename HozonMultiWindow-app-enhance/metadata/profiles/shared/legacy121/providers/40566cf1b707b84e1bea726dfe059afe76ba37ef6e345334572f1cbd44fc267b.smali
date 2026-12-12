.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;
.super Ljava/lang/Object;
.source "SourceDirectory.java"


# static fields
.field private static final MEMBERS:Ljava/lang/String; = "managed_apps_v2"

.field private static final NETEASE_CHOICE:Ljava/lang/String; = "netease_explicit_v4"

.field private static final NETEASE_ENABLED:Ljava/lang/String; = "netease_enabled_v4"

.field private static final OEM_MEMBERS:Ljava/lang/String; = "oem_members_v3"

.field private static final ORDER:Ljava/lang/String; = "ordered_keys"

.field private static final SELECTED:Ljava/lang/String; = "selected_key"

.field private static final SELECTED_IDENTITY:Ljava/lang/String; = "selected_identity_v1"

.field private static final STORE:Ljava/lang/String; = "music_sources_v1"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 22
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

    .line 74
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 75
    if-nez p0, :cond_8

    return-object v0

    .line 76
    :cond_8
    const-string v1, "iconList"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 77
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

    .line 78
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

    .line 79
    if-eqz v1, :cond_3e

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 77
    :cond_3e
    goto :goto_16

    .line 81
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

    .line 176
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

    .line 177
    :cond_22
    return-void
.end method

.method static array(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 2

    .line 41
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

    .line 55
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

    .line 244
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2d

    .line 245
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

    .line 246
    goto :goto_26

    :catch_1f
    move-exception v0

    const v0, 0x1080093

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 247
    :goto_26
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0

    .line 244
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

    .line 250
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

.method private static declared(Landroid/content/Context;)Ljava/util/LinkedHashSet;
    .registers 8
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

    .line 181
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 182
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "oem_members_v3"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 183
    const/4 v2, 0x0

    move v4, v2

    :goto_17
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_35

    .line 184
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v5

    .line 185
    if-eqz v5, :cond_32

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_32

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 183
    :cond_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 187
    :cond_35
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "managed_apps_v2"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 188
    nop

    :goto_44
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_78

    .line 189
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_51

    goto :goto_75

    .line 190
    :cond_51
    const-string v3, "package"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_75

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "app:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 188
    :cond_75
    :goto_75
    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 192
    :cond_78
    return-object v0
.end method

.method public static externalName(I)Ljava/lang/String;
    .registers 2

    .line 251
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

    .line 24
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

    .line 30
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

    .line 84
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    .line 85
    :catch_b
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static legacyJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    .line 294
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 296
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

    .line 297
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-eqz v4, :cond_33

    goto :goto_b

    .line 298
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

    .line 299
    :cond_50
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_54
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_54} :catch_55
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    return-object p0

    .line 300
    :catch_55
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static legacyOpenHost()Z
    .registers 3

    .line 36
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.hozonauto.netahome.dockcard.media.sources.MusicHostAbi"

    const-class v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 37
    const-string v2, "LEGACY_OPEN"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 38
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1c} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1c} :catch_1d

    return v0

    .line 39
    :catch_1d
    move-exception v1

    goto :goto_20

    :catch_1f
    move-exception v1

    :goto_20
    return v0
.end method

.method static members(Landroid/content/Context;)Ljava/util/LinkedHashSet;
    .registers 13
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

    .line 58
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 59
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

    .line 60
    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_76

    .line 61
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_28

    goto :goto_73

    .line 62
    :cond_28
    const-string v6, "package"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->restore(Landroid/content/Context;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    move-result-object v8

    .line 64
    if-nez v8, :cond_3a

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_73

    .line 65
    :cond_3a
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    .line 66
    const-string v10, "signer"

    if-nez v9, :cond_52

    iget-object v8, v8, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;->label:Ljava/lang/String;

    const-string v9, "service"

    invoke-virtual {v5, v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v8, v9, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    .line 67
    :cond_52
    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_62

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_73

    .line 68
    :cond_62
    invoke-virtual {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_73

    iget-object v6, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_73

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 60
    :cond_73
    :goto_73
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 70
    :cond_76
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eq v4, v1, :cond_93

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    :cond_93
    return-object v0
.end method

.method static membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V
    .registers 14

    .line 88
    const-string v0, "managed_apps_v2"

    const-string v1, "oem_members_v3"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    return-void

    .line 90
    :cond_12
    :try_start_12
    const-string v2, "mContext"

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 91
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v3

    .line 92
    if-nez p2, :cond_33

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    const/16 v4, 0x35

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 93
    :cond_33
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4
    :try_end_37
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_37} :catch_16d
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_37} :catch_16d

    const-string v5, "[]"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v4, :cond_df

    .line 94
    :try_start_3d
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 95
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 96
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 97
    nop

    :goto_59
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v6, v4, :cond_89

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_59

    .line 98
    :cond_69
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6d
    :goto_6d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_89

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v5

    if-eqz v5, :cond_6d

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v5

    if-nez v5, :cond_6d

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6d

    :cond_89
    nop

    .line 99
    if-eqz p2, :cond_92

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_97

    :cond_92
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 100
    :goto_97
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_a0

    .line 101
    :cond_b0
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 102
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyOpenHost()Z

    move-result v1

    if-eqz v1, :cond_d5

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0x8

    if-ne p1, v1, :cond_d5

    const-string p1, "netease_explicit_v4"

    if-eqz p2, :cond_d1

    goto :goto_d2

    :cond_d1
    const/4 v7, -0x1

    :goto_d2
    invoke-interface {v0, p1, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 103
    :cond_d5
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 104
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    return-void

    .line 106
    :cond_df
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 107
    nop

    .line 108
    move v4, v6

    :goto_f2
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5
    :try_end_f6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d .. :try_end_f6} :catch_16d
    .catch Lorg/json/JSONException; {:try_start_3d .. :try_end_f6} :catch_16d

    const-string v8, "signer"

    const-string v9, "package"

    if-ge v6, v5, :cond_12c

    :try_start_fc
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_103

    goto :goto_129

    .line 109
    :cond_103
    iget-object v10, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_126

    if-eqz p2, :cond_129

    if-nez v4, :cond_129

    iget-object v9, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    const-string v10, ""

    invoke-virtual {v5, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_129

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move v4, v7

    goto :goto_129

    .line 110
    :cond_126
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 108
    :cond_129
    :goto_129
    add-int/lit8 v6, v6, 0x1

    goto :goto_f2

    .line 112
    :cond_12c
    if-eqz p2, :cond_152

    if-nez v4, :cond_152

    .line 113
    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p2

    iget-boolean p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-nez p2, :cond_139

    return-void

    .line 114
    :cond_139
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p2, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "service"

    iget-object v4, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    invoke-virtual {p2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {p2, v8, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 116
    :cond_152
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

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
    :try_end_16b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_fc .. :try_end_16b} :catch_16d
    .catch Lorg/json/JSONException; {:try_start_fc .. :try_end_16b} :catch_16d

    .line 117
    nop

    .line 118
    return-void

    .line 117
    :catch_16d
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static merge(Ljava/lang/Object;)V
    .registers 24

    .line 120
    move-object/from16 v0, p0

    const-string v1, "iconList"

    const-string v2, "netease_enabled_v4"

    const-string v3, "oem_members_v3"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 121
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 122
    invoke-static {v0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16

    return-void

    .line 124
    :cond_16
    :try_start_16
    const-string v5, "mContext"

    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Landroid/content/Context;

    if-nez v7, :cond_22

    return-void

    .line 125
    :cond_22
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->pinSelectionIdentity(Landroid/content/Context;)V

    .line 126
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v9

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->members(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v10

    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 127
    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    .line 128
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v12, 0x0

    if-eqz v5, :cond_61

    .line 129
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v8, "[]"

    invoke-interface {v5, v3, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 130
    move v8, v12

    :goto_51
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v8, v13, :cond_85

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_51

    .line 131
    :cond_61
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_69
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_85

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 132
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v13

    if-eqz v13, :cond_84

    invoke-virtual {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v13

    if-nez v13, :cond_84

    invoke-virtual {v11, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_84
    goto :goto_69

    .line 131
    :cond_85
    nop

    .line 136
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->legacyOpenHost()Z

    move-result v5
    :try_end_8a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_16 .. :try_end_8a} :catch_2f4

    const-string v14, "oem:netease"

    if-eqz v5, :cond_ea

    .line 137
    :try_start_8e
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 138
    invoke-interface {v5, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a0

    invoke-interface {v5, v2, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-nez v8, :cond_a0

    const/4 v8, 0x1

    goto :goto_a1

    :cond_a0
    move v8, v12

    .line 139
    :goto_a1
    invoke-virtual {v11, v14}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v15

    const/16 v16, 0x1

    const-string v13, "netease_explicit_v4"

    .line 140
    invoke-interface {v5, v13, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 139
    invoke-static {v9, v15, v13, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/OemNeteaseMembership;->include(ZZIZ)Z

    move-result v8

    .line 141
    if-eqz v8, :cond_b6

    invoke-virtual {v11, v14}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_b6
    if-eqz v9, :cond_bd

    if-nez v8, :cond_bd

    invoke-virtual {v11, v14}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 144
    :cond_bd
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v11}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_c6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_d6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_c6

    .line 145
    :cond_d6
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-virtual {v8}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v3, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v2, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_ec

    .line 136
    :cond_ea
    const/16 v16, 0x1

    .line 147
    :goto_ec
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_122

    .line 148
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v11}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_ff
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_10f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_ff

    .line 149
    :cond_10f
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 151
    :cond_122
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseSource8(Ljava/lang/Object;)I

    move-result v2

    .line 152
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v3

    .line 153
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_12e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_142

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v8

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_12e

    .line 154
    :cond_142
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 155
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;
    :try_end_14d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_8e .. :try_end_14d} :catch_2f4

    .line 156
    const-string v13, "getMediaSource"

    if-eqz v8, :cond_1ae

    :try_start_151
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_155
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1ae

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_198

    .line 157
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    move-object/from16 v20, v8

    new-array v8, v6, [Ljava/lang/Object;

    invoke-static {v12, v13, v7, v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v6

    .line 158
    if-eqz v6, :cond_193

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    const-string v7, "getSourceName"

    move/from16 v21, v9

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    move-object/from16 v22, v10

    new-array v10, v8, [Ljava/lang/Object;

    invoke-static {v12, v7, v9, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a2

    :cond_193
    move/from16 v21, v9

    move-object/from16 v22, v10

    goto :goto_1a2

    .line 156
    :cond_198
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    :goto_1a2
    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    move/from16 v9, v21

    move-object/from16 v10, v22

    const/4 v12, 0x0

    goto :goto_155

    :cond_1ae
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v22, v10

    .line 160
    if-eqz v20, :cond_1fa

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1be
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1fa

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_1e9

    const/4 v8, 0x0

    new-array v7, v8, [Ljava/lang/Class;

    new-array v9, v8, [Ljava/lang/Object;

    invoke-static {v6, v13, v7, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v8

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move/from16 v9, v21

    move-object/from16 v10, v22

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_1f1

    :cond_1e9
    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move/from16 v9, v21

    move-object/from16 v10, v22

    :goto_1f1
    move-object/from16 v18, v6

    move-object/from16 v19, v7

    move/from16 v21, v9

    move-object/from16 v22, v10

    goto :goto_1be

    :cond_1fa
    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move/from16 v9, v21

    move-object/from16 v10, v22

    .line 161
    invoke-virtual {v11}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_206
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_21a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v8

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_206

    .line 162
    :cond_21a
    invoke-virtual {v10}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_21e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_232

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v8

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_21e

    .line 163
    :cond_232
    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    const-string v10, "selected_key"

    const-string v11, ""

    invoke-interface {v8, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 164
    invoke-virtual {v6, v8}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_250

    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v10, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v6}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    move-object v6, v10

    .line 165
    :cond_250
    const-string v8, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean"

    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v11, v10, v17

    const-class v11, Ljava/lang/String;

    aput-object v11, v10, v16

    invoke-virtual {v8, v10}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v8

    .line 166
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_270
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_29f

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v13

    iget v15, v13, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v5, v12}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_291

    invoke-virtual {v5, v12}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    goto :goto_293

    :cond_291
    iget-object v12, v13, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    :goto_293
    filled-new-array {v15, v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_270

    .line 168
    :cond_29f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v5

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2b0

    const/16 v5, 0x35

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 169
    :cond_2b0
    invoke-static {v0, v1, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v7, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->save(Landroid/content/Context;Ljava/lang/Iterable;)V

    .line 170
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->size()I

    move-result v19

    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->size()I

    move-result v20

    invoke-static {v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v21

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    move/from16 v18, v1

    invoke-static/range {v15 .. v21}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    .line 171
    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2da

    const/4 v1, 0x0

    goto :goto_2e8

    :cond_2da
    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    :goto_2e8
    invoke-static {v0, v4, v1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryChanged(Ljava/lang/Object;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V

    .line 172
    invoke-virtual {v6, v14}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v9, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseDirectory(ZIZ)V
    :try_end_2f2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_151 .. :try_end_2f2} :catch_2f4

    .line 173
    nop

    .line 174
    return-void

    .line 173
    :catch_2f4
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

    .line 33
    const-string v0, "hasNetEaseSource"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;
    .registers 6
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

    .line 195
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->declared(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 196
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "ordered_keys"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 197
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_30

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    .line 198
    :cond_30
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    return-object v1
.end method

.method static persist(Ljava/lang/Object;II)V
    .registers 11

    .line 223
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 224
    const/4 v0, 0x1

    if-eq p2, v0, :cond_12

    const/4 v1, 0x2

    if-ne p2, v1, :cond_a

    goto :goto_12

    .line 225
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Selection persistence requires a committed origin"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 227
    :cond_12
    :goto_12
    :try_start_12
    const-string v1, "mContext"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v2

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    .line 228
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    .line 229
    if-eqz p1, :cond_3a

    if-eqz v3, :cond_3e

    iget-object v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3e

    iget-object v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3e

    :cond_3a
    if-nez p1, :cond_53

    if-eq p2, v0, :cond_53

    .line 231
    :cond_3e
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    invoke-static {v2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v6

    const/4 v0, 0x3

    const/16 v1, 0x9

    move v3, p1

    move v2, p1

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    return-void

    .line 233
    :cond_53
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 234
    if-eqz v3, :cond_5f

    iget-object v5, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_5f
    invoke-virtual {v4, v2}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 235
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_6b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6b

    .line 236
    :cond_7b
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    if-eqz v3, :cond_93

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_93

    iget-object v6, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v6

    iget-object v7, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 237
    :cond_93
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v6, "ordered_keys"

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "selected_key"

    if-nez v3, :cond_ac

    const-string v3, ""

    goto :goto_ae

    :cond_ac
    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    :goto_ae
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "selected_identity_v1"

    .line 238
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 239
    if-ne p2, v0, :cond_c3

    const/4 p2, 0x7

    goto :goto_c5

    :cond_c3
    const/16 p2, 0x8

    :goto_c5
    move v1, p2

    .line 240
    move-object p2, v4

    invoke-virtual {p2}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    invoke-static {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v6

    .line 239
    const/4 v0, 0x3

    move v3, p1

    move v2, p1

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V
    :try_end_d9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_d9} :catch_db

    .line 241
    nop

    .line 242
    return-void

    .line 241
    :catch_db
    move-exception v0

    move-object p0, v0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static pinSelectionIdentity(Landroid/content/Context;)V
    .registers 11

    .line 205
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "selected_key"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 206
    const-string v2, "app:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8b

    const-string v3, "selected_identity_v1"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1e

    goto/16 :goto_8b

    .line 207
    :cond_1e
    const-string v4, "managed_apps_v2"

    const-string v5, "[]"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 208
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2c
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_6a

    .line 209
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_67

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "package"

    invoke-virtual {v7, v9, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_56

    goto :goto_67

    .line 210
    :cond_56
    const-string v8, "signer"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 211
    if-eqz v5, :cond_66

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_66

    move-object v5, v1

    goto :goto_6a

    :cond_66
    move-object v5, v7

    .line 208
    :cond_67
    :goto_67
    add-int/lit8 v6, v6, 0x1

    goto :goto_2c

    .line 213
    :cond_6a
    :goto_6a
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v5, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v1, v5

    :goto_7b
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 214
    return-void

    .line 206
    :cond_8b
    :goto_8b
    return-void
.end method

.method static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 32
    const-string v0, "music_sources_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static refreshView(Ljava/lang/Object;)V
    .registers 9

    .line 281
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 283
    :cond_b
    :try_start_b
    const-string v0, "soundIconViewAdapter"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_14

    return-void

    .line 284
    :cond_14
    const-string v0, "isIconExp"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 285
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 286
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 287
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

    .line 288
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

    .line 289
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

    .line 290
    nop

    .line 291
    return-void

    .line 290
    :catch_73
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 253
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    .line 254
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 255
    if-nez p2, :cond_10

    const/4 p2, 0x0

    goto :goto_12

    :cond_10
    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_12
    move v2, p2

    invoke-virtual {p1}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    invoke-static {p1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v6

    const/4 v0, 0x2

    move v1, p3

    move v3, p4

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    .line 256
    return v3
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

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 45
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

    .line 46
    move v2, v4

    :goto_20
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_68

    .line 47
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

    .line 49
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

    .line 46
    :cond_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 51
    :cond_68
    return-object v0

    .line 52
    :catch_69
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static restoredId(Ljava/lang/Object;I)I
    .registers 9

    .line 260
    const-string v0, "selected_key"

    const-string v1, ""

    :try_start_4
    const-string v2, "mContext"

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->pinSelectionIdentity(Landroid/content/Context;)V

    .line 261
    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 262
    invoke-interface {v3, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_82

    .line 263
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2a

    const/4 p1, 0x2

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 264
    :cond_2a
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->declared(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    .line 265
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "selected_identity_v1"

    const-string v1, "[]"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 266
    const/4 p1, 0x6

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 268
    :cond_4d
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 269
    const/4 v0, 0x4

    if-nez p1, :cond_59

    invoke-static {p0, v2, v4, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 270
    :cond_59
    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->selectionIdentity(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    if-nez v1, :cond_65

    const/4 p1, 0x5

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 271
    :cond_65
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    if-eqz v1, :cond_7d

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v2, p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v1

    if-eqz v1, :cond_7d

    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/4 v0, 0x3

    invoke-static {p0, v2, v4, v0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 272
    :cond_7d
    invoke-static {p0, v2, v4, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 274
    :cond_82
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 275
    const/4 v3, 0x1

    if-eqz v0, :cond_9e

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v4

    if-eqz v4, :cond_9e

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v2, v0, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->available(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-static {p0, v2, v1, v3, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 276
    :cond_9e
    const-string p1, "iconList"

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 277
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ad

    :goto_ac
    goto :goto_c2

    :cond_ad
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "getMediaSource"

    new-array v4, v6, [Ljava/lang/Class;

    new-array v5, v6, [Ljava/lang/Object;

    invoke-static {p1, v0, v4, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_ac

    :goto_c2
    invoke-static {p0, v2, v1, v3, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0
    :try_end_c6
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_c6} :catch_c7

    return p0

    .line 278
    :catch_c7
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

    .line 178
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

.method private static selectionIdentity(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z
    .registers 6

    .line 216
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 217
    :cond_8
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "selected_identity_v1"

    const-string v2, "[]"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 218
    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    .line 219
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    goto :goto_3b

    :cond_3a
    move v1, v2

    .line 218
    :goto_3b
    return v1
.end method

.method static set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 28
    return-void
.end method

.method private static suspended(Ljava/lang/Iterable;Ljava/util/Set;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 201
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1a
    return v0
.end method
