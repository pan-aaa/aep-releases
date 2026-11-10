.class public Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;
.super Ljava/lang/Object;
.source "ChargeSystemPropertyHelper.java"


# static fields
.field private static mBatteryVehicle:I = -0x1

.field private static mCarTypePar:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static isBatteryVehicle(Landroid/content/Context;)Z
    .registers 3

    .line 81
    sget v0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mBatteryVehicle:I

    if-gtz v0, :cond_17

    const/4 v0, -0x1

    const-string v1, "ro.hozon.car.wheeldrive.type"

    .line 82
    invoke-static {p0, v1, v0}, Lcom/hozonauto/libs/carmanager/utils/SystemPropertyUtils;->getInt(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object p0

    sput-object p0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mCarTypePar:Ljava/lang/Integer;

    .line 83
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->matchBatteryVehicle(I)I

    move-result p0

    sput p0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mBatteryVehicle:I

    .line 85
    :cond_17
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "mBatteryVehicle-->"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mBatteryVehicle:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",mCarTypePar-->"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mCarTypePar:Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ChargeSystemPropertyHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    sget p0, Lcom/hozonauto/libs/carmanager/ChargeSystemPropertyHelper;->mBatteryVehicle:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v0, 0x0

    :goto_40
    return v0
.end method

.method private static matchBatteryVehicle(I)I
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p0, :cond_14

    if-eq p0, v1, :cond_13

    if-eq p0, v0, :cond_13

    const/4 v2, 0x3

    if-eq p0, v2, :cond_13

    const/4 v1, 0x4

    if-eq p0, v1, :cond_14

    const/4 v1, 0x5

    if-eq p0, v1, :cond_14

    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    move v0, v1

    :cond_14
    :goto_14
    return v0
.end method
