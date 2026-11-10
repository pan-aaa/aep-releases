.class public final enum Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
.super Ljava/lang/Enum;
.source "XNNetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "NetworkType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_2G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_3G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_4G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_ETHERNET:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_NO:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_UNKNOWN:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

.field public static final enum NETWORK_WIFI:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;


# instance fields
.field private netName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 62
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v1, 0x0

    const-string v2, "NETWORK_ETHERNET"

    const-string v3, "ETHERNET"

    invoke-direct {v0, v2, v1, v3}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_ETHERNET:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 63
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v2, 0x1

    const-string v3, "NETWORK_WIFI"

    const-string v4, "WIFI"

    invoke-direct {v0, v3, v2, v4}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_WIFI:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 64
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v3, 0x2

    const-string v4, "NETWORK_4G"

    const-string v5, "4G"

    invoke-direct {v0, v4, v3, v5}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_4G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 65
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v4, 0x3

    const-string v5, "NETWORK_3G"

    const-string v6, "3G"

    invoke-direct {v0, v5, v4, v6}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_3G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 66
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v5, 0x4

    const-string v6, "NETWORK_2G"

    const-string v7, "2G"

    invoke-direct {v0, v6, v5, v7}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_2G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 67
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v6, 0x5

    const-string v7, "NETWORK_UNKNOWN"

    const-string v8, "UNKNOWN"

    invoke-direct {v0, v7, v6, v8}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_UNKNOWN:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 68
    new-instance v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v7, 0x6

    const-string v8, "NETWORK_NO"

    const-string v9, "NoNetwork"

    invoke-direct {v0, v8, v7, v9}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_NO:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    const/4 v8, 0x7

    new-array v8, v8, [Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    .line 61
    sget-object v9, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_ETHERNET:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v9, v8, v1

    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_WIFI:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v1, v8, v2

    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_4G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v1, v8, v3

    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_3G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v1, v8, v4

    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_2G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v1, v8, v5

    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_UNKNOWN:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    aput-object v1, v8, v6

    aput-object v0, v8, v7

    sput-object v8, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->$VALUES:[Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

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

    .line 72
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$002(Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->netName:Ljava/lang/String;

    return-object p1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    .registers 2

    .line 61
    const-class v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    .registers 1

    .line 61
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->$VALUES:[Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    invoke-virtual {v0}, [Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0
.end method
