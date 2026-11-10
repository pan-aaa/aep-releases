.class Lcom/hozonauto/sr/util/SrUnityHelper$1;
.super Ljava/lang/Object;
.source "SrUnityHelper.java"

# interfaces
.implements Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager$UnityTypeChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/util/SrUnityHelper;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/util/SrUnityHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/util/SrUnityHelper;)V
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper$1;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChange(Ljava/lang/String;)V
    .registers 5

    .line 121
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v0

    const-string v1, "SR"

    if-eqz v0, :cond_13

    .line 122
    invoke-static {}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->getInstance()Lcom/hozonauto/maplibs/navi/manager/CardShowManager;

    move-result-object v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/hozonauto/maplibs/navi/manager/CardShowManager;->setSrStatus(Z)V

    .line 124
    :cond_13
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper$1;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-virtual {v0}, Lcom/hozonauto/sr/util/SrUnityHelper;->isInit()Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 127
    :cond_1c
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 128
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UnityTypeChange SR:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v0, p0, Lcom/hozonauto/sr/util/SrUnityHelper$1;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-virtual {v0, p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setCurrSrStatus(Z)V

    return-void
.end method
