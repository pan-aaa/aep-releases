.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;
.super Ljava/lang/Object;
.source "SourceCapabilities.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;
    }
.end annotation


# static fields
.field private static final FACTS:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 10
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V
    .registers 6

    .line 45
    and-long/2addr p1, p3

    const-wide/16 p3, 0x0

    cmp-long p1, p1, p3

    if-eqz p1, :cond_16

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-eqz p1, :cond_13

    const p1, 0xff0f

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_13
    invoke-virtual {p0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    :cond_16
    return-void
.end method

.method public static declared-synchronized begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 4

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 19
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_47

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    .line 20
    :cond_b
    :try_start_b
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    const/16 v2, 0x40

    if-lt v1, v2, :cond_32

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    :cond_32
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    const-string v2, "\u8fde\u63a5\u4e2d"

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v2, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_45
    .catchall {:try_start_b .. :try_end_45} :catchall_47

    .line 23
    monitor-exit v0

    return-void

    .line 18
    :catchall_47
    move-exception p0

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p0
.end method

.method static declared-synchronized cardHint(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 4

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 61
    :try_start_3
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    .line 62
    if-nez p0, :cond_12

    const-string p0, "\u6b4c\u8bcd\uff1a\u5f85\u8fde\u63a5\u9a8c\u8bc1"

    goto :goto_27

    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b4c\u8bcd"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_29

    :goto_27
    monitor-exit v0

    return-object p0

    .line 60
    :catchall_29
    move-exception p0

    :try_start_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p0
.end method

.method static declared-synchronized connected(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;)V
    .registers 14

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v1

    .line 29
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_79

    if-nez p0, :cond_b

    monitor-exit v1

    return-void

    .line 30
    :cond_b
    :try_start_b
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    .line 31
    if-nez p3, :cond_12

    const-wide/16 v2, 0x0

    goto :goto_16

    :cond_12
    invoke-virtual {p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v2

    :goto_16
    move-wide v5, v2

    .line 32
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    const-string v9, "\u64ad\u653e"

    const-wide/16 v7, 0x4

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 34
    const-string v9, "\u6682\u505c"

    const-wide/16 v7, 0x2

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 35
    const-string v9, "\u4e0a\u4e00\u9996"

    const-wide/16 v7, 0x10

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 36
    const-string v9, "\u4e0b\u4e00\u9996"

    const-wide/16 v7, 0x20

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 37
    const-string v9, "\u8fdb\u5ea6"

    const-wide/16 v7, 0x100

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 38
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_48

    const-string p1, "\u672a\u516c\u5e03\u53ef\u7528\u64cd\u4f5c"

    goto :goto_5b

    :cond_48
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u516c\u5f00\u80fd\u529b\uff1a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_5b
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    .line 40
    if-eqz p2, :cond_71

    const-string p1, "android.media.metadata.LYRIC"

    invoke-virtual {p2, p1}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6f

    const-string p1, "android.media.metadata.LYRICS"

    .line 41
    invoke-virtual {p2, p1}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_71

    :cond_6f
    const/4 p1, 0x1

    goto :goto_72

    :cond_71
    const/4 p1, 0x0

    :goto_72
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->nativeField:Z

    .line 42
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_77
    .catchall {:try_start_b .. :try_end_77} :catchall_79

    .line 43
    monitor-exit v1

    return-void

    .line 28
    :catchall_79
    move-exception v0

    move-object p0, v0

    :try_start_7b
    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_79

    throw p0
.end method

.method public static declared-synchronized describe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 7

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 65
    :try_start_3
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-nez v1, :cond_d

    const-string p0, "\u542f\u52a8\uff0f\u5a92\u4f53\uff0f\u63a7\u5236\uff0f\u6b4c\u8bcd\uff1a\u6cbf\u7528\u539f\u5382\u97f3\u6e90\u80fd\u529b"
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_92

    monitor-exit v0

    return-object p0

    .line 66
    :cond_d
    :try_start_d
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v1

    .line 67
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    .line 68
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    invoke-static {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object p0

    .line 69
    if-nez p0, :cond_25

    const/4 p1, 0x1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 70
    :goto_26
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u542f\u52a8\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->launchable:Z

    if-eqz v4, :cond_38

    const-string v1, "\u5165\u53e3\u53ef\u7528"

    goto :goto_3a

    :cond_38
    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->reason:Ljava/lang/String;

    :goto_3a
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\u5a92\u4f53\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 71
    if-nez p1, :cond_47

    :goto_46
    goto :goto_4f

    :cond_47
    if-nez v2, :cond_4c

    const-string p0, "\u5f85\u9009\u62e9\u9a8c\u8bc1"

    goto :goto_46

    :cond_4c
    iget-object p0, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    goto :goto_46

    :goto_4f
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n\u63a7\u5236\uff1a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 72
    if-eqz p1, :cond_61

    if-nez v2, :cond_5e

    goto :goto_61

    :cond_5e
    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    goto :goto_63

    :cond_61
    :goto_61
    const-string v1, "\u5f85\u8fde\u63a5\u9a8c\u8bc1"

    :goto_63
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n\u6b4c\u8bcd\uff1a"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 73
    if-eqz p1, :cond_75

    if-nez v2, :cond_72

    goto :goto_75

    :cond_72
    iget-object v1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    goto :goto_77

    :cond_75
    :goto_75
    const-string v1, "\u7ecf\u9a8c\u5339\u914d\u5f85\u9a8c\u8bc1\uff0c\u672a\u58f0\u660e\u539f\u751f\u4f9b\u8bcd"

    :goto_77
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 74
    if-eqz p1, :cond_86

    if-eqz v2, :cond_86

    iget-boolean p1, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->nativeField:Z

    if-eqz p1, :cond_86

    const-string p1, "\uff1b\u6709\u6574\u8bcd\u5b57\u6bb5\uff0c\u6e90\u7aef\u8eab\u4efd\u672a\u6838\u5bf9"

    goto :goto_88

    :cond_86
    const-string p1, ""

    :goto_88
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_90
    .catchall {:try_start_d .. :try_end_90} :catchall_92

    .line 70
    monitor-exit v0

    return-object p0

    .line 64
    :catchall_92
    move-exception p0

    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_92

    throw p0
.end method

.method private static facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;
    .registers 4

    .line 25
    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object v1, v0

    goto :goto_f

    :cond_5
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    .line 26
    :goto_f
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v2

    if-eqz v2, :cond_1c

    if-eqz v1, :cond_1c

    iget-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->stamp:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne v2, p0, :cond_1c

    move-object v0, v1

    :cond_1c
    return-object v0
.end method

.method static declared-synchronized failed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    .registers 3

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 48
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_1d

    if-nez p0, :cond_b

    monitor-exit v0

    return-void

    .line 49
    :cond_b
    :try_start_b
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    const-string p1, "\u8fde\u63a5\u4e0d\u53ef\u7528"

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    const-string p1, "\u7ecf\u9a8c\u5339\u914d\uff1a\u5f85\u5a92\u4f53\u8fde\u63a5"

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    .line 50
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->nativeField:Z

    .line 51
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_1d

    .line 52
    monitor-exit v0

    return-void

    .line 47
    :catchall_1d
    move-exception p0

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method public static declared-synchronized lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    .registers 5

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 54
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0

    .line 55
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7ecf\u9a8c\u5339\u914d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    if-eqz p0, :cond_29

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    .line 57
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshExternalStatus()V
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_2b

    .line 59
    :cond_29
    monitor-exit v0

    return-void

    .line 53
    :catchall_2b
    move-exception p0

    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p0
.end method
