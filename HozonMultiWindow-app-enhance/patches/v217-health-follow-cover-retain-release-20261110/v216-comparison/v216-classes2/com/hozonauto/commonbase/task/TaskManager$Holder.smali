.class Lcom/hozonauto/commonbase/task/TaskManager$Holder;
.super Ljava/lang/Object;
.source "TaskManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/task/TaskManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Holder"
.end annotation


# static fields
.field private static instance:Lcom/hozonauto/commonbase/task/TaskManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Lcom/hozonauto/commonbase/task/TaskManager;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/commonbase/task/TaskManager;-><init>(Lcom/hozonauto/commonbase/task/TaskManager$1;)V

    sput-object v0, Lcom/hozonauto/commonbase/task/TaskManager$Holder;->instance:Lcom/hozonauto/commonbase/task/TaskManager;

    return-void
.end method

.method static synthetic access$100()Lcom/hozonauto/commonbase/task/TaskManager;
    .registers 1

    .line 34
    sget-object v0, Lcom/hozonauto/commonbase/task/TaskManager$Holder;->instance:Lcom/hozonauto/commonbase/task/TaskManager;

    return-object v0
.end method
