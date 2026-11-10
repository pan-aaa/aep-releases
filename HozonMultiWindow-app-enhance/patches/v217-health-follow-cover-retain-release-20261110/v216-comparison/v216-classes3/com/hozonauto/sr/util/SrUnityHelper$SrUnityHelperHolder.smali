.class Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;
.super Ljava/lang/Object;
.source "SrUnityHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/util/SrUnityHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SrUnityHelperHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/sr/util/SrUnityHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 112
    new-instance v0, Lcom/hozonauto/sr/util/SrUnityHelper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/sr/util/SrUnityHelper;-><init>(Lcom/hozonauto/sr/util/SrUnityHelper$1;)V

    sput-object v0, Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;->sInstance:Lcom/hozonauto/sr/util/SrUnityHelper;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/sr/util/SrUnityHelper;
    .registers 1

    .line 111
    sget-object v0, Lcom/hozonauto/sr/util/SrUnityHelper$SrUnityHelperHolder;->sInstance:Lcom/hozonauto/sr/util/SrUnityHelper;

    return-object v0
.end method
