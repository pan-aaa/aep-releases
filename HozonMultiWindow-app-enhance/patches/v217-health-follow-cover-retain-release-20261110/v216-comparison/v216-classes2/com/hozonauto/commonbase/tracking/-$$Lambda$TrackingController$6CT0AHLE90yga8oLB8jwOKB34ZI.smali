.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$6CT0AHLE90yga8oLB8jwOKB34ZI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$6CT0AHLE90yga8oLB8jwOKB34ZI;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$6CT0AHLE90yga8oLB8jwOKB34ZI;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$tsrActive$35$TrackingController()V

    return-void
.end method
