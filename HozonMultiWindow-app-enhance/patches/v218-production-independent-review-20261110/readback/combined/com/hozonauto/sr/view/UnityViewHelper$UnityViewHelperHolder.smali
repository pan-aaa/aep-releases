.class Lcom/hozonauto/sr/view/UnityViewHelper$UnityViewHelperHolder;
.super Ljava/lang/Object;
.source "UnityViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/view/UnityViewHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UnityViewHelperHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/sr/view/UnityViewHelper;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 353
    new-instance v0, Lcom/hozonauto/sr/view/UnityViewHelper;

    invoke-direct {v0}, Lcom/hozonauto/sr/view/UnityViewHelper;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/view/UnityViewHelper$UnityViewHelperHolder;->sInstance:Lcom/hozonauto/sr/view/UnityViewHelper;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/sr/view/UnityViewHelper;
    .registers 1

    .line 351
    sget-object v0, Lcom/hozonauto/sr/view/UnityViewHelper$UnityViewHelperHolder;->sInstance:Lcom/hozonauto/sr/view/UnityViewHelper;

    return-object v0
.end method
