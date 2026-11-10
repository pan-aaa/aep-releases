.class Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;
.super Landroid/database/ContentObserver;
.source "SrUnityHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrUnityHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LicenceContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/util/SrUnityHelper;


# direct methods
.method public constructor <init>(Lcom/hozonauto/sr/util/SrUnityHelper;Landroid/os/Handler;)V
    .registers 3

    .line 174
    iput-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    .line 175
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 180
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    .line 181
    sget-object p1, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    const-string v0, "licence onChange"

    invoke-static {p1, v0}, Lcom/hozonauto/commonbase/log/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    :try_start_a
    iget-object p1, p0, Lcom/hozonauto/sr/util/SrUnityHelper$LicenceContentObserver;->this$0:Lcom/hozonauto/sr/util/SrUnityHelper;

    invoke-virtual {p1}, Lcom/hozonauto/sr/util/SrUnityHelper;->setLicensePlate()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_f} :catch_10

    goto :goto_2b

    :catch_10
    move-exception p1

    .line 185
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LicenceContentObserver onChange exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/hozonauto/commonbase/log/LogUtils;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2b
    return-void
.end method
