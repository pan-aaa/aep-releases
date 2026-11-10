.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:D

.field private final synthetic f$2:D

.field private final synthetic f$3:J


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;DDJ)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-wide p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$1:D

    iput-wide p4, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$2:D

    iput-wide p6, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$3:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-wide v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$1:D

    iget-wide v3, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$2:D

    iget-wide v5, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$H7pDUMQ35vc5w4Vdw3Wny5fj4-Y;->f$3:J

    invoke-virtual/range {v0 .. v6}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$nnpDegrade2Pilot$23$TrackingController(DDJ)V

    return-void
.end method
