.class Lcom/hozonauto/widget/utils/WidgetLibManager$WidgetLibManagerHolder;
.super Ljava/lang/Object;
.source "WidgetLibManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/widget/utils/WidgetLibManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WidgetLibManagerHolder"
.end annotation


# static fields
.field private static volatile instance:Lcom/hozonauto/widget/utils/WidgetLibManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    new-instance v0, Lcom/hozonauto/widget/utils/WidgetLibManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/widget/utils/WidgetLibManager;-><init>(Lcom/hozonauto/widget/utils/WidgetLibManager$1;)V

    sput-object v0, Lcom/hozonauto/widget/utils/WidgetLibManager$WidgetLibManagerHolder;->instance:Lcom/hozonauto/widget/utils/WidgetLibManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/widget/utils/WidgetLibManager;
    .registers 1

    .line 31
    sget-object v0, Lcom/hozonauto/widget/utils/WidgetLibManager$WidgetLibManagerHolder;->instance:Lcom/hozonauto/widget/utils/WidgetLibManager;

    return-object v0
.end method
