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

    .line 759
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;->desktopEpoch:J

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 761
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    if-eqz p1, :cond_87

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->alive()Z

    move-result p1

    if-eqz p1, :cond_87

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p1

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->desktopEpoch:J

    iget-wide v2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$PackageReceiver;->desktopEpoch:J

    cmp-long p1, v0, v2

    if-nez p1, :cond_87

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_23

    goto :goto_87

    .line 762
    :cond_23
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 763
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;->packageChanged(Ljava/lang/String;)V

    .line 764
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1100()Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectedObservationOwner;->packagesChanged(Ljava/lang/String;)V

    .line 765
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->current()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    move-result-object p2

    iget p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;->uiId:I

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog;->byUi(I)Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;

    move-result-object p2

    .line 766
    if-eqz p2, :cond_66

    invoke-virtual {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->external()Z

    move-result v0

    if-eqz v0, :cond_66

    iget-object p2, p2, Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;->packageName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_66

    .line 767
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2000()V

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->reconnect()Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    const-string p2, "\u5e94\u7528\u5df2\u53d8\u5316\uff0c\u5a92\u4f53\u4fe1\u606f\u5df2\u6e05\u7a7a"

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2100(Ljava/lang/String;)V

    .line 768
    const-wide/16 v0, -0x1

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2202(J)J

    const/4 p2, -0x1

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2302(I)I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2402(J)J

    .line 771
    :cond_66
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$000()Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    move-result-object p2

    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->cardLeaseCurrent(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;Z)Z

    move-result p2

    if-eqz p2, :cond_7a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$700()Lcom/hozonauto/netahome/dockcard/media/sources/SourceCard;

    move-result-object p2

    if-eqz p2, :cond_7a

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2500()V

    .line 772
    :cond_7a
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourcePicker;->packagesChanged()V

    .line 773
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2600()Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    move-result-object p2

    if-eqz p2, :cond_86

    invoke-virtual {p2, p1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->packagesChanged(Ljava/lang/String;)V

    .line 774
    :cond_86
    return-void

    .line 761
    :cond_87
    :goto_87
    return-void
.end method
