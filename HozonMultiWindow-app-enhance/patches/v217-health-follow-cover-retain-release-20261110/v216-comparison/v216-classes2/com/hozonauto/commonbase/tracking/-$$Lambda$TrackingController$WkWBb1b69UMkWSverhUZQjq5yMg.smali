.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

.field private final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingController;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iput-boolean p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingController;

    iget-boolean v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$WkWBb1b69UMkWSverhUZQjq5yMg;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$pilotSuspend$10$TrackingController(Z)V

    return-void
.end method
