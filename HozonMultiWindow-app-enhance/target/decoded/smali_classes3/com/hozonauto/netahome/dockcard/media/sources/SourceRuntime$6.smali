.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$6;
.super Ljava/lang/Object;
.source "SourceRuntime.java"

# interfaces
.implements Lcom/hozonauto/netahome/dockcard/media/sources/BrowserSession$Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->followPublic(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;Lcom/hozonauto/netahome/dockcard/media/sources/SourceCatalog$Entry;Landroid/media/session/MediaController;JLcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 9

    .line 1142
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    .line 1143
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    .line 1144
    xor-int/lit8 v1, v0, 0x1

    const/4 v2, 0x1

    invoke-static {p1, p5, p3, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3300(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 1145
    if-nez v0, :cond_11

    return-void

    .line 1146
    :cond_11
    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3402(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3502(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1147
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3000()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eq p1, p2, :cond_20

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1000()V

    :cond_20
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3002(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3602(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3700()V

    .line 1148
    return-void
.end method
