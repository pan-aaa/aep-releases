.class Lcom/hozonauto/commonbase/tracking/TrackingController$4;
.super Ljava/lang/Object;
.source "TrackingController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/tracking/TrackingController;->dowWarnLevel3Position(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field final synthetic val$position:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Ljava/lang/String;)V
    .registers 3

    .line 1103
    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$4;->this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-object p2, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$4;->val$position:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1106
    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$4;->this$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/tracking/TrackingController;->getAdasTrackConfig()Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/commonbase/tracking/TrackingController$4;->val$position:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/AdasTrackConfig;->setDowWarnLevel3Position(Ljava/lang/String;)V

    return-void
.end method
