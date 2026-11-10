.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:Ljava/lang/String;

.field private final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-object p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-object v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$jDXebn89vWHs7b_W43HjcFHArk8;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$pilotActive$8$TrackingController(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
