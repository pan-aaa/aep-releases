.class public Lcom/hozonauto/commonbase/utils/CarConfig;
.super Ljava/lang/Object;
.source "CarConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;
    }
.end annotation


# static fields
.field private static final sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

.field private static sCurCarCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    new-instance v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    const-string v0, "ep40"

    .line 46
    sput-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    return-void
.end method

.method public static getCarType()Ljava/lang/String;
    .registers 1

    .line 49
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    return-object v0
.end method

.method public static getVehicleType()Ljava/lang/String;
    .registers 7

    .line 79
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "ro.hozon.car.door.open.type"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 81
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v2

    const-string v3, "ro.hozon.car.wheeldrive.type"

    invoke-static {v2, v3, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 82
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initData doorType = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " wheelDriveType = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CarConfig"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp40()Z

    move-result v2

    const/4 v4, 0x5

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-nez v2, :cond_61

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp41()Z

    move-result v2

    if-eqz v2, :cond_4b

    goto :goto_61

    .line 100
    :cond_4b
    invoke-static {}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getEyebrowsByInt()I

    move-result v2

    if-ne v0, v6, :cond_59

    if-nez v2, :cond_56

    const-string v0, "3"

    goto :goto_72

    :cond_56
    const-string v0, "5"

    goto :goto_72

    :cond_59
    if-nez v2, :cond_5e

    const-string v0, "2"

    goto :goto_72

    :cond_5e
    const-string v0, "4"

    goto :goto_72

    :cond_61
    :goto_61
    if-ne v0, v6, :cond_66

    const-string v0, "1"

    goto :goto_72

    :cond_66
    if-eqz v1, :cond_70

    if-eq v1, v5, :cond_70

    if-ne v1, v4, :cond_6d

    goto :goto_70

    :cond_6d
    const-string v0, "0"

    goto :goto_72

    :cond_70
    :goto_70
    const-string v0, "0.1"

    .line 121
    :goto_72
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->isEp32()Z

    move-result v2

    if-eqz v2, :cond_84

    if-eqz v1, :cond_82

    if-eq v1, v5, :cond_82

    if-ne v1, v4, :cond_7f

    goto :goto_82

    :cond_7f
    const-string v0, "6"

    goto :goto_84

    :cond_82
    :goto_82
    const-string v0, "7"

    .line 131
    :cond_84
    :goto_84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "vehicleType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static hasPsd()Z
    .registers 3

    const-string v0, "ro.hozon.car.psd"

    const-string v1, ""

    .line 328
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 329
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "psd:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarConfig"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "1"

    .line 330
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x1

    return v0

    :cond_28
    const/4 v0, 0x0

    return v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 11

    .line 206
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/CarConfig;->initCarCode(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_b6

    goto :goto_3c

    :sswitch_14
    const-string v2, "ep41"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    move v1, v6

    goto :goto_3d

    :sswitch_1e
    const-string v2, "ep40"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    move v1, v5

    goto :goto_3d

    :sswitch_28
    const-string v2, "ep36"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    move v1, v3

    goto :goto_3d

    :sswitch_32
    const-string v2, "ep32"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    move v1, v4

    goto :goto_3d

    :cond_3c
    :goto_3c
    const/4 v1, -0x1

    :goto_3d
    const-string v2, "ro.hozon.car.adas.sr"

    const-string v7, "1"

    if-eqz v1, :cond_64

    if-eq v1, v6, :cond_64

    if-eq v1, v4, :cond_56

    if-eq v1, v3, :cond_50

    move v4, v5

    move v8, v4

    move v1, v6

    move v2, v1

    move v3, v2

    move v5, v3

    goto :goto_72

    :cond_50
    move v1, v5

    move v2, v1

    move v3, v6

    move v4, v3

    move v8, v4

    goto :goto_72

    .line 229
    :cond_56
    invoke-static {p0, v2, v7}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-static {v7, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    move v3, v5

    move v8, v3

    move v2, v6

    move v4, v2

    move v5, v4

    goto :goto_72

    .line 218
    :cond_64
    invoke-static {p0, v2, v7}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-static {v7, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    move v1, v5

    move v2, v6

    move v3, v2

    move v4, v3

    move v5, v4

    move v8, v5

    .line 257
    :goto_72
    sget-object v9, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iput-boolean v5, v9, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isAdasEnable:Z

    .line 258
    iput-boolean v6, v9, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isLauncher:Z

    .line 259
    iput-boolean v1, v9, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isSrEnable:Z

    .line 260
    iput-boolean v2, v9, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isFaultEnable:Z

    const-string v1, "ro.hozon.car.adas.ccs.type"

    .line 261
    invoke-static {p0, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    iput-boolean p0, v9, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isCcsEnable:Z

    .line 262
    sget-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iput-boolean v3, p0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isFlcE2EEnable:Z

    .line 263
    iput-boolean v4, p0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isMapFullScreenEnable:Z

    .line 264
    iput-boolean v8, p0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isShowBigCardEnable:Z

    .line 265
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "init ret:"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " config:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    invoke-virtual {v0}, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CarConfig"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    nop

    :sswitch_data_b6
    .sparse-switch
        0x2f944a -> :sswitch_32
        0x2f944e -> :sswitch_28
        0x2f9467 -> :sswitch_1e
        0x2f9468 -> :sswitch_14
    .end sparse-switch
.end method

.method private static initCarCode(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const/4 v0, -0x1

    const-string v1, "ro.hozon.car.code"

    .line 269
    invoke-static {p0, v1, v0}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 270
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v1

    const-string v2, "initCarConfig"

    invoke-virtual {v1, v2, v0}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "carCode:"

    .line 273
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " cacheCode:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-gez p0, :cond_30

    if-ltz v0, :cond_30

    move p0, v0

    goto :goto_3b

    :cond_30
    if-ltz p0, :cond_3b

    if-gez v0, :cond_3b

    .line 277
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    move-result-object v0

    invoke-virtual {v0, v2, p0}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->putInt(Ljava/lang/String;I)V

    :cond_3b
    :goto_3b
    if-eqz p0, :cond_5f

    const/4 v0, 0x2

    if-eq p0, v0, :cond_5a

    const/16 v0, 0x9

    if-eq p0, v0, :cond_55

    const/4 v0, 0x4

    if-eq p0, v0, :cond_50

    const/4 v0, 0x5

    if-eq p0, v0, :cond_4b

    goto :goto_63

    :cond_4b
    const-string p0, "ep32"

    .line 296
    sput-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    goto :goto_63

    :cond_50
    const-string p0, "ep36"

    .line 293
    sput-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    goto :goto_63

    :cond_55
    const-string p0, "ep41"

    .line 299
    sput-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    goto :goto_63

    :cond_5a
    const-string p0, "ep31"

    .line 287
    sput-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    goto :goto_63

    :cond_5f
    const-string p0, "ep40"

    .line 281
    sput-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    :goto_63
    const-string p0, " sCurCarCode:"

    .line 302
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/hozonauto/commonbase/utils/CarConfig;->sCurCarCode:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isCcsEnable()Z
    .registers 1

    .line 160
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isCcsEnable:Z

    return v0
.end method

.method public static isEp32()Z
    .registers 2

    .line 136
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep32"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isEp36()Z
    .registers 2

    .line 74
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep36"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isEp40()Z
    .registers 2

    .line 53
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep40"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isEp40OrEp36()Z
    .registers 2

    .line 61
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep40"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep36"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep41"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_27

    :cond_25
    const/4 v0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 v0, 0x1

    :goto_28
    return v0
.end method

.method public static isEp40OrEp41()Z
    .registers 2

    .line 65
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep40"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep41"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 v0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    :goto_1c
    return v0
.end method

.method public static isEp41()Z
    .registers 2

    .line 57
    invoke-static {}, Lcom/hozonauto/commonbase/utils/CarConfig;->getCarType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ep41"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isFaultEnable()Z
    .registers 1

    .line 156
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isFaultEnable:Z

    return v0
.end method

.method public static isFlcE2EEnable()Z
    .registers 1

    .line 164
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isFlcE2EEnable:Z

    return v0
.end method

.method public static isGTR()Z
    .registers 4

    .line 176
    invoke-static {}, Lcom/hozonauto/commonbase/base/BaseApplication;->getContext()Lcom/hozonauto/commonbase/base/BaseApplication;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "ro.hozon.car.tire.specs"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isGTR:specs="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CarConfig"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    if-ne v0, v2, :cond_29

    const/4 v1, 0x1

    :cond_29
    return v1
.end method

.method public static isHasEyebrows()Z
    .registers 4

    .line 187
    sget-object v0, Lcom/hozonauto/commonbase/base/BaseApplication;->baseApplicationInstace:Lcom/hozonauto/commonbase/base/BaseApplication;

    const/4 v1, 0x0

    const-string v2, "ro.hozon.car.hatch.eyebrows"

    invoke-static {v0, v2, v1}, Lcom/hozonauto/commonbase/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mIsHasEyebrows-->"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CarConfig"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v0, :cond_26

    const/4 v1, 0x1

    :cond_26
    return v1
.end method

.method public static isMapFullScreenEnable()Z
    .registers 1

    .line 168
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isMapFullScreenEnable:Z

    return v0
.end method

.method public static isParallelOutlet()Z
    .registers 4

    const/4 v0, 0x0

    const-string v1, "ro.hozon.car.sales.region"

    .line 307
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "regionType:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CarConfig"

    invoke-static {v3, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v1, :cond_20

    const/4 v0, 0x1

    :cond_20
    return v0
.end method

.method public static isShowBigCardEnable()Z
    .registers 1

    .line 172
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isShowBigCardEnable:Z

    return v0
.end method

.method public static isSrEnable()Z
    .registers 1

    .line 152
    sget-object v0, Lcom/hozonauto/commonbase/utils/CarConfig;->sConfig:Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;

    iget-boolean v0, v0, Lcom/hozonauto/commonbase/utils/CarConfig$Configuration;->isSrEnable:Z

    return v0
.end method

.method public static lidarType()I
    .registers 3

    const-string v0, "ro.hozon.car.adas.lidar.type"

    const/4 v1, 0x0

    .line 317
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 318
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "lidarType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CarConfig"

    invoke-static {v2, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method
