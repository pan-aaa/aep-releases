.class Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$3;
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

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changed(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Landroid/media/MediaMetadata;Landroid/media/session/PlaybackState;Ljava/lang/String;)V
    .registers 5

    .line 157
    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard;->accepts(Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 158
    :cond_7
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1000()Landroid/media/MediaMetadata;

    move-result-object p1

    if-eq p1, p2, :cond_10

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$900()V

    .line 159
    :cond_10
    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1002(Landroid/media/MediaMetadata;)Landroid/media/MediaMetadata;

    invoke-static {p3}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1102(Landroid/media/session/PlaybackState;)Landroid/media/session/PlaybackState;

    invoke-static {p4}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;->access$1300()V

    .line 160
    return-void
.end method
