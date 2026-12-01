.class public final Lcom/hozonauto/netahome/dockcard/media/sources/MusicHostAccess;
.super Ljava/lang/Object;
.source "MusicHostAccess.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static drawableName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 11
    const-string v0, "dock_card_button_cycle_loop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 12
    const-string v0, "dock_card_button_random_loop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 13
    const-string v0, "dock_card_button_single_loop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1a

    .line 14
    :cond_19
    return-object p0

    .line 13
    :cond_1a
    :goto_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_ep32"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static open(Ljava/lang/Object;II)V
    .registers 7

    .line 17
    const/4 v0, -0x1

    if-ne p2, v0, :cond_47

    .line 20
    nop

    .line 21
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "openMusicApp"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 23
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4 .. :try_end_21} :catch_2c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4 .. :try_end_21} :catch_23

    .line 32
    nop

    .line 33
    return-void

    .line 30
    :catch_23
    move-exception p0

    .line 31
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Selected music host ABI differs"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 25
    :catch_2c
    move-exception p0

    .line 26
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 27
    instance-of p1, p0, Ljava/lang/RuntimeException;

    if-nez p1, :cond_44

    .line 28
    instance-of p1, p0, Ljava/lang/Error;

    if-eqz p1, :cond_3c

    check-cast p0, Ljava/lang/Error;

    throw p0

    .line 29
    :cond_3c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "OEM music entry failed"

    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 27
    :cond_44
    check-cast p0, Ljava/lang/RuntimeException;

    throw p0

    .line 18
    :cond_47
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "This base has no typed music-page entry"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
