.class public final synthetic Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Z

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(ZI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;->f$0:Z

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;->f$0:Z

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/-$$Lambda$MediaStatusManager$4S3g54-M7dmIclR9HaFmr2NqtiE;->f$1:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/MediaStatusManager;->lambda$mediaInfoChanged$6(ZI)V

    return-void
.end method
