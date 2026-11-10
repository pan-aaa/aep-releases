.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$T2wOvhp4MF-4LVwAoWFZkR1Vkjg;->f$1:I

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$nnpHandsOffEvent$30$TrackingController(I)V

    return-void
.end method
