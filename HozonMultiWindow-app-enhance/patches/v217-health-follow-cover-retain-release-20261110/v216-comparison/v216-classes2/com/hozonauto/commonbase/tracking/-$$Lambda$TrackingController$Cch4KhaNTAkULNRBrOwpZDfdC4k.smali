.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;->f$0:Ljava/lang/String;

    iput-wide p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;->f$0:Ljava/lang/String;

    iget-wide v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$Cch4KhaNTAkULNRBrOwpZDfdC4k;->f$1:J

    invoke-static {v0, v1, v2}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$sendTbtFloatingClose$37(Ljava/lang/String;J)V

    return-void
.end method
