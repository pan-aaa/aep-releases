.class final Lcom/hozonauto/netahome/dockcard/media/PauseBoundaryDiagnostics;
.super Ljava/lang/Object;
.source "PauseBoundaryDiagnostics.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fields(II)Ljava/lang/String;
    .registers 4

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " pause_phase="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " pause_cause="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static valid(II)Z
    .registers 5

    .line 7
    const/4 v0, 0x1

    if-ne p0, v0, :cond_9

    if-lt p1, v0, :cond_9

    const/16 v1, 0x8

    if-le p1, v1, :cond_1b

    :cond_9
    const/4 v1, 0x2

    const/4 v2, 0x3

    if-ne p0, v1, :cond_11

    if-lt p1, v0, :cond_11

    if-le p1, v2, :cond_1b

    :cond_11
    if-ne p0, v2, :cond_1a

    if-ltz p1, :cond_1a

    const/16 p0, 0x11

    if-gt p1, p0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :cond_1b
    :goto_1b
    return v0
.end method
