.class Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;
.super Ljava/lang/Object;
.source "MultiWindowDataManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field sSrDiagnosticRequest:J

.field final synthetic val$data:Ljava/lang/Object;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    .line 120
    iput-object p2, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$source:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$data:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static sSrBoundary(IJ)V
    .registers 4

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->srBoundary(IJ)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 123
    iget-object v0, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$source:Ljava/lang/String;

    iget-object v1, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->val$data:Ljava/lang/Object;

    const/16 v2, 0x1f

    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V

    iget-wide v3, p0, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->sSrDiagnosticRequest:J

    const/16 v2, 0xb

    invoke-static {v2, v3, v4}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->sSrBoundary(IJ)V

    invoke-static {v0, v1}, Lcom/hozonauto/unitymessage/AndroidToUnity;->SendObjToUnity(Ljava/lang/String;Ljava/lang/Object;)V

    const/16 v2, 0xc

    invoke-static {v2, v3, v4}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$2;->sSrBoundary(IJ)V

    const/16 v2, 0x20

    invoke-static {v2, v0, v1}, Lcom/hozonauto/multiwindow/roadtest/TurnDiagnostics;->bridge(ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
