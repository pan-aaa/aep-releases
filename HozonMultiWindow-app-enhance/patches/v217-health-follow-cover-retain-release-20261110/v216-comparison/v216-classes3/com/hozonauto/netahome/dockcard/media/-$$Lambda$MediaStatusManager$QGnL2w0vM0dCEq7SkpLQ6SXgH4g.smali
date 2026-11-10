.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$QGnL2w0vM0dCEq7SkpLQ6SXgH4g;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$QGnL2w0vM0dCEq7SkpLQ6SXgH4g;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$QGnL2w0vM0dCEq7SkpLQ6SXgH4g;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    invoke-virtual {v0}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->lambda$onMediaServiceConnected$2$MediaStatusManager()V

    return-void
.end method
