.class Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$5;
.super Landroid/media/session/MediaController$Callback;
.source "QqServiceBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;)V
    .registers 2

    .line 112
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onSessionDestroyed()V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$5;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    const/16 v1, 0x9

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$700(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;I)V

    return-void
.end method
