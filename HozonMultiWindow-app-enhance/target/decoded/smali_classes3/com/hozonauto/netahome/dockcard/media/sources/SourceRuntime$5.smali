.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$5;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 974
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 9

    .line 977
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    .line 978
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    .line 979
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    invoke-static {p1, p5, p3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2900(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 980
    if-nez v0, :cond_11

    return-void

    .line 981
    :cond_11
    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3002(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3102(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 982
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2600()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eq p1, p2, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2300()V

    :cond_20
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2602(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$2702(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3202(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3300()V

    .line 983
    return-void
.end method
