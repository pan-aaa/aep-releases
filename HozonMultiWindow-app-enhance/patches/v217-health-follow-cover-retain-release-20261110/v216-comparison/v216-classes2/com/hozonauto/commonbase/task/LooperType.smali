.class public final enum Lcom/hozonauto/commonbase/task/LooperType;
.super Ljava/lang/Enum;
.source "LooperType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/commonbase/task/LooperType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum AILAMP:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum AutoSdkSkin:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum BizUILooper:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum CommonBackGroundLooper:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum GroupUploadPosition:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum LbsVideoLooper:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum LocInfoUpdate:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum LogWriter:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum MapInit:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum NMEA:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum NaviController:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum NaviInfoUpload:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum NaviService:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum RouteLooper:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum SENSOR:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum SendLocation:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum TTS:Lcom/hozonauto/commonbase/task/LooperType;

.field public static final enum TextureDecorator:Lcom/hozonauto/commonbase/task/LooperType;


# instance fields
.field private mThreadName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    .line 14
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v1, 0x0

    const-string v2, "MapInit"

    const-string v3, "MapInit_HandlerThread"

    invoke-direct {v0, v2, v1, v3}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->MapInit:Lcom/hozonauto/commonbase/task/LooperType;

    .line 17
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v2, 0x1

    const-string v3, "NMEA"

    const-string v4, "NMEA_HandlerThread"

    invoke-direct {v0, v3, v2, v4}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->NMEA:Lcom/hozonauto/commonbase/task/LooperType;

    .line 19
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v3, 0x2

    const-string v4, "SENSOR"

    const-string v5, "SENSOR_HandlerThread"

    invoke-direct {v0, v4, v3, v5}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->SENSOR:Lcom/hozonauto/commonbase/task/LooperType;

    .line 21
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v4, 0x3

    const-string v5, "LocInfoUpdate"

    const-string v6, "LocInfoUpdate_HandlerThread"

    invoke-direct {v0, v5, v4, v6}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->LocInfoUpdate:Lcom/hozonauto/commonbase/task/LooperType;

    .line 23
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v5, 0x4

    const-string v6, "BizUILooper"

    const-string v7, "BizUILooper_HandlerThread"

    invoke-direct {v0, v6, v5, v7}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->BizUILooper:Lcom/hozonauto/commonbase/task/LooperType;

    .line 25
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v6, 0x5

    const-string v7, "RouteLooper"

    const-string v8, "Route_HandlerThread"

    invoke-direct {v0, v7, v6, v8}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->RouteLooper:Lcom/hozonauto/commonbase/task/LooperType;

    .line 27
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v7, 0x6

    const-string v8, "TextureDecorator"

    const-string v9, "TextureDecorator_HandlerThread"

    invoke-direct {v0, v8, v7, v9}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->TextureDecorator:Lcom/hozonauto/commonbase/task/LooperType;

    .line 29
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/4 v8, 0x7

    const-string v9, "NaviService"

    const-string v10, "AIDL_Navi_HandlerThread"

    invoke-direct {v0, v9, v8, v10}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->NaviService:Lcom/hozonauto/commonbase/task/LooperType;

    .line 32
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v9, 0x8

    const-string v10, "NaviInfoUpload"

    const-string v11, "NaviInfoUpload_HandlerThread"

    invoke-direct {v0, v10, v9, v11}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->NaviInfoUpload:Lcom/hozonauto/commonbase/task/LooperType;

    .line 34
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v10, 0x9

    const-string v11, "LogWriter"

    const-string v12, "log_writer_HandlerThread"

    invoke-direct {v0, v11, v10, v12}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->LogWriter:Lcom/hozonauto/commonbase/task/LooperType;

    .line 36
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v11, 0xa

    const-string v12, "AutoSdkSkin"

    const-string v13, "skin_HandlerThread"

    invoke-direct {v0, v12, v11, v13}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->AutoSdkSkin:Lcom/hozonauto/commonbase/task/LooperType;

    .line 38
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v12, 0xb

    const-string v13, "GroupUploadPosition"

    const-string v14, "group_pload_position_HandlerThread"

    invoke-direct {v0, v13, v12, v14}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->GroupUploadPosition:Lcom/hozonauto/commonbase/task/LooperType;

    .line 40
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v13, 0xc

    const-string v14, "TTS"

    const-string v15, "TTS_HandlerThread"

    invoke-direct {v0, v14, v13, v15}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->TTS:Lcom/hozonauto/commonbase/task/LooperType;

    .line 42
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v14, 0xd

    const-string v15, "NaviController"

    const-string v13, "naviController_HandlerThread"

    invoke-direct {v0, v15, v14, v13}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->NaviController:Lcom/hozonauto/commonbase/task/LooperType;

    .line 44
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v13, 0xe

    const-string v15, "SendLocation"

    const-string v14, "send_location_HandlerThread"

    invoke-direct {v0, v15, v13, v14}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->SendLocation:Lcom/hozonauto/commonbase/task/LooperType;

    .line 46
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v14, 0xf

    const-string v15, "LbsVideoLooper"

    const-string v13, "LbsVideo_HandlerThread"

    invoke-direct {v0, v15, v14, v13}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->LbsVideoLooper:Lcom/hozonauto/commonbase/task/LooperType;

    .line 51
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v13, 0x10

    const-string v15, "CommonBackGroundLooper"

    const-string v14, "CommonBackGround_HandlerThread"

    invoke-direct {v0, v15, v13, v14}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->CommonBackGroundLooper:Lcom/hozonauto/commonbase/task/LooperType;

    .line 53
    new-instance v0, Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v14, 0x11

    const-string v15, "AILAMP"

    const-string v13, "ai_lamp_HandlerThread"

    invoke-direct {v0, v15, v14, v13}, Lcom/hozonauto/commonbase/task/LooperType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/LooperType;->AILAMP:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v13, 0x12

    new-array v13, v13, [Lcom/hozonauto/commonbase/task/LooperType;

    .line 11
    sget-object v15, Lcom/hozonauto/commonbase/task/LooperType;->MapInit:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v15, v13, v1

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->NMEA:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->SENSOR:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v3

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->LocInfoUpdate:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v4

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->BizUILooper:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v5

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->RouteLooper:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v6

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->TextureDecorator:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v7

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->NaviService:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v8

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->NaviInfoUpload:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v9

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->LogWriter:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v10

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->AutoSdkSkin:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v11

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->GroupUploadPosition:Lcom/hozonauto/commonbase/task/LooperType;

    aput-object v1, v13, v12

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->TTS:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v2, 0xc

    aput-object v1, v13, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->NaviController:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v2, 0xd

    aput-object v1, v13, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->SendLocation:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v2, 0xe

    aput-object v1, v13, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->LbsVideoLooper:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v2, 0xf

    aput-object v1, v13, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/LooperType;->CommonBackGroundLooper:Lcom/hozonauto/commonbase/task/LooperType;

    const/16 v2, 0x10

    aput-object v1, v13, v2

    aput-object v0, v13, v14

    sput-object v13, Lcom/hozonauto/commonbase/task/LooperType;->$VALUES:[Lcom/hozonauto/commonbase/task/LooperType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 55
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 56
    iput-object p3, p0, Lcom/hozonauto/commonbase/task/LooperType;->mThreadName:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/commonbase/task/LooperType;
    .registers 2

    .line 11
    const-class v0, Lcom/hozonauto/commonbase/task/LooperType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/commonbase/task/LooperType;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/commonbase/task/LooperType;
    .registers 1

    .line 11
    sget-object v0, Lcom/hozonauto/commonbase/task/LooperType;->$VALUES:[Lcom/hozonauto/commonbase/task/LooperType;

    invoke-virtual {v0}, [Lcom/hozonauto/commonbase/task/LooperType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/commonbase/task/LooperType;

    return-object v0
.end method


# virtual methods
.method public getThreadName()Ljava/lang/String;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/hozonauto/commonbase/task/LooperType;->mThreadName:Ljava/lang/String;

    return-object v0
.end method
