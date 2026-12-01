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

    .line 67
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 68
    if-nez p0, :cond_8

    return-object v0

    .line 69
    :cond_8
    const-string v1, "iconList"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 70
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

    .line 71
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

    .line 72
    if-eqz v1, :cond_3e

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_3e
    goto :goto_16

    .line 74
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

    .line 169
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

    .line 170
    :cond_22
    return-void
.end method

.method static array(Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 2

    .line 34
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

    .line 48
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

    .line 237
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2d

    .line 238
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

    .line 239
    goto :goto_26

    :catch_1f
    move-exception v0

    const v0, 0x1080093

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 240
    :goto_26
    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    return p0

    .line 237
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

    .line 243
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

    .line 174
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 175
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "oem_members_v3"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 176
    const/4 v2, 0x0

    move v4, v2

    :goto_17
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_35

    .line 177
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v5

    .line 178
    if-eqz v5, :cond_32

    invoke-virtual {v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-nez v6, :cond_32

    iget-object v5, v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 176
    :cond_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 180
    :cond_35
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "managed_apps_v2"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 181
    nop

    :goto_44
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_78

    .line 182
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_51

    goto :goto_75

    .line 183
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

    .line 181
    :cond_75
    :goto_75
    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    .line 185
    :cond_78
    return-object v0
.end method

.method public static externalName(I)Ljava/lang/String;
    .registers 2

    .line 244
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

    .line 77
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_a
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    .line 78
    :catch_b
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static legacyJson(Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    .line 287
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 289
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

    .line 290
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-eqz v4, :cond_33

    goto :goto_b

    .line 291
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

    .line 292
    :cond_50
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_54
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_5 .. :try_end_54} :catch_55
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_54} :catch_55

    return-object p0

    .line 293
    :catch_55
    move-exception p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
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

    .line 51
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 52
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

    .line 53
    const/4 v4, 0x0

    :goto_1b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_76

    .line 54
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_28

    goto :goto_73

    .line 55
    :cond_28
    const-string v6, "package"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery;->restore(Landroid/content/Context;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Found;

    move-result-object v8

    .line 57
    if-nez v8, :cond_3a

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_73

    .line 58
    :cond_3a
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    .line 59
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

    .line 60
    :cond_52
    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_62

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_73

    .line 61
    :cond_62
    invoke-virtual {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v6

    if-eqz v6, :cond_73

    iget-object v6, v9, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_73

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 53
    :cond_73
    :goto_73
    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    .line 63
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

    .line 64
    :cond_93
    return-object v0
.end method

.method static membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V
    .registers 14

    .line 81
    const-string v0, "managed_apps_v2"

    const-string v1, "oem_members_v3"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    return-void

    .line 83
    :cond_12
    :try_start_12
    const-string v2, "mContext"

    invoke-static {p0, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    .line 84
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v3

    .line 85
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

    .line 86
    :cond_33
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4
    :try_end_37
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_37} :catch_167
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_37} :catch_167

    const-string v5, "[]"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v4, :cond_d9

    .line 87
    :try_start_3d
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 88
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-interface {v4, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 89
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 90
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

    .line 91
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

    .line 92
    if-eqz p2, :cond_92

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_97

    :cond_92
    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 93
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

    .line 94
    :cond_b0
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 95
    iget p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, 0x8

    if-ne p1, v1, :cond_cf

    const-string p1, "netease_explicit_v4"

    if-eqz p2, :cond_cb

    goto :goto_cc

    :cond_cb
    const/4 v7, -0x1

    :goto_cc
    invoke-interface {v0, p1, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 96
    :cond_cf
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 97
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->merge(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->refreshView(Ljava/lang/Object;)V

    return-void

    .line 99
    :cond_d9
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 100
    nop

    .line 101
    move v4, v6

    :goto_ec
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5
    :try_end_f0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_3d .. :try_end_f0} :catch_167
    .catch Lorg/json/JSONException; {:try_start_3d .. :try_end_f0} :catch_167

    const-string v8, "signer"

    const-string v9, "package"

    if-ge v6, v5, :cond_126

    :try_start_f6
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_fd

    goto :goto_123

    .line 102
    :cond_fd
    iget-object v10, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_120

    if-eqz p2, :cond_123

    if-nez v4, :cond_123

    iget-object v9, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    const-string v10, ""

    invoke-virtual {v5, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_123

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move v4, v7

    goto :goto_123

    .line 103
    :cond_120
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 101
    :cond_123
    :goto_123
    add-int/lit8 v6, v6, 0x1

    goto :goto_ec

    .line 105
    :cond_126
    if-eqz p2, :cond_14c

    if-nez v4, :cond_14c

    .line 106
    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object p2

    iget-boolean p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->installed:Z

    if-nez p2, :cond_133

    return-void

    .line 107
    :cond_133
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

    .line 109
    :cond_14c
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
    :try_end_165
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_f6 .. :try_end_165} :catch_167
    .catch Lorg/json/JSONException; {:try_start_f6 .. :try_end_165} :catch_167

    .line 110
    nop

    .line 111
    return-void

    .line 110
    :catch_167
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static merge(Ljava/lang/Object;)V
    .registers 24

    .line 113
    move-object/from16 v0, p0

    const-string v1, "iconList"

    const-string v2, "netease_enabled_v4"

    const-string v3, "oem:netease"

    const-string v4, "oem_members_v3"

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 114
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 115
    invoke-static {v0, v5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18

    return-void

    .line 117
    :cond_18
    :try_start_18
    const-string v6, "mContext"

    invoke-static {v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Landroid/content/Context;

    if-nez v8, :cond_24

    return-void

    .line 118
    :cond_24
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->pinSelectionIdentity(Landroid/content/Context;)V

    .line 119
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->netease(Ljava/lang/Object;)Z

    move-result v10

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->members(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v11

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    .line 120
    new-instance v12, Ljava/util/LinkedHashSet;

    invoke-direct {v12}, Ljava/util/LinkedHashSet;-><init>()V

    .line 121
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    const/4 v13, 0x0

    if-eqz v6, :cond_63

    .line 122
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    const-string v9, "[]"

    invoke-interface {v6, v4, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 123
    move v9, v13

    :goto_53
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v9, v14, :cond_87

    invoke-virtual {v6, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_53

    .line 124
    :cond_63
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_87

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 125
    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v14

    if-eqz v14, :cond_86

    invoke-virtual {v14}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v14

    if-nez v14, :cond_86

    invoke-virtual {v12, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_86
    goto :goto_6b

    .line 124
    :cond_87
    nop

    .line 130
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 131
    invoke-interface {v6, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9a

    invoke-interface {v6, v2, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_9a

    const/4 v9, 0x1

    goto :goto_9b

    :cond_9a
    move v9, v13

    .line 132
    :goto_9b
    invoke-virtual {v12, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v15

    const/16 v16, 0x1

    const-string v14, "netease_explicit_v4"

    .line 133
    invoke-interface {v6, v14, v13}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 132
    invoke-static {v10, v15, v14, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/OemNeteaseMembership;->include(ZZIZ)Z

    move-result v9

    .line 134
    if-eqz v9, :cond_b0

    invoke-virtual {v12, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 136
    :cond_b0
    if-eqz v10, :cond_b7

    if-nez v9, :cond_b7

    invoke-virtual {v12, v3}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 137
    :cond_b7
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v12}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_c0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_d0

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v9, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_c0

    .line 138
    :cond_d0
    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-virtual {v9}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v4, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v2, v10}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 140
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_119

    .line 141
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v12}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_f6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_106

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_f6

    .line 142
    :cond_106
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    :cond_119
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseSource8(Ljava/lang/Object;)I

    move-result v2

    .line 145
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v4

    .line 146
    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_125
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_139

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    invoke-static/range {v7 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_125

    .line 147
    :cond_139
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 148
    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;
    :try_end_144
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_18 .. :try_end_144} :catch_2e7

    .line 149
    const-string v14, "getMediaSource"

    if-eqz v9, :cond_1a5

    :try_start_148
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_14c
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1a5

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_18f

    .line 150
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    const/4 v7, 0x0

    new-array v8, v7, [Ljava/lang/Class;

    move-object/from16 v20, v9

    new-array v9, v7, [Ljava/lang/Object;

    invoke-static {v13, v14, v8, v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v7

    .line 151
    if-eqz v7, :cond_18a

    iget-object v7, v7, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    const-string v8, "getSourceName"

    move/from16 v21, v10

    const/4 v9, 0x0

    new-array v10, v9, [Ljava/lang/Class;

    move-object/from16 v22, v11

    new-array v11, v9, [Ljava/lang/Object;

    invoke-static {v13, v8, v10, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_199

    :cond_18a
    move/from16 v21, v10

    move-object/from16 v22, v11

    goto :goto_199

    .line 149
    :cond_18f
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v10

    move-object/from16 v22, v11

    :goto_199
    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move-object/from16 v9, v20

    move/from16 v10, v21

    move-object/from16 v11, v22

    const/4 v13, 0x0

    goto :goto_14c

    :cond_1a5
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    move/from16 v21, v10

    move-object/from16 v22, v11

    .line 153
    if-eqz v20, :cond_1f1

    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1b5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1f1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1e0

    const/4 v9, 0x0

    new-array v8, v9, [Ljava/lang/Class;

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v7, v14, v8, v10}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move/from16 v10, v21

    move-object/from16 v11, v22

    invoke-static/range {v7 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_1e8

    :cond_1e0
    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move/from16 v10, v21

    move-object/from16 v11, v22

    :goto_1e8
    move-object/from16 v18, v7

    move-object/from16 v19, v8

    move/from16 v21, v10

    move-object/from16 v22, v11

    goto :goto_1b5

    :cond_1f1
    move-object/from16 v7, v18

    move-object/from16 v8, v19

    move/from16 v10, v21

    move-object/from16 v11, v22

    .line 154
    invoke-virtual {v12}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1fd
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_211

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    invoke-static/range {v7 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_1fd

    .line 155
    :cond_211
    invoke-virtual {v11}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_215
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_229

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v9

    invoke-static/range {v7 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->add(Ljava/util/LinkedHashSet;Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;ZLjava/util/LinkedHashSet;Ljava/util/LinkedHashSet;)V

    goto :goto_215

    .line 156
    :cond_229
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    const-string v11, "selected_key"

    const-string v12, ""

    invoke-interface {v9, v11, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 157
    invoke-virtual {v7, v9}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_247

    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v11, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v11, v7}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    move-object v7, v11

    .line 158
    :cond_247
    const-string v9, "com.hozonauto.netahome.dockcard.media.voiceanim.SoundIconBean"

    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Class;

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v12, v11, v17

    const-class v12, Ljava/lang/String;

    aput-object v12, v11, v16

    invoke-virtual {v9, v11}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v9

    .line 159
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 160
    invoke-virtual {v7}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_267
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_296

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v14

    iget v15, v14, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v6, v13}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_288

    invoke-virtual {v6, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    goto :goto_28a

    :cond_288
    iget-object v13, v14, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->label:Ljava/lang/String;

    :goto_28a
    filled-new-array {v15, v13}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v9, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_267

    .line 161
    :cond_296
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v6

    iget-object v6, v6, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2a7

    const/16 v6, 0x35

    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    .line 162
    :cond_2a7
    invoke-static {v0, v1, v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->set(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v8, v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->save(Landroid/content/Context;Ljava/lang/Iterable;)V

    .line 163
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v14, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->size()I

    move-result v15

    invoke-virtual {v7}, Ljava/util/LinkedHashSet;->size()I

    move-result v16

    invoke-static {v4, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v17

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v11 .. v17}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V

    .line 164
    invoke-virtual {v7}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2cd

    const/4 v1, 0x0

    goto :goto_2db

    :cond_2cd
    invoke-virtual {v7}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v1

    :goto_2db
    invoke-static {v0, v5, v1, v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryChanged(Ljava/lang/Object;Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Ljava/util/Set;)V

    .line 165
    invoke-virtual {v7, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v10, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseDirectory(ZIZ)V
    :try_end_2e5
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_148 .. :try_end_2e5} :catch_2e7

    .line 166
    nop

    .line 167
    return-void

    .line 166
    :catch_2e7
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

    .line 188
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->declared(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object v0

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 189
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "ordered_keys"

    const-string v3, "[]"

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 190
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

    .line 191
    :cond_30
    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    return-object v1
.end method

.method static persist(Ljava/lang/Object;II)V
    .registers 11

    .line 216
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 217
    const/4 v0, 0x1

    if-eq p2, v0, :cond_12

    const/4 v1, 0x2

    if-ne p2, v1, :cond_a

    goto :goto_12

    .line 218
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Selection persistence requires a committed origin"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 220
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

    .line 221
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v3

    .line 222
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

    .line 224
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

    .line 226
    :cond_53
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 227
    if-eqz v3, :cond_5f

    iget-object v5, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_5f
    invoke-virtual {v4, v2}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 228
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

    .line 229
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

    .line 230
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

    .line 231
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 232
    if-ne p2, v0, :cond_c3

    const/4 p2, 0x7

    goto :goto_c5

    :cond_c3
    const/16 p2, 0x8

    :goto_c5
    move v1, p2

    .line 233
    move-object p2, v4

    invoke-virtual {p2}, Ljava/util/LinkedHashSet;->size()I

    move-result v4

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v5

    invoke-static {p2, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->suspended(Ljava/lang/Iterable;Ljava/util/Set;)I

    move-result v6

    .line 232
    const/4 v0, 0x3

    move v3, p1

    move v2, p1

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/netahome/dockcard/media/sources/FollowDiagnostics;->intent(IIIIIII)V
    :try_end_d9
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_12 .. :try_end_d9} :catch_db

    .line 234
    nop

    .line 235
    return-void

    .line 234
    :catch_db
    move-exception v0

    move-object p0, v0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static pinSelectionIdentity(Landroid/content/Context;)V
    .registers 11

    .line 198
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "selected_key"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 199
    const-string v2, "app:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8b

    const-string v3, "selected_identity_v1"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1e

    goto/16 :goto_8b

    .line 200
    :cond_1e
    const-string v4, "managed_apps_v2"

    const-string v5, "[]"

    invoke-interface {p0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 201
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2c
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_6a

    .line 202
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

    .line 203
    :cond_56
    const-string v8, "signer"

    invoke-virtual {v7, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 204
    if-eqz v5, :cond_66

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_66

    move-object v5, v1

    goto :goto_6a

    :cond_66
    move-object v5, v7

    .line 201
    :cond_67
    :goto_67
    add-int/lit8 v6, v6, 0x1

    goto :goto_2c

    .line 206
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

    .line 207
    return-void

    .line 199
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

    .line 274
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureHelperLease(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->directoryCurrent(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 276
    :cond_b
    :try_start_b
    const-string v0, "soundIconViewAdapter"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_14

    return-void

    .line 277
    :cond_14
    const-string v0, "isIconExp"

    invoke-static {p0, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 278
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object v1

    iget v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    .line 279
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v2

    .line 280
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

    .line 281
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

    .line 282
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

    .line 283
    nop

    .line 284
    return-void

    .line 283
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

    .line 246
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->orderedIntent(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->actual(Ljava/lang/Object;)Ljava/util/LinkedHashSet;

    move-result-object p0

    .line 247
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 248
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

    .line 249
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

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 38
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

    .line 39
    move v2, v4

    :goto_20
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_68

    .line 40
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

    .line 42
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

    .line 39
    :cond_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 44
    :cond_68
    return-object v0

    .line 45
    :catch_69
    move-exception p0

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static restoredId(Ljava/lang/Object;I)I
    .registers 9

    .line 253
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

    .line 254
    invoke-interface {v3, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 255
    invoke-interface {v3, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_82

    .line 256
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2a

    const/4 p1, 0x2

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 257
    :cond_2a
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->declared(Landroid/content/Context;)Ljava/util/LinkedHashSet;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4d

    .line 258
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "selected_identity_v1"

    const-string v1, "[]"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 259
    const/4 p1, 0x6

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 261
    :cond_4d
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p1

    .line 262
    const/4 v0, 0x4

    if-nez p1, :cond_59

    invoke-static {p0, v2, v4, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 263
    :cond_59
    invoke-static {v2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->selectionIdentity(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    if-nez v1, :cond_65

    const/4 p1, 0x5

    invoke-static {p0, v2, v4, p1, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 264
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

    .line 265
    :cond_7d
    invoke-static {p0, v2, v4, v0, v6}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->resolved(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/String;II)I

    move-result p0

    return p0

    .line 267
    :cond_82
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 268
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

    .line 269
    :cond_9e
    const-string p1, "iconList"

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 270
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

    .line 271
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

    .line 171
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

    .line 209
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 210
    :cond_8
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "selected_identity_v1"

    const-string v2, "[]"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->array(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 211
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

    .line 212
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    goto :goto_3b

    :cond_3a
    move v1, v2

    .line 211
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

    .line 194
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
