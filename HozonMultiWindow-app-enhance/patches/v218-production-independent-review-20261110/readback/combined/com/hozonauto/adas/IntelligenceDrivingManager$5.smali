.class Lcom/hozonauto/adas/IntelligenceDrivingManager$5;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Lcom/hozonauto/maplibs/navi/listener/ITbtInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .registers 2

    .line 628
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpeedLimit(IZI)V
    .registers 7

    .line 631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSpeedLimit speed = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "   ,isOver = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " , limitType:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Intelli_Manager"

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 632
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$1000(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/DrivingStatusHelper;

    move-result-object v0

    const/4 v1, 0x5

    const/16 v2, 0xfa5

    invoke-virtual {v0, v2, p3, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    .line 634
    iget-object p3, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    const/16 v0, 0x3eb

    invoke-static {p3, p1, v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$1100(Lcom/hozonauto/adas/IntelligenceDrivingManager;III)V

    .line 636
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$5;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-static {p1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$1000(Lcom/hozonauto/adas/IntelligenceDrivingManager;)Lcom/hozonauto/adas/DrivingStatusHelper;

    move-result-object p1

    const/16 p3, 0x3ed

    invoke-virtual {p1, p3, p2, v1}, Lcom/hozonauto/adas/DrivingStatusHelper;->operationIntValue(III)V

    return-void
.end method
