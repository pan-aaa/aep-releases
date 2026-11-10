.class Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$CarLanServiceManagerHolder;
.super Ljava/lang/Object;
.source "CarLanServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CarLanServiceManagerHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 70
    new-instance v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;-><init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$1;)V

    sput-object v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$CarLanServiceManagerHolder;->sInstance:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$700()Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;
    .registers 1

    .line 69
    sget-object v0, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager$CarLanServiceManagerHolder;->sInstance:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    return-object v0
.end method
