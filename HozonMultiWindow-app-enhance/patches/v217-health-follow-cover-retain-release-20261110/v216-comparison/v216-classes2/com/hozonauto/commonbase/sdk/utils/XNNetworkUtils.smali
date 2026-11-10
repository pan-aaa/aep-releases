.class public Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;
.super Ljava/lang/Object;
.source "XNNetworkUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$OnNetworkStatusChangedListener;,
        Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkChangedReceiver;,
        Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    }
.end annotation


# static fields
.field private static mType:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType; = null

.field private static sNetworkStrong:Z = false

.field private static sSignalPower:I = 0x0

.field private static sTboxSignalType:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method static synthetic access$200()Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    .registers 1

    .line 39
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->mType:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0
.end method

.method static synthetic access$202(Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;)Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    .registers 1

    .line 39
    sput-object p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->mType:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object p0
.end method

.method static synthetic access$300()I
    .registers 1

    .line 39
    sget v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sTboxSignalType:I

    return v0
.end method

.method static synthetic access$302(I)I
    .registers 1

    .line 39
    sput p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sTboxSignalType:I

    return p0
.end method

.method static synthetic access$400()I
    .registers 1

    .line 39
    sget v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sSignalPower:I

    return v0
.end method

.method static synthetic access$402(I)I
    .registers 1

    .line 39
    sput p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sSignalPower:I

    return p0
.end method

.method static synthetic access$500()Z
    .registers 1

    .line 39
    sget-boolean v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sNetworkStrong:Z

    return v0
.end method

.method static synthetic access$502(Z)Z
    .registers 1

    .line 39
    sput-boolean p0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->sNetworkStrong:Z

    return p0
.end method

.method private static getActiveNetworkInfo()Landroid/net/NetworkInfo;
    .registers 2

    .line 137
    invoke-static {}, Lcom/hozonauto/commonbase/utils/XNContextUtils;->getContext()Landroid/app/Application;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    if-nez v0, :cond_10

    const/4 v0, 0x0

    return-object v0

    .line 141
    :cond_10
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    return-object v0
.end method

.method public static getNetworkType()Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;
    .registers 3

    .line 161
    invoke-static {}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_57

    .line 162
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_57

    .line 163
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_16

    .line 164
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_WIFI:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 165
    :cond_16
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v1

    if-nez v1, :cond_54

    .line 166
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getSubtype()I

    move-result v1

    packed-switch v1, :pswitch_data_5a

    .line 192
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getSubtypeName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TD-SCDMA"

    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_51

    const-string v1, "WCDMA"

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_51

    const-string v1, "CDMA2000"

    .line 195
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49

    goto :goto_51

    .line 189
    :pswitch_40
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_4G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 185
    :pswitch_43
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_3G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 173
    :pswitch_46
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_2G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 198
    :cond_49
    sget-object v1, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_UNKNOWN:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    invoke-static {v1, v0}, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->access$002(Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;Ljava/lang/String;)Ljava/lang/String;

    .line 199
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_UNKNOWN:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 196
    :cond_51
    :goto_51
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_3G:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 203
    :cond_54
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_NO:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    .line 206
    :cond_57
    sget-object v0, Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;->NETWORK_NO:Lcom/hozonauto/commonbase/sdk/utils/XNNetworkUtils$NetworkType;

    return-object v0

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_46
        :pswitch_46
        :pswitch_43
        :pswitch_46
        :pswitch_43
        :pswitch_43
        :pswitch_46
        :pswitch_43
        :pswitch_43
        :pswitch_43
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_43
        :pswitch_43
        :pswitch_46
        :pswitch_43
        :pswitch_40
    .end packed-switch
.end method
