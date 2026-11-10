.class Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$NavigationHelperHolder;
.super Ljava/lang/Object;
.source "LeftCardWarnViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NavigationHelperHolder"
.end annotation


# static fields
.field private static final sInstance:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 178
    new-instance v0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    invoke-direct {v0}, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;-><init>()V

    sput-object v0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$NavigationHelperHolder;->sInstance:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    return-void
.end method

.method static synthetic access$000()Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;
    .registers 1

    .line 177
    sget-object v0, Lcom/hozonauto/sr/view/LeftCardWarnViewHelper$NavigationHelperHolder;->sInstance:Lcom/hozonauto/sr/view/LeftCardWarnViewHelper;

    return-object v0
.end method
