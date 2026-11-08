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

    .line 113
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 114
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$1200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_34

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object v0, v0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$400(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_34

    .line 115
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    iget-object v1, v1, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->access$200(Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->val$entry:Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-static {v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->joined(Landroid/content/Context;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceDirectory;->membership(Ljava/lang/Object;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Z)V

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows$1;->this$1:Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker$Rows;->notifyDataSetChanged()V

    .line 116
    return-void

    .line 114
    :cond_34
    :goto_34
    return-void
.end method
