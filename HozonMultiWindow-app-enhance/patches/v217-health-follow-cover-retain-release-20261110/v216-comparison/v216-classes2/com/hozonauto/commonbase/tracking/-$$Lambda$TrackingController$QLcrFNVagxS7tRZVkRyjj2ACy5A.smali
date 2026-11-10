.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:J

.field private final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;JLjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-wide p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$1:J

    iput-object p4, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-wide v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$1:J

    iget-object v3, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$QLcrFNVagxS7tRZVkRyjj2ACy5A;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$nnpStateDropout$21$TrackingController(JLjava/lang/String;)V

    return-void
.end method
