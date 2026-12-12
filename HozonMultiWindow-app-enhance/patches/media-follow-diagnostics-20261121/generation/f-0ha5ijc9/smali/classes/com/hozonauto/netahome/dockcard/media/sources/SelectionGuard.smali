.class public final Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;
.super Ljava/lang/Object;
.source "SelectionGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;,
        Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;
    }
.end annotation


# static fields
.field private static volatile current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field private static invalidator:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 19
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const-string v1, "none"

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;-><init>(Ljava/lang/String;IJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 2

    .line 38
    if-eqz p0, :cond_8

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method static synthetic access$100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 6
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object v0
.end method

.method public static current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 1

    .line 25
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object v0
.end method

.method public static emptySelected()Z
    .registers 2

    .line 40
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static externalSelected()Z
    .registers 1

    .line 39
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    if-eqz v0, :cond_10

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->external()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static guardCurrent(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 3

    .line 44
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 45
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;

    invoke-direct {v1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Runnable;)V

    return-object v1
.end method

.method public static guardLegacy(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 3

    .line 54
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 55
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;

    invoke-direct {v1, v0, p0}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$2;-><init>(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Ljava/lang/Runnable;)V

    return-object v1
.end method

.method static main()V
    .registers 2

    .line 23
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_b

    .line 24
    return-void

    .line 23
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Main thread required"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static permitsAnonymousOem()Z
    .registers 1

    .line 41
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->emptySelected()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->externalSelected()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static permitsStrictLyrics(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
    .registers 1

    .line 62
    const/4 p0, 0x0

    return p0
.end method

.method static reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 10

    .line 34
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 v0, 0x2b

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 35
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    iget v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    iget-wide v6, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;-><init>(Ljava/lang/String;IJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 36
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object v0
.end method

.method static select(Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;
    .registers 11

    .line 28
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    const/16 v0, 0x2a

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->revoke(I)V

    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 29
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    if-nez p0, :cond_11

    const-string v2, "empty"

    goto :goto_13

    :cond_11
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->key:Ljava/lang/String;

    :goto_13
    if-nez p0, :cond_17

    const/4 p0, 0x0

    goto :goto_19

    :cond_17
    iget p0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    :goto_19
    move v3, p0

    iget-wide v4, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iget-wide v8, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->connectionEpoch:J

    add-long/2addr v6, v8

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;-><init>(Ljava/lang/String;IJJLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$1;)V

    sput-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 30
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->invalidator:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;

    if-eqz p0, :cond_3b

    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->invalidator:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->key:Ljava/lang/String;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iget-wide v2, v2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->selectionEpoch:J

    invoke-interface {p0, v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;->invalidate(Ljava/lang/String;Ljava/lang/String;J)V

    .line 31
    :cond_3b
    sget-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    return-object p0
.end method

.method public static setInvalidator(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;)V
    .registers 1

    .line 26
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->main()V

    sput-object p0, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->invalidator:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Invalidator;

    return-void
.end method
