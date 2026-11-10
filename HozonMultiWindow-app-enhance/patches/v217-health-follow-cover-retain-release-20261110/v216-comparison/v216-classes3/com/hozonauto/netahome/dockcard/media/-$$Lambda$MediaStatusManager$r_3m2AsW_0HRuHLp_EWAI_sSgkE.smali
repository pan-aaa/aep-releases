.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$r_3m2AsW_0HRuHLp_EWAI_sSgkE;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->lambda$controlMediaPrev$12$MediaStatusManager(I)V

    return-void
.end method
