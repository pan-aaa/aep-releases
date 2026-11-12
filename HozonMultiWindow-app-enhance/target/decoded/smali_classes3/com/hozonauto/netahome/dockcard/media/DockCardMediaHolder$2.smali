.class Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;
.super Landroid/database/ContentObserver;
.source "DockCardMediaHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initMusicCardSize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final selectedLease:Ljava/lang/Object;

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/os/Handler;)V
    .locals 1

    .line 165
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureObserverLease(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;->selectedLease:Ljava/lang/Object;
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 1
    .param p2    # Landroid/net/Uri;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 168
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;->selectedLease:Ljava/lang/Object;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observerLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_callback_current
    return-void
    :selected_callback_current

    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 169
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$2;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->onMusicCardSizeChanged(Z)V

    return-void
.end method
