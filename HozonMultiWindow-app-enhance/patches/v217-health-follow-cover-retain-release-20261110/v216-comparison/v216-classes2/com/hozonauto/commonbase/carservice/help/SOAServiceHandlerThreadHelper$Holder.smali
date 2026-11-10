.class Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper$Holder;
.super Ljava/lang/Object;
.source "SOAServiceHandlerThreadHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper$Holder;->sInstance:Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;
    .registers 1

    .line 18
    sget-object v0, Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper$Holder;->sInstance:Lcom/hozonauto/commonbase/carservice/help/SOAServiceHandlerThreadHelper;

    return-object v0
.end method
