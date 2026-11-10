.class Lcom/hozonauto/commonbase/utils/NotificationUtils$NotificationUtilsHolder;
.super Ljava/lang/Object;
.source "NotificationUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/utils/NotificationUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotificationUtilsHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/commonbase/utils/NotificationUtils;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Lcom/hozonauto/commonbase/utils/NotificationUtils;

    invoke-direct {v0}, Lcom/hozonauto/commonbase/utils/NotificationUtils;-><init>()V

    sput-object v0, Lcom/hozonauto/commonbase/utils/NotificationUtils$NotificationUtilsHolder;->sInstance:Lcom/hozonauto/commonbase/utils/NotificationUtils;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/commonbase/utils/NotificationUtils;
    .registers 1

    .line 34
    sget-object v0, Lcom/hozonauto/commonbase/utils/NotificationUtils$NotificationUtilsHolder;->sInstance:Lcom/hozonauto/commonbase/utils/NotificationUtils;

    return-object v0
.end method
