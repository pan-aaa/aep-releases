.class public final synthetic Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Ljava/lang/String;

.field private final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/commonbase/utils/-$$Lambda$BuriedPointDBManager$PfyVZcLphB0CbUJADJmme_S6y0A;->f$1:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/BuriedPointDBManager;->lambda$insertConfigDB$0(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method
