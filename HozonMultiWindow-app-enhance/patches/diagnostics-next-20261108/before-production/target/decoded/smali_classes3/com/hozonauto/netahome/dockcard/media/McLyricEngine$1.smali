.class Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$1;
.super Ljava/lang/Object;
.source "McLyricEngine.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$PlaybackReader;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;)Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;
    .registers 6

    .line 34
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$000()Lcom/hozonauto/netahome/dockcard/media/LyricHost;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricHost;->root:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    if-ne p1, v0, :cond_2d

    .line 35
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$200()J

    move-result-wide v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-nez p1, :cond_2d

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$400()Lcom/hozonauto/netahome/dockcard/media/HistoricalLyricProvider$Sample;

    move-result-object p1

    goto :goto_2e

    :cond_2d
    const/4 p1, 0x0

    .line 34
    :goto_2e
    return-object p1
.end method
