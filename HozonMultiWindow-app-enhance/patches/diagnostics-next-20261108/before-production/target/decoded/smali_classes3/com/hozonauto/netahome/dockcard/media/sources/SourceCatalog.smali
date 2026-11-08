.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;
.super Ljava/lang/Object;
.source "SourceCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    }
.end annotation


# static fields
.field private static volatile ENTRIES:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            ">;"
        }
    .end annotation
.end field

.field public static final FHL_UI:I = -0x3ea

.field public static final LUNA_UI:I = -0x3e9

.field private static nextHandle:I


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 22
    const/16 v0, -0x7d0

    sput v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->nextHandle:I

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 25
    const-string v1, "bluetooth"

    const-string v2, "\u84dd\u7259\u97f3\u4e50"

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "usb"

    const-string v2, "USB\u97f3\u4e50"

    const/4 v3, 0x2

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string v1, "fm"

    const-string v2, "FM"

    const/4 v3, 0x3

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "mini"

    const-string v2, "\u5c0f\u7a0b\u5e8f"

    const/4 v3, 0x4

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v1, "qq"

    const-string v2, "QQ\u97f3\u4e50"

    const/4 v3, 0x5

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "ximalaya"

    const-string v2, "\u559c\u9a6c\u62c9\u96c5"

    const/4 v3, 0x6

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    .line 28
    const-string v1, "vohico"

    const-string v2, "\u706b\u5c71\u8f66\u5a31"

    const/4 v3, 0x7

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "netease"

    const-string v2, "\u7f51\u6613\u4e91\u97f3\u4e50"

    const/16 v3, 0x8

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    .line 29
    const-string v1, "bilibili"

    const-string v2, "\u54d4\u54e9\u54d4\u54e9"

    const/16 v3, 0x9

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    const-string v1, "yunting"

    const-string v2, "\u4e91\u542c"

    const/16 v3, 0xa

    invoke-static {v0, v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V

    .line 30
    new-instance v4, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    const-string v10, "com.luna.player.impl.playerservice.MediaBrowserPlayerService"

    const-string v11, "0456117a562ec5251548638f3acfdcde89ab352fd0446ba188294f72a9b4d72a"

    const-string v5, "app:com.luna.music.car"

    const-string v6, "\u6c7d\u6c34\u97f3\u4e50"

    const/16 v7, -0x3e9

    const/4 v8, 0x0

    const-string v9, "com.luna.music.car"

    invoke-direct/range {v4 .. v11}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    new-instance v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    const-string v11, "com.fenghuolun.audio.player.service.MusicMediaService"

    const-string v12, "4bfcd17697aa2325a65270e609520fa7b1976e748c7433a47cf307cbeb8d042c"

    const-string v6, "app:com.fenghuolun.audio.player"

    const-string v7, "\u98ce\u706b\u8f6e"

    const/16 v8, -0x3ea

    const/4 v9, 0x0

    const-string v10, "com.fenghuolun.audio.player"

    invoke-direct/range {v5 .. v12}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    .line 37
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static byKey(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 4

    .line 67
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 4

    .line 55
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    .line 57
    :cond_23
    const-string v0, "com.tencent.qqmusiccar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 p0, 0x5

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    return-object p0

    .line 58
    :cond_31
    const-string v0, "com.netease.cloudmusic.iot"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    const/16 p0, 0x8

    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p0

    return-object p0

    .line 59
    :cond_40
    const/4 p0, 0x0

    return-object p0
.end method

.method public static byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 4

    .line 66
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    if-ne v2, p0, :cond_6

    return-object v1

    :cond_17
    const/4 p0, 0x0

    return-object p0
.end method

.method public static entries()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            ">;"
        }
    .end annotation

    .line 68
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    return-object v0
.end method

.method public static isOem(I)Z
    .registers 3

    .line 65
    const/4 v0, 0x1

    if-lt p0, v0, :cond_8

    const/16 v1, 0xa

    if-gt p0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static oem(Ljava/util/List;ILjava/lang/String;Ljava/lang/String;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 63
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "oem:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, ""

    const-string v7, ""

    const-string v5, ""

    move v4, p1

    move v3, p1

    move-object v2, p3

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    return-void
.end method

.method static register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;
    .registers 14

    .line 40
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    .line 41
    if-eqz p0, :cond_88

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_88

    .line 42
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byPackage(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object v0

    .line 43
    if-eqz v0, :cond_50

    .line 44
    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result p3

    if-eqz p3, :cond_4f

    iget p3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/16 v1, -0x7d0

    if-gt p3, v1, :cond_4f

    iget-object p3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->browserClass:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4f

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_4f

    .line 45
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    iget v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    const/4 v5, 0x0

    iget-object v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->signerSha256:Ljava/lang/String;

    move-object v6, p0

    move-object v3, p1

    move-object v7, p2

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    new-instance p0, Ljava/util/ArrayList;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    return-object v1

    .line 48
    :cond_4f
    return-object v0

    .line 50
    :cond_50
    move-object v6, p0

    move-object v3, p1

    move-object v7, p2

    new-instance v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "app:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget v5, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->nextHandle:I

    add-int/lit8 p1, v5, -0x1

    sput p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->nextHandle:I

    move-object v8, v7

    move-object v7, v6

    const/4 v6, 0x0

    move-object v9, p3

    move-object v4, v3

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    new-instance p0, Ljava/util/ArrayList;

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->ENTRIES:Ljava/util/List;

    return-object v2

    .line 41
    :cond_88
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty package"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
