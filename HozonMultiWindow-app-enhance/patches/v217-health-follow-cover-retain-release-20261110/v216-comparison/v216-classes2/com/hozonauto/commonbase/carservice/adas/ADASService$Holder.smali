.class Lcom/hozonauto/commonbase/carservice/adas/ADASService$Holder;
.super Ljava/lang/Object;
.source "ADASService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carservice/adas/ADASService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/commonbase/carservice/adas/ADASService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 41
    new-instance v0, Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/carservice/adas/ADASService;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$Holder;->sInstance:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/commonbase/carservice/adas/ADASService;
    .registers 1

    .line 40
    sget-object v0, Lcom/hozonauto/commonbase/carservice/adas/ADASService$Holder;->sInstance:Lcom/hozonauto/commonbase/carservice/adas/ADASService;

    return-object v0
.end method
