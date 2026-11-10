.class public Lics/com/runtime/ErrorException;
.super Ljava/lang/Exception;
.source "ErrorException.java"


# instance fields
.field protected args:[Ljava/lang/Object;

.field protected errorCode:Lics/com/runtime/ErrorCode;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 58
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    .line 32
    iput-object v0, p0, Lics/com/runtime/ErrorException;->args:[Ljava/lang/Object;

    return-void
.end method

.method public varargs constructor <init>(Lics/com/runtime/ErrorCode;Ljava/lang/Throwable;[Ljava/lang/Object;)V
    .registers 5

    .line 51
    invoke-virtual {p1, p3}, Lics/com/runtime/ErrorCode;->getAllMessage([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p2, 0x0

    .line 31
    iput-object p2, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    .line 32
    iput-object p2, p0, Lics/com/runtime/ErrorException;->args:[Ljava/lang/Object;

    .line 52
    iput-object p1, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    .line 53
    iput-object p3, p0, Lics/com/runtime/ErrorException;->args:[Ljava/lang/Object;

    return-void
.end method

.method public varargs constructor <init>(Lics/com/runtime/ErrorCode;[Ljava/lang/Object;)V
    .registers 4

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0, p2}, Lics/com/runtime/ErrorException;-><init>(Lics/com/runtime/ErrorCode;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 63
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 31
    iput-object p1, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    .line 32
    iput-object p1, p0, Lics/com/runtime/ErrorException;->args:[Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 68
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    .line 31
    iput-object p1, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    .line 32
    iput-object p1, p0, Lics/com/runtime/ErrorException;->args:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/Object;
    .registers 2

    .line 83
    iget-object v0, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    iget-object v0, v0, Lics/com/runtime/ErrorCode;->code:Ljava/lang/Object;

    return-object v0
.end method

.method public getErrorCode()Lics/com/runtime/ErrorCode;
    .registers 2

    .line 90
    iget-object v0, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .registers 2

    .line 76
    iget-object v0, p0, Lics/com/runtime/ErrorException;->errorCode:Lics/com/runtime/ErrorCode;

    invoke-virtual {v0}, Lics/com/runtime/ErrorCode;->getMessage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
