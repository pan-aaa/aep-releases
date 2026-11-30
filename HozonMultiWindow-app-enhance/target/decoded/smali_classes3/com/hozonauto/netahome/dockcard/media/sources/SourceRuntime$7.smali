.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$7;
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

    .line 1294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)V
    .registers 10

    .line 1297
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result v0

    .line 1298
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;->trace(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object v1

    .line 1299
    xor-int/lit8 v2, v0, 0x1

    const/4 v3, 0x3

    invoke-static {v1, p5, p3, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3300(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;Landroid/media/session/PlaybackState;II)V

    .line 1300
    if-nez v0, :cond_1c

    const/16 p2, 0xa

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->capture(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    move-result-object p1

    const/16 p3, 0x16

    invoke-static {p3, p2, p1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->record(IILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)V

    return-void

    .line 1301
    :cond_1c
    invoke-static {p5}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3402(Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;)Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3502(Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;)Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;

    .line 1302
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3000()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eq p1, p2, :cond_2b

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1000()V

    .line 1303
    :cond_2b
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3002(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3602(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$3700()V

    .line 1304
    return-void
.end method
