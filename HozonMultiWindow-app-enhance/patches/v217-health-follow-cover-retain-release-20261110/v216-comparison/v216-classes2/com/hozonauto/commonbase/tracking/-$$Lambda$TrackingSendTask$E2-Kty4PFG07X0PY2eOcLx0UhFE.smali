.class public final synthetic Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

.field private final synthetic f$1:Lorg/json/JSONObject;

.field private final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/tracking/TrackingSendTask;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    iput-object p2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$0:Lcom/hozonauto/commonbase/tracking/TrackingSendTask;

    iget-object v1, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/hozonauto/commonbase/tracking/-$$Lambda$TrackingSendTask$E2-Kty4PFG07X0PY2eOcLx0UhFE;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/commonbase/tracking/TrackingSendTask;->lambda$sendDockTrack$0$TrackingSendTask(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
