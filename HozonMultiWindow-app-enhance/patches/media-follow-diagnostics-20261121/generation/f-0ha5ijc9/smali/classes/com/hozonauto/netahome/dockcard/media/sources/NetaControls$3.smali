.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;
.super Landroid/media/session/MediaController$Callback;
.source "NetaControls.java"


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

    .line 56
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMetadataChanged(Landroid/media/MediaMetadata;)V
    .registers 3

    .line 57
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Z)V

    return-void
.end method

.method public onSessionDestroyed()V
    .registers 3

    .line 58
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$602(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Z)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;I)V

    return-void
.end method
