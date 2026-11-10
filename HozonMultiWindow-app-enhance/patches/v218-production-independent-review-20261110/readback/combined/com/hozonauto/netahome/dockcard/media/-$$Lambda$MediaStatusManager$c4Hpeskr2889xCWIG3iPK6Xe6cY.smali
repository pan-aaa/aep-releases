.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

.field private final synthetic f$1:I

.field private final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;IZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$1:I

    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$1:I

    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$c4Hpeskr2889xCWIG3iPK6Xe6cY;->f$2:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->lambda$controlChangeFavState$16$MediaStatusManager(IZ)V

    return-void
.end method
