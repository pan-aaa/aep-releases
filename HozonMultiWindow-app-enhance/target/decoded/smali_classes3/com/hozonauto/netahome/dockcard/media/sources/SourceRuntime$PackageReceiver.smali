.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PackageReceiver"
.end annotation


# instance fields
.field final desktopEpoch:J


# direct methods
.method constructor <init>(J)V
    .registers 3

    .line 293
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;->desktopEpoch:J

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 295
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    if-eqz p1, :cond_84

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result p1

    if-eqz p1, :cond_84

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;->desktopEpoch:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_84

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_23

    goto :goto_84

    .line 296
    :cond_23
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 297
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packagesChanged(Ljava/lang/String;)V

    .line 298
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p2

    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 299
    if-eqz p2, :cond_63

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_63

    .line 300
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$400()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string p2, "\u5e94\u7528\u5df2\u53d8\u5316\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$500(Ljava/lang/String;)V

    .line 301
    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$602(J)J

    const/4 p2, -0x1

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$702(I)I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$802(J)J

    .line 304
    :cond_63
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$900()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p2

    if-eqz p2, :cond_77

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-result-object p2

    if-eqz p2, :cond_77

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1100()V

    .line 305
    :cond_77
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->packagesChanged()V

    .line 306
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1200()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    move-result-object p2

    if-eqz p2, :cond_83

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->packagesChanged(Ljava/lang/String;)V

    .line 307
    :cond_83
    return-void

    .line 295
    :cond_84
    :goto_84
    return-void
.end method
