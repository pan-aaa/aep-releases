.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->onOemSourceChanged(Ljava/lang/Object;Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Ljava/lang/Object;

.field final synthetic val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

.field final synthetic val$id:I

.field final synthetic val$sink:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 734
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$controller:Ljava/lang/Object;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$sink:Ljava/lang/Object;

    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$id:I

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 735
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$controller:Ljava/lang/Object;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$sink:Ljava/lang/Object;

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$id:I

    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;->val$display:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    invoke-static {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2800(Ljava/lang/Object;Ljava/lang/Object;ILcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;)V

    return-void
.end method
