.class Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;
.super Ljava/lang/Object;
.source "SourcePicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

.field final synthetic val$found:Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->val$found:Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 81
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$302(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;Ljava/lang/Thread;)Ljava/lang/Thread;

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-void

    :cond_13
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->val$request:I

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$500(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)I

    move-result v1

    if-eq v0, v1, :cond_29

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$600(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)V

    return-void

    .line 82
    :cond_29
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$700(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->val$found:Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;->items:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$800(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->val$found:Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDiscovery$Result;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$900(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->notifyDataSetChanged()V

    .line 83
    return-void
.end method
