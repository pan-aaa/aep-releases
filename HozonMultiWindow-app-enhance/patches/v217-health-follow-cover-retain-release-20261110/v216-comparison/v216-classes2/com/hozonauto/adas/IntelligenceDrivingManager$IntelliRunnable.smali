.class Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "IntelliRunnable"
.end annotation


# instance fields
.field private mValue:Landroid/car/hardware/CarPropertyValue;

.field final synthetic this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method public constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V
    .registers 3

    .line 457
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 458
    iput-object p2, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;->mValue:Landroid/car/hardware/CarPropertyValue;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 463
    iget-object v0, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    iget-object v1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$IntelliRunnable;->mValue:Landroid/car/hardware/CarPropertyValue;

    invoke-static {v0, v1}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->access$900(Lcom/hozonauto/adas/IntelligenceDrivingManager;Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method
