.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;
.super Ljava/lang/Object;
.source "SourceBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;-><init>(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)V
    .registers 2

    .line 51
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 53
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    .line 54
    if-eqz p1, :cond_15

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;->access$100(Lcom/hozonauto/netahome/dockcard/media/sources/SourceBar;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->show(Ljava/lang/Object;Landroid/view/View;)V

    .line 55
    :cond_15
    return-void
.end method
