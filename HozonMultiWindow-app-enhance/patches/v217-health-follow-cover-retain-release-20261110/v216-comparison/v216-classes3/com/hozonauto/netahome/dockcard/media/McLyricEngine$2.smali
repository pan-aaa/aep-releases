.class Lcom/hozonauto/netahome/dockcard/media/McLyricEngine$2;
.super Ljava/lang/Object;
.source "McLyricEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 40
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$100()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$200()J

    move-result-wide v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$300()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->access$500(I)V

    .line 41
    :cond_1a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->render()V

    .line 42
    return-void
.end method
