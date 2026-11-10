.class Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleManagerHolder;
.super Ljava/lang/Object;
.source "FontScaleManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/utils/FontScaleManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FontScaleManagerHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/commonbase/utils/FontScaleManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 24
    new-instance v0, Lcom/hozonauto/commonbase/utils/FontScaleManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/utils/FontScaleManager;-><init>(Lcom/hozonauto/commonbase/utils/FontScaleManager$1;)V

    sput-object v0, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleManagerHolder;->sInstance:Lcom/hozonauto/commonbase/utils/FontScaleManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/commonbase/utils/FontScaleManager;
    .registers 1

    .line 23
    sget-object v0, Lcom/hozonauto/commonbase/utils/FontScaleManager$FontScaleManagerHolder;->sInstance:Lcom/hozonauto/commonbase/utils/FontScaleManager;

    return-object v0
.end method
