.class Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;
.super Ljava/lang/Object;
.source "PlaybackSourceFollower.java"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;)V
    .registers 2

    .line 69
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveSessionsChanged(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 70
    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower$1;->this$0:Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;

    const-wide/16 v0, 0x96

    invoke-static {p1, v0, v1}, Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;->access$000(Lcom/hozonauto/netahome/dockcard/media/sources/PlaybackSourceFollower;J)V

    return-void
.end method
