.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$4;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->reconnect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 799
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 10

    .line 802
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    .line 803
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    .line 804
    xor-int/lit8 v2, v0, 0x1

    const/4 v3, 0x3

    invoke-static {v1, p5, p3, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2100(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 805
    if-nez v0, :cond_1c

    const/16 p2, 0xa

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    const/16 p3, 0x16

    invoke-static {p3, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 806
    :cond_1c
    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2202(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2302(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 807
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1900()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eq p1, p2, :cond_2b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1600()V

    .line 808
    :cond_2b
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1902(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2002(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2402(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2500()V

    .line 809
    return-void
.end method
