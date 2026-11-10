.class public final enum Lcom/hozonauto/systemuilib/manager/ConnectStatus;
.super Ljava/lang/Enum;
.source "ConnectStatus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/hozonauto/systemuilib/manager/ConnectStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/hozonauto/systemuilib/manager/ConnectStatus;

.field public static final enum BIND_DIED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

.field public static final enum CONNECTED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

.field public static final enum DISCONNECT:Lcom/hozonauto/systemuilib/manager/ConnectStatus;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 4
    new-instance v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    const/4 v1, 0x0

    const-string v2, "CONNECTED"

    invoke-direct {v0, v2, v1}, Lcom/hozonauto/systemuilib/manager/ConnectStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->CONNECTED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    .line 5
    new-instance v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    const/4 v2, 0x1

    const-string v3, "DISCONNECT"

    invoke-direct {v0, v3, v2}, Lcom/hozonauto/systemuilib/manager/ConnectStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->DISCONNECT:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    .line 6
    new-instance v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    const/4 v3, 0x2

    const-string v4, "BIND_DIED"

    invoke-direct {v0, v4, v3}, Lcom/hozonauto/systemuilib/manager/ConnectStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->BIND_DIED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    .line 3
    sget-object v5, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->CONNECTED:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    aput-object v5, v4, v1

    sget-object v1, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->DISCONNECT:Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    aput-object v1, v4, v2

    aput-object v0, v4, v3

    sput-object v4, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->$VALUES:[Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            "$enum$name",
            "$enum$ordinal"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hozonauto/systemuilib/manager/ConnectStatus;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            "name"
        }
    .end annotation

    .line 3
    const-class v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    return-object p0
.end method

.method public static values()[Lcom/hozonauto/systemuilib/manager/ConnectStatus;
    .registers 1

    .line 3
    sget-object v0, Lcom/hozonauto/systemuilib/manager/ConnectStatus;->$VALUES:[Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    invoke-virtual {v0}, [Lcom/hozonauto/systemuilib/manager/ConnectStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/hozonauto/systemuilib/manager/ConnectStatus;

    return-object v0
.end method
