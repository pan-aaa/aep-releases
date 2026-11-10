.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$2;
.super Landroid/content/BroadcastReceiver;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 58
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_7

    return-void

    .line 59
    :cond_7
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 60
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p2

    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 61
    nop

    .line 62
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->entries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_24
    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    invoke-virtual {v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v4

    if-eqz v4, :cond_24

    iget-object v4, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    iget v2, v3, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->uiId:I

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->source(I)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v2

    const/16 v3, 0x1b

    invoke-static {v3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    const/4 v2, 0x1

    goto :goto_24

    .line 63
    :cond_4b
    if-nez v2, :cond_5a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->packagesChanged()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$200()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    move-result-object p2

    if-eqz p2, :cond_59

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->packagesChanged(Ljava/lang/String;)V

    :cond_59
    return-void

    .line 64
    :cond_5a
    if-eqz p2, :cond_6f

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    .line 65
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$300()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string p2, "\u5e94\u7528\u5df2\u53d8\u5316\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$400(Ljava/lang/String;)V

    .line 67
    :cond_6f
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$500()V

    .line 68
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->packagesChanged()V

    .line 69
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$200()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    move-result-object p2

    if-eqz p2, :cond_7e

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->packagesChanged(Ljava/lang/String;)V

    .line 70
    :cond_7e
    return-void
.end method
