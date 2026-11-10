.class public Lcom/hozonauto/commonbase/utils/XNMmkvUtils;
.super Ljava/lang/Object;
.source "XNMmkvUtils.java"


# static fields
.field private static mInstance:Lcom/hozonauto/commonbase/utils/XNMmkvUtils;


# instance fields
.field protected mKv:Lcom/tencent/mmkv/MMKV;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/hozonauto/commonbase/utils/XNMmkvUtils;
    .registers 1

    .line 38
    sget-object v0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mInstance:Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    if-nez v0, :cond_b

    .line 39
    new-instance v0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mInstance:Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    .line 41
    :cond_b
    sget-object v0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mInstance:Lcom/hozonauto/commonbase/utils/XNMmkvUtils;

    return-object v0
.end method


# virtual methods
.method public getBoolean(Ljava/lang/String;Z)Z
    .registers 4

    .line 65
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->decodeBool(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .registers 4

    .line 57
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->decodeInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 49
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .registers 4

    .line 28
    new-instance v0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils$1;

    invoke-direct {v0, p0, p1}, Lcom/hozonauto/commonbase/utils/XNMmkvUtils$1;-><init>(Lcom/hozonauto/commonbase/utils/XNMmkvUtils;Landroid/content/Context;)V

    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;

    invoke-static {p1, v0, v1}, Lcom/tencent/mmkv/MMKV;->initialize(Landroid/content/Context;Lcom/tencent/mmkv/MMKV$LibLoader;Lcom/tencent/mmkv/MMKVLogLevel;)Ljava/lang/String;

    .line 34
    invoke-static {}, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    return-void
.end method

.method public putBoolean(Ljava/lang/String;Z)V
    .registers 4

    .line 61
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Z)Z

    return-void
.end method

.method public putInt(Ljava/lang/String;I)V
    .registers 4

    .line 53
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;I)Z

    return-void
.end method

.method public putString(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/hozonauto/commonbase/utils/XNMmkvUtils;->mKv:Lcom/tencent/mmkv/MMKV;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/mmkv/MMKV;->encode(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
