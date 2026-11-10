.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingController$FGf9gs1zcB4uR7zr71UVirS4t1E;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/tracking/TrackingController;->lambda$sendCarMenu$38(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
