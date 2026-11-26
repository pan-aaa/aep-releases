.class Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$2;
.super Landroid/content/BroadcastReceiver;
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

    .line 55
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 55
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;

    invoke-static {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;Landroid/content/Intent;)V

    return-void
.end method
