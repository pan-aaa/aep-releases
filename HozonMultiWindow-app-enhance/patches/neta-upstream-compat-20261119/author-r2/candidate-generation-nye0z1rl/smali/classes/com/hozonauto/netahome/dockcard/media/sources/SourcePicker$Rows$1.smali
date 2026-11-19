.class Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;
.super Ljava/lang/Object;
.source "SourcePicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

.field final synthetic val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 111
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1100(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_4e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Z

    move-result v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1300(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->helperLeaseCurrent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->viewOriginCurrent(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_3b

    goto :goto_4e

    .line 112
    :cond_3b
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {p1, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->notifyDataSetChanged()V

    .line 113
    return-void

    .line 111
    :cond_4e
    :goto_4e
    return-void
.end method
