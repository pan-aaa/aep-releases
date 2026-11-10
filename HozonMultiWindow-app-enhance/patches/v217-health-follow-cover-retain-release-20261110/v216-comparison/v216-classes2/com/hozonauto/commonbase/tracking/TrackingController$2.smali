.class Lcom/hozonauto/commonbase/tracking/TrackingController$2;
.super Ljava/lang/Object;
.source "TrackingController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/tracking/TrackingController;->pilotTakeOverReqStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;)V
    .registers 2

    .line 541
    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$2;->this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 544
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$2;->this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->initPilotTakeOverReqTime()V

    return-void
.end method
