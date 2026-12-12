.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;
.super Ljava/lang/Object;
.source "NetaControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 51
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 52
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->deadline:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_24

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)Landroid/os/Handler;

    move-result-object v1

    iget-wide v2, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->deadline:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 53
    :cond_24
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/16 v2, 0x10

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    const/4 v3, 0x4

    invoke-static {v1, v3, v2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;III)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$300(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;)V

    .line 54
    return-void
.end method
