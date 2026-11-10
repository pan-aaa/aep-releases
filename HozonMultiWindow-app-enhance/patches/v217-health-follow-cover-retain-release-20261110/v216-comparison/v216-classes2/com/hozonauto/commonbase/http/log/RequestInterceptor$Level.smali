.class public final enum Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;
.super Ljava/lang/Enum;
.source "RequestInterceptor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/commonbase/http/log/RequestInterceptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Level"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

.field public static final enum ALL:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

.field public static final enum NONE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

.field public static final enum REQUEST:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

.field public static final enum RESPONSE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 289
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->NONE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    .line 293
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v2, 0x1

    const-string v3, "REQUEST"

    invoke-direct {v0, v3, v2}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->REQUEST:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    .line 297
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v3, 0x2

    const-string v4, "RESPONSE"

    invoke-direct {v0, v4, v3}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->RESPONSE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    .line 301
    new-instance v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v4, 0x3

    const-string v5, "ALL"

    invoke-direct {v0, v5, v4}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->ALL:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v5, 0x4

    new-array v5, v5, [Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    .line 285
    sget-object v6, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->NONE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    aput-object v6, v5, v1

    sget-object v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->REQUEST:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    aput-object v1, v5, v2

    sget-object v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->RESPONSE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    aput-object v1, v5, v3

    aput-object v0, v5, v4

    sput-object v5, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->$VALUES:[Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 285
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;
    .registers 2

    .line 285
    const-class v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;
    .registers 1

    .line 285
    sget-object v0, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->$VALUES:[Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    invoke-virtual {v0}, [Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    return-object v0
.end method
