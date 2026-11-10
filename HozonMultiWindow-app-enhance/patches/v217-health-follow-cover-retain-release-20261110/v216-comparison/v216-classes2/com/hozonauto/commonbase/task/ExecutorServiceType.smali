.class public final enum Lcom/hozonauto/commonbase/task/ExecutorServiceType;
.super Ljava/lang/Enum;
.source "ExecutorServiceType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/commonbase/task/ExecutorServiceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum AdasSignal:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum Cache:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum NavCtl:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum Scheduled:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum Search:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum TaskProxy:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

.field public static final enum Tracking:Lcom/hozonauto/commonbase/task/ExecutorServiceType;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .line 11
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v1, 0x0

    const-string v2, "Cache"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Cache:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 12
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v2, 0x1

    const-string v3, "NavCtl"

    invoke-direct {v0, v3, v2}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->NavCtl:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 13
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v3, 0x2

    const-string v4, "Scheduled"

    invoke-direct {v0, v4, v3}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Scheduled:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 14
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v4, 0x3

    const-string v5, "TaskProxy"

    invoke-direct {v0, v5, v4}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->TaskProxy:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 15
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v5, 0x4

    const-string v6, "Search"

    invoke-direct {v0, v6, v5}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Search:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 16
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v6, 0x5

    const-string v7, "AdasSignal"

    invoke-direct {v0, v7, v6}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->AdasSignal:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 17
    new-instance v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v7, 0x6

    const-string v8, "Tracking"

    invoke-direct {v0, v8, v7}, Lcom/hozonauto/commonbase/task/ExecutorServiceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Tracking:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    const/4 v8, 0x7

    new-array v8, v8, [Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    .line 10
    sget-object v9, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Cache:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v9, v8, v1

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->NavCtl:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v1, v8, v2

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Scheduled:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v1, v8, v3

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->TaskProxy:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v1, v8, v4

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->Search:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v1, v8, v5

    sget-object v1, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->AdasSignal:Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    aput-object v1, v8, v6

    aput-object v0, v8, v7

    sput-object v8, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->$VALUES:[Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/commonbase/task/ExecutorServiceType;
    .registers 2

    .line 10
    const-class v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/commonbase/task/ExecutorServiceType;
    .registers 1

    .line 10
    sget-object v0, Lcom/hozonauto/commonbase/task/ExecutorServiceType;->$VALUES:[Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    invoke-virtual {v0}, [Lcom/hozonauto/commonbase/task/ExecutorServiceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/commonbase/task/ExecutorServiceType;

    return-object v0
.end method
