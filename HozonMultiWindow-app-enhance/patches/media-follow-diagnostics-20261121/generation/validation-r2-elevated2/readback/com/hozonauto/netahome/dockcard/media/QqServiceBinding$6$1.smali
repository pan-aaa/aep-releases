.class Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;
.super Ljava/lang/Object;
.source "QqServiceBinding.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;

.field final synthetic val$accepted:Z


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 245
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;

    iput-boolean p2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;->val$accepted:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 246
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->this$0:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6;->val$service:Landroid/os/IBinder;

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding$6$1;->val$accepted:Z

    invoke-static {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;->access$1000(Lcom/hozonauto/netahome/dockcard/media/QqServiceBinding;Landroid/os/IBinder;Z)V

    return-void
.end method
