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

.field private static nextHealthGeneration:J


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

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()J
    .registers 2

    .line 9
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->nextHealthGeneration:J

    return-wide v0
.end method

.method static synthetic access$004()J
    .registers 4

    .line 9
    sget-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->nextHealthGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->nextHealthGeneration:J

    return-wide v0
.end method

.method private static add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V
    .registers 6

    .line 52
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

    .line 53
    :cond_16
    return-void
.end method

.method public static declared-synchronized begin(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 4

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 25
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_47

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    .line 26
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

    .line 27
    :cond_32
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    invoke-direct {v1, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V

    const-string v2, "\u8fde\u63a5\u4e2d"

    iput-object v2, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    invoke-virtual {v2, p0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_45
    .catchall {:try_start_b .. :try_end_45} :catchall_47

    .line 29
    monitor-exit v0

    return-void

    .line 24
    :catchall_47
    move-exception p0

    :try_start_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    throw p0
.end method

.method static declared-synchronized connected(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;)V
    .registers 14

    const-class v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v1

    .line 35
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_7c

    if-nez p0, :cond_b

    monitor-exit v1

    return-void

    .line 36
    :cond_b
    const/4 v0, 0x2

    :try_start_c
    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->healthState:I

    .line 37
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    .line 38
    if-nez p3, :cond_15

    const-wide/16 v2, 0x0

    goto :goto_19

    :cond_15
    invoke-virtual {p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v2

    :goto_19
    move-wide v5, v2

    .line 39
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    const-string v9, "\u64ad\u653e"

    const-wide/16 v7, 0x4

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 41
    const-string v9, "\u6682\u505c"

    const-wide/16 v7, 0x2

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 42
    const-string v9, "\u4e0a\u4e00\u9996"

    const-wide/16 v7, 0x10

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 43
    const-string v9, "\u4e0b\u4e00\u9996"

    const-wide/16 v7, 0x20

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 44
    const-string v9, "\u8fdb\u5ea6"

    const-wide/16 v7, 0x100

    invoke-static/range {v4 .. v9}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->add(Ljava/lang/StringBuilder;JJLjava/lang/String;)V

    .line 45
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_4b

    const-string p1, "\u672a\u516c\u5e03\u53ef\u7528\u64cd\u4f5c"

    goto :goto_5e

    :cond_4b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u516c\u5f00\u80fd\u529b\uff1a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_5e
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    .line 47
    if-eqz p2, :cond_74

    const-string p1, "android.media.metadata.LYRIC"

    invoke-virtual {p2, p1}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_72

    const-string p1, "android.media.metadata.LYRICS"

    .line 48
    invoke-virtual {p2, p1}, Landroid/media/MediaMetadata;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_74

    :cond_72
    const/4 p1, 0x1

    goto :goto_75

    :cond_74
    const/4 p1, 0x0

    :goto_75
    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->nativeField:Z

    .line 49
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_7a
    .catchall {:try_start_c .. :try_end_7a} :catchall_7c

    .line 50
    monitor-exit v1

    return-void

    .line 34
    :catchall_7c
    move-exception v0

    move-object p0, v0

    :try_start_7e
    monitor-exit v1
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_7c

    throw p0
.end method

.method public static declared-synchronized describe(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Ljava/lang/String;
    .registers 7

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 85
    :try_start_3
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v1

    if-nez v1, :cond_d

    const-string p0, "\u542f\u52a8\uff0f\u5a92\u4f53\uff0f\u63a7\u5236\uff0f\u6b4c\u8bcd\uff1a\u6cbf\u7528\u539f\u5382\u97f3\u6e90\u80fd\u529b"
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_92

    monitor-exit v0

    return-object p0

    .line 86
    :cond_d
    :try_start_d
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->inspect(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;

    move-result-object v1

    .line 87
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->FACTS:Ljava/util/LinkedHashMap;

    iget-object v3, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    .line 88
    iget v3, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->uid:I

    invoke-static {p0, p1, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceAvailability;->identityRejection(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;I)Ljava/lang/String;

    move-result-object p0

    .line 89
    if-nez p0, :cond_25

    const/4 p1, 0x1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    .line 90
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

    .line 91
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

    .line 92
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

    .line 93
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

    .line 94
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

    .line 90
    monitor-exit v0

    return-object p0

    .line 84
    :catchall_92
    move-exception p0

    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_92

    throw p0
.end method

.method public static declared-synchronized diagnosticState(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)[J
    .registers 9

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 77
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0

    .line 78
    const/4 v1, 0x3

    if-nez p0, :cond_10

    new-array p0, v1, [J

    fill-array-data p0, :array_28

    goto :goto_22

    :cond_10
    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->healthState:I

    int-to-long v2, v2

    iget-wide v4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->healthGeneration:J

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyricGeneration:J

    new-array p0, v1, [J

    const/4 v1, 0x0

    aput-wide v2, p0, v1

    const/4 v1, 0x1

    aput-wide v4, p0, v1

    const/4 v1, 0x2

    aput-wide v6, p0, v1
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_24

    :goto_22
    monitor-exit v0

    return-object p0

    .line 76
    :catchall_24
    move-exception p0

    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_24

    throw p0

    nop

    :array_28
    .array-data 8
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;
    .registers 4

    .line 31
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

    .line 32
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
    .registers 4

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 55
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_20

    if-nez p0, :cond_b

    monitor-exit v0

    return-void

    .line 56
    :cond_b
    const/4 v1, 0x3

    :try_start_c
    iput v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->healthState:I

    .line 57
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->media:Ljava/lang/String;

    const-string p1, "\u8fde\u63a5\u4e0d\u53ef\u7528"

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->controls:Ljava/lang/String;

    const-string p1, "\u7ecf\u9a8c\u5339\u914d\uff1a\u5f85\u5a92\u4f53\u8fde\u63a5"

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    .line 58
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->nativeField:Z

    .line 59
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->refreshStatus()V
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_20

    .line 60
    monitor-exit v0

    return-void

    .line 54
    :catchall_20
    move-exception p0

    :try_start_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_20

    throw p0
.end method

.method public static declared-synchronized lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Ljava/lang/String;
    .registers 2

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 81
    :try_start_3
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0

    .line 82
    if-nez p0, :cond_c

    const-string p0, "\u7b49\u5f85\u64ad\u653e\u5668\u8fde\u63a5"

    goto :goto_e

    :cond_c
    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_10

    :goto_e
    monitor-exit v0

    return-object p0

    .line 80
    :catchall_10
    move-exception p0

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw p0
.end method

.method private static lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    .registers 6

    .line 69
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->facts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;

    move-result-object p0

    .line 70
    if-eqz p0, :cond_25

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    .line 71
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyricGeneration:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-gez v0, :cond_20

    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyricGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyricGeneration:J

    .line 72
    :cond_20
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities$Facts;->lyrics:Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->refreshExternalStatus()V

    .line 74
    :cond_25
    return-void
.end method

.method public static declared-synchronized lyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    .registers 5

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 62
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7ecf\u9a8c\u5339\u914d\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1b

    .line 63
    monitor-exit v0

    return-void

    .line 61
    :catchall_1b
    move-exception p0

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public static declared-synchronized sessionLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    .registers 5

    const-class v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;

    monitor-enter v0

    .line 66
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u97f3\u6e90\u6b4c\u8bcd\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCapabilities;->lyricStatus(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_1b

    .line 67
    monitor-exit v0

    return-void

    .line 65
    :catchall_1b
    move-exception p0

    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw p0
.end method
