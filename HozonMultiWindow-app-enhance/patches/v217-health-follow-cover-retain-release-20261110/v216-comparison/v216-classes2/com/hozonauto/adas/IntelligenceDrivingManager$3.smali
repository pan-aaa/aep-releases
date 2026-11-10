.class Lcom/hozonauto/adas/IntelligenceDrivingManager$3;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;->operationAccDistance(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$alarmBean:Lcom/hozonauto/adas/AlarmBean;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Lcom/hozonauto/adas/AlarmBean;)V
    .registers 3

    .line 327
    iput-object p2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;->val$alarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 330
    invoke-static {}, Lcom/hozonauto/adas/AdasViewManager;->getInstance()Lcom/hozonauto/adas/AdasViewManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$3;->val$alarmBean:Lcom/hozonauto/adas/AlarmBean;

    invoke-virtual {v0, v1}, Lcom/hozonauto/adas/AdasViewManager;->showAccDistanceViewAsWindowManagerModel(Lcom/hozonauto/adas/AlarmBean;)V

    return-void
.end method
