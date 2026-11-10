.class Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugUtilHolder;
.super Ljava/lang/Object;
.source "SrEnvDebugUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrEnvDebugUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SrEnvDebugUtilHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/sr/util/SrEnvDebugUtil;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/sr/util/SrEnvDebugUtil;-><init>(Lcom/hozonauto/sr/util/SrEnvDebugUtil$1;)V

    sput-object v0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugUtilHolder;->sInstance:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/sr/util/SrEnvDebugUtil;
    .registers 1

    .line 41
    sget-object v0, Lcom/hozonauto/sr/util/SrEnvDebugUtil$SrEnvDebugUtilHolder;->sInstance:Lcom/hozonauto/sr/util/SrEnvDebugUtil;

    return-object v0
.end method
