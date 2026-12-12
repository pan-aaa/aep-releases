.class final Lcom/hozonauto/multiwindow/collection/NavLogStore;
.super Ljava/lang/Object;
.source "NavLogStore.java"


# static fields
.field static final DIR:Ljava/lang/String; = "\u7cfb\u7edf\u65e5\u5fd7 MWEnhance\uff08module=nav\uff1b\u5faa\u73af\u7f13\u51b2\uff0c\u4e0d\u4fdd\u8bc1\u957f\u671f\u4fdd\u5b58\uff09"


# instance fields
.field private final session:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    if-eqz p1, :cond_e

    const-string v0, "[0-9a-f]{32}"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 14
    goto :goto_1e

    :cond_e
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :goto_1e
    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    .line 15
    return-void
.end method


# virtual methods
.method declared-synchronized append(Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 18
    if-eqz p1, :cond_5b

    .line 19
    :try_start_3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 20
    array-length v1, v0

    if-eqz v1, :cond_51

    array-length v1, v0

    const/16 v2, 0x4000

    if-gt v1, v2, :cond_51

    .line 21
    nop

    .line 22
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_16
    if-ge v3, v1, :cond_31

    aget-byte v5, v0, v3

    .line 23
    add-int/lit8 v4, v4, 0x1

    const v6, 0x8000

    if-gt v4, v6, :cond_29

    .line 24
    const/16 v6, 0xa

    if-ne v5, v6, :cond_26

    move v4, v2

    .line 22
    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 23
    :cond_29
    new-instance p1, Ljava/io/IOException;

    const-string v0, "sample_line_budget"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 26
    :cond_31
    if-nez v4, :cond_49

    .line 28
    const-string v0, "nav"

    const-string v1, "navcollect"

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v3, v0, v1, p1, v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssSystemLog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Z

    move-result p1
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_59

    if-eqz p1, :cond_41

    .line 30
    monitor-exit p0

    return-void

    .line 29
    :cond_41
    :try_start_41
    new-instance p1, Ljava/io/IOException;

    const-string v0, "system_log_rejected"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 26
    :cond_49
    new-instance p1, Ljava/io/IOException;

    const-string v0, "sample_incomplete_line"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 20
    :cond_51
    new-instance p1, Ljava/io/IOException;

    const-string v0, "sample_budget"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 17
    :catchall_59
    move-exception p1

    goto :goto_63

    .line 18
    :cond_5b
    new-instance p1, Ljava/io/IOException;

    const-string v0, "sample_null"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 17
    :goto_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_41 .. :try_end_64} :catchall_59

    throw p1
.end method

.method declared-synchronized sessionId()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 16
    :try_start_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    .line 16
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
