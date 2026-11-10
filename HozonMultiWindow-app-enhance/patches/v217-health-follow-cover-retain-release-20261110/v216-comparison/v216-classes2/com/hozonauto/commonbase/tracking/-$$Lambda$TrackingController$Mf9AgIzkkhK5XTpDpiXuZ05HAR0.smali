.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-wide p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-wide v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Mf9AgIzkkhK5XTpDpiXuZ05HAR0;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$nnpAutoLaneChangeCommand$27$TrackingController(J)V

    return-void
.end method
