.class public Lcom/hozonauto/sr/unity/data/UnityConfig;
.super Ljava/lang/Object;
.source "UnityConfig.java"


# static fields
.field public static API_HOST:Ljava/lang/String; = null

.field public static EP32_CHUNDIAN:Ljava/lang/String; = "3000"

.field public static EP32_ZENGCHENG:Ljava/lang/String; = "3001"

.field public static EP36_M01:Ljava/lang/String; = "2004"

.field public static EP36_NORMAL:Ljava/lang/String; = "2000"

.field public static EP36_NORMAL_NOEYEBROW:Ljava/lang/String; = "2002"

.field public static EP36_WINGSPAN:Ljava/lang/String; = "2001"

.field public static EP36_WINGSPAN_NOEYEBROW:Ljava/lang/String; = "2003"

.field public static EP40_SIQU:Ljava/lang/String; = "1000"

.field public static EP40_WINGSPAN:Ljava/lang/String; = "1002"

.field public static EP40_ZENGCHENG:Ljava/lang/String; = "1001"

.field public static EP41_CHUNDIAN:Ljava/lang/String; = "4000"

.field public static EP41_ZENGCHENG:Ljava/lang/String; = "4001"

.field public static isBigCard:I = 0x1

.field public static isCarSettingEnable:Z = false

.field public static isDay:Z = true

.field public static isHasPsd:Z = false

.field public static isParalletOutlet:Z = false

.field public static lidarType:I = 0x0

.field public static themeType:Ljava/lang/String; = null

.field public static vehicleType:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isBigCard()I
    .registers 1

    .line 12
    sget v0, Lcom/hozonauto/sr/unity/data/UnityConfig;->isBigCard:I

    return v0
.end method
