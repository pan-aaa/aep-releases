.class Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$4;
.super Ljava/lang/Object;
.source "QqServiceBinding.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 109
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$4;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    const/16 v1, 0xb

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$700(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;I)V

    return-void
.end method
