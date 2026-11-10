.class Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;
.super Ljava/lang/Object;
.source "WidgetButtonManager.java"

# interfaces
.implements Lcom/hozonauto/libs/carmanager/CarServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V
    .registers 2

    .line 316
    iput-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    .line 327
    :cond_3
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400550

    const-string v2, "WidgetButtonManager"

    if-ne v0, v1, :cond_3a

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent \u8f66\u95e8\u89e3\u95ed\u9501\u5f00\u5173-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$002(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I

    .line 330
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    .line 333
    :cond_3a
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400648

    if-ne v0, v1, :cond_6f

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent \u52a0\u6cb9\u53e3\u76d6\u89e3\u9501\u5f00\u5173-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$202(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I

    .line 336
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    .line 339
    :cond_6f
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400687

    if-ne v0, v1, :cond_90

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent \u6cb9\u7bb1\u9501\u5df2\u5f00\u542f\uff0c\u884c\u8f66\u540e\u81ea\u52a8\u9501\u95ed-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    :cond_90
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x21400558

    if-ne v0, v1, :cond_12d

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent \u540e\u5907\u7bb1\u5f00\u5173-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 345
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$302(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;I)I

    .line 346
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent isClickDoor-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$400(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "  currentTimeMillis\uff1a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "  clickDoorTime\uff1a "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$500(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$400(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)Z

    move-result v0

    if-eqz v0, :cond_122

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v3, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v3}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$500(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)J

    move-result-wide v3

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x7d0

    cmp-long v0, v0, v3

    if-gez v0, :cond_122

    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$300(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_122

    .line 348
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const v1, 0x7f0f034b

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/commonbase/utils/MultiToastUtils;->showTextToast(Ljava/lang/String;)V

    .line 350
    :cond_122
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$402(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;Z)Z

    .line 351
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    .line 354
    :cond_12d
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x25400f60

    if-eq v0, v1, :cond_13f

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    const v1, 0x25400f61

    if-ne v0, v1, :cond_16f

    .line 356
    :cond_13f
    iget-object v0, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$600(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-onChangeEvent \u5ea7\u6905\u6298\u53e0-: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "  seatDoorOn: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$700(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    iget-object p1, p0, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager$1;->this$0:Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;->access$100(Lcom/hozonauto/multiwindow/manager/WidgetButtonManager;)V

    :cond_16f
    return-void
.end method

.method public onConnectSuccess()V
    .registers 1

    return-void
.end method

.method public onDisconnect()V
    .registers 1

    return-void
.end method

.method public onErrorEvent(II)V
    .registers 3

    return-void
.end method
