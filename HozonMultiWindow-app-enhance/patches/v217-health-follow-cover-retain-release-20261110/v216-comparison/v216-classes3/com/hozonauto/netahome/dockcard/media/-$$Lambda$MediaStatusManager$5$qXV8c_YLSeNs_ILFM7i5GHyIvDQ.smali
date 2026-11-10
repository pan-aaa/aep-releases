.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;

.field private final synthetic f$1:I

.field private final synthetic f$2:[B

.field private final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;I[BZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$1:I

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$2:[B

    iput-boolean p4, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$0:Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$1:I

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$2:[B

    iget-boolean v3, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$5$qXV8c_YLSeNs_ILFM7i5GHyIvDQ;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager$5;->lambda$onMediaInfoChanged$2$MediaStatusManager$5(I[BZ)V

    return-void
.end method
