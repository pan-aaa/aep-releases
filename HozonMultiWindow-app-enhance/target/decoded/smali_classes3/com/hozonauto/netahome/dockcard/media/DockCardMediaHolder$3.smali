.class Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;
.super Landroid/database/ContentObserver;
.source "DockCardMediaHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->initNetEaseSource()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final selectedLease:Ljava/lang/Object;

.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

.field final synthetic val$contentResolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .locals 1

    .line 178
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->val$contentResolver:Landroid/content/ContentResolver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->captureObserverLease(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->selectedLease:Ljava/lang/Object;
    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .locals 1
    .param p2    # Landroid/net/Uri;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 181
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->selectedLease:Ljava/lang/Object;
    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->observerLeaseCurrent(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :selected_callback_current
    return-void
    :selected_callback_current

    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 182
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->val$contentResolver:Landroid/content/ContentResolver;

    const-string p2, "netease_cloudmusic_installed"

    invoke-static {p1, p2}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1
    invoke-static {p1, v0}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->neteaseFlag(Ljava/lang/String;Z)V

    .line 183
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "initNetEaseSource onChange value="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "DockCardMediaHolder"

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string p2, "1"

    .line 184
    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    .line 185
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->setHasNetEaseSource(Z)V

    if-eqz p1, :cond_0

    return-void

    .line 191
    :cond_0
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getInstance()Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/voiceanim/SoundIconViewHelper;->getCurrentSourceType()I

    move-result p1

    .line 192
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getInstance()Lcom/hozonauto/netahome/dockcard/media/MediaManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/MediaManager;->getMediaInfo(I)Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 196
    :cond_1
    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder$3;->this$0:Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/DockCardMediaHolder;->updateMediaView(Lcom/hozonauto/netahome/dockcard/media/CardMediaInfo;)V

    return-void
.end method
