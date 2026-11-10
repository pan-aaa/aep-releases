.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:Z

.field private final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;ZJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-boolean p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$1:Z

    iput-wide p3, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$1:Z

    iget-wide v2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$PGt7qHw83ycgpgYequ-qBAkLhgU;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$nnpLaneChangeCommandCancel$26$TrackingController(ZJ)V

    return-void
.end method
