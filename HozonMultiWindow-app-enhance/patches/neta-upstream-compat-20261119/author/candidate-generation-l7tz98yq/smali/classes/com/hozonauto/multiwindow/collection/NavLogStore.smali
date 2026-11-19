.class final Lcom/hozonauto/multiwindow/collection/NavLogStore;
.super Ljava/lang/Object;
.source "NavLogStore.java"


# static fields
.field static final AGE_MS:J = 0xf731400L

.field static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

.field static final MAX_FILES:I = 0x5

.field static final VOLUME_BYTES:J = 0x989680L


# instance fields
.field private current:Ljava/io/File;

.field private lowSpace:Z

.field private final session:Ljava/lang/String;

.field private volume:J


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    return-void
.end method

.method private static checked(Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 27
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    .line 28
    return-void

    .line 27
    :cond_27
    new-instance p0, Ljava/io/IOException;

    const-string p1, "path_changed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static owned(Ljava/io/File;Ljava/io/File;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "navcollect-[0-9a-f]{32}-[0-9]{8}\\.jsonl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 p0, 0x0

    return p0

    .line 32
    :cond_e
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 33
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method


# virtual methods
.method append(Ljava/lang/String;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    move-object/from16 v1, p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v2, p1

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 38
    array-length v2, v0

    const/16 v3, 0x4000

    if-gt v2, v3, :cond_1e8

    array-length v2, v0

    if-eqz v2, :cond_1e8

    .line 39
    new-instance v2, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    .line 41
    new-instance v4, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e0

    .line 43
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_49

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_41

    goto :goto_49

    :cond_41
    new-instance v0, Ljava/io/IOException;

    const-string v2, "directory_unavailable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 44
    :cond_49
    :goto_49
    invoke-virtual {v4}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    .line 45
    const-wide/32 v5, 0x5f5e100

    cmp-long v5, v2, v5

    const/4 v6, 0x1

    if-ltz v5, :cond_1d6

    iget-boolean v5, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    if-eqz v5, :cond_60

    const-wide/32 v7, 0x8f0d180

    cmp-long v2, v2, v7

    if-ltz v2, :cond_1d6

    .line 48
    :cond_60
    const/4 v2, 0x0

    iput-boolean v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    .line 49
    new-instance v3, Ljava/io/File;

    const-string v5, ".navcollect.lock"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-static {v4, v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 51
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v7, "rw"

    invoke-direct {v5, v3, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 52
    :try_start_74
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v3
    :try_end_7c
    .catchall {:try_start_74 .. :try_end_7c} :catchall_1cb

    .line 53
    if-eqz v3, :cond_1c3

    .line 55
    :try_start_7e
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    .line 56
    if-eqz v7, :cond_1b6

    .line 57
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 59
    array-length v11, v7

    move v12, v2

    :goto_8f
    if-ge v12, v11, :cond_c3

    aget-object v13, v7, v12

    invoke-static {v4, v13}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v14

    if-eqz v14, :cond_c0

    .line 60
    invoke-virtual {v13}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    cmp-long v14, v9, v14

    if-lez v14, :cond_bd

    invoke-virtual {v13}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    sub-long v14, v9, v14

    const-wide/32 v16, 0xf731400

    cmp-long v14, v14, v16

    if-lez v14, :cond_bd

    .line 61
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    move-result v13

    if-eqz v13, :cond_b5

    goto :goto_c0

    :cond_b5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "retention_failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 62
    :cond_bd
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    :cond_c0
    :goto_c0
    add-int/lit8 v12, v12, 0x1

    goto :goto_8f

    .line 64
    :cond_c3
    new-instance v7, Lcom/hozonauto/multiwindow/collection/NavLogStore$1;

    invoke-direct {v7, v1}, Lcom/hozonauto/multiwindow/collection/NavLogStore$1;-><init>(Lcom/hozonauto/multiwindow/collection/NavLogStore;)V

    invoke-static {v8, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 70
    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    const-wide/32 v9, 0x989680

    const/4 v11, 0x0

    if-eqz v7, :cond_ea

    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_e8

    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v12

    array-length v7, v0

    int-to-long v14, v7

    add-long/2addr v12, v14

    cmp-long v7, v12, v9

    if-lez v7, :cond_ea

    :cond_e8
    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 72
    :cond_ea
    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    const/4 v12, 0x4

    if-nez v7, :cond_f1

    move v7, v12

    goto :goto_f2

    :cond_f1
    const/4 v7, 0x5

    .line 73
    :goto_f2
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-le v13, v7, :cond_11b

    .line 74
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/io/File;

    .line 75
    invoke-static {v4, v13}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 76
    iget-object v14, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v13, v14}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_10c

    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    move v7, v12

    .line 77
    :cond_10c
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    move-result v13

    if-eqz v13, :cond_113

    .line 78
    goto :goto_f2

    .line 77
    :cond_113
    new-instance v0, Ljava/io/IOException;

    const-string v2, "rotation_failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_11b
    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-nez v7, :cond_16f

    .line 80
    nop

    :goto_120
    const/16 v7, 0x20

    if-ge v2, v7, :cond_162

    .line 81
    iget-wide v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->volume:J

    const-wide/16 v12, 0x1

    add-long/2addr v7, v12

    iput-wide v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->volume:J

    const-wide/32 v12, 0x5f5e0ff

    cmp-long v7, v7, v12

    if-gtz v7, :cond_15a

    .line 82
    new-instance v7, Ljava/io/File;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v12, "navcollect-%s-%08d.jsonl"

    iget-object v13, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    iget-wide v14, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->volume:J

    .line 83
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    .line 82
    invoke-static {v8, v12, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 84
    invoke-static {v4, v7}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 85
    invoke-virtual {v7}, Ljava/io/File;->createNewFile()Z

    move-result v8

    if-eqz v8, :cond_157

    iput-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    goto :goto_162

    .line 80
    :cond_157
    add-int/lit8 v2, v2, 0x1

    goto :goto_120

    .line 81
    :cond_15a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "volume_exhausted"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_162
    :goto_162
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-eqz v2, :cond_167

    goto :goto_16f

    :cond_167
    new-instance v0, Ljava/io/IOException;

    const-string v2, "name_conflict"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_16f
    :goto_16f
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-static {v4, v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 90
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    array-length v2, v0
    :try_end_17b
    .catchall {:try_start_7e .. :try_end_17b} :catchall_1be

    int-to-long v12, v2

    add-long/2addr v7, v12

    cmp-long v2, v7, v9

    if-gtz v2, :cond_1ae

    .line 91
    :try_start_181
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v4, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {v2, v4, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_188
    .catch Ljava/io/IOException; {:try_start_181 .. :try_end_188} :catch_1aa
    .catchall {:try_start_181 .. :try_end_188} :catchall_1be

    .line 92
    :try_start_188
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 93
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 94
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_195
    .catchall {:try_start_188 .. :try_end_195} :catchall_19f

    .line 95
    :try_start_195
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_198
    .catch Ljava/io/IOException; {:try_start_195 .. :try_end_198} :catch_1aa
    .catchall {:try_start_195 .. :try_end_198} :catchall_1be

    .line 96
    :try_start_198
    invoke-virtual {v3}, Ljava/nio/channels/FileLock;->release()V
    :try_end_19b
    .catchall {:try_start_198 .. :try_end_19b} :catchall_1cb

    .line 97
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    .line 98
    return-void

    .line 91
    :catchall_19f
    move-exception v0

    move-object v4, v0

    :try_start_1a1
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a4
    .catchall {:try_start_1a1 .. :try_end_1a4} :catchall_1a5

    goto :goto_1a9

    :catchall_1a5
    move-exception v0

    :try_start_1a6
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1a9
    throw v4
    :try_end_1aa
    .catch Ljava/io/IOException; {:try_start_1a6 .. :try_end_1aa} :catch_1aa
    .catchall {:try_start_1a6 .. :try_end_1aa} :catchall_1be

    .line 95
    :catch_1aa
    move-exception v0

    :try_start_1ab
    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    throw v0

    .line 90
    :cond_1ae
    new-instance v0, Ljava/io/IOException;

    const-string v2, "volume_budget"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_1b6
    new-instance v0, Ljava/io/IOException;

    const-string v2, "directory_unreadable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1be
    .catchall {:try_start_1ab .. :try_end_1be} :catchall_1be

    .line 96
    :catchall_1be
    move-exception v0

    :try_start_1bf
    invoke-virtual {v3}, Ljava/nio/channels/FileLock;->release()V

    throw v0

    .line 53
    :cond_1c3
    new-instance v0, Ljava/io/IOException;

    const-string v2, "writer_busy"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1cb
    .catchall {:try_start_1bf .. :try_end_1cb} :catchall_1cb

    .line 51
    :catchall_1cb
    move-exception v0

    move-object v2, v0

    :try_start_1cd
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1d0
    .catchall {:try_start_1cd .. :try_end_1d0} :catchall_1d1

    goto :goto_1d5

    :catchall_1d1
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d5
    throw v2

    .line 46
    :cond_1d6
    iput-boolean v6, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    new-instance v0, Ljava/io/IOException;

    const-string v2, "low_space"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 42
    :cond_1e0
    new-instance v0, Ljava/io/IOException;

    const-string v2, "directory_redirected"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 38
    :cond_1e8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "sample_budget"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
