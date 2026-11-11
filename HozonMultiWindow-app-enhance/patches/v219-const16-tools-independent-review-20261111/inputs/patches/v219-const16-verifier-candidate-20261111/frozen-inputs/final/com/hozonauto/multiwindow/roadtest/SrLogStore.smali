.class public final Lcom/hozonauto/multiwindow/roadtest/SrLogStore;
.super Ljava/lang/Object;
.source "SrLogStore.java"


# static fields
.field private static final AGE:J = 0xf731400L

.field private static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown"

.field private static final MAX_CREATE_CONFLICTS:I = 0x20

.field private static final MAX_FILES:I = 0x5

.field private static final VOLUME:J = 0x989680L

.field private static cleanupDeletedBytes:J

.field private static cleanupDeletedFiles:J

.field private static cleanupFailures:J

.field private static lockContentions:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized append(Ljava/lang/String;)V
    .registers 23

    move-object/from16 v0, p0

    const-class v1, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;

    monitor-enter v1

    .line 75
    :try_start_5
    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v2, :cond_319

    if-nez v0, :cond_d

    goto/16 :goto_319

    .line 76
    :cond_d
    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_31b

    .line 80
    :try_start_f
    new-instance v4, Ljava/io/File;

    const-string v5, "/storage/emulated/0/Download/zq-log/Mutwindown"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    .line 81
    invoke-static {v4}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkDirectory(Ljava/io/File;)V

    .line 82
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_32

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-eqz v5, :cond_2a

    goto :goto_32

    :cond_2a
    new-instance v0, Ljava/io/IOException;

    const-string v4, "mkdir_failed"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_32
    :goto_32
    invoke-static {v4}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkDirectory(Ljava/io/File;)V

    .line 84
    new-instance v5, Ljava/io/File;

    const-string v6, ".sr_full_log.lock"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 85
    invoke-static {v4, v5}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkPath(Ljava/io/File;Ljava/io/File;)V
    :try_end_3f
    .catchall {:try_start_f .. :try_end_3f} :catchall_268

    .line 86
    :try_start_3f
    new-instance v6, Ljava/io/RandomAccessFile;

    const-string v7, "rw"

    invoke-direct {v6, v5, v7}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_46
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_3f .. :try_end_46} :catch_229
    .catchall {:try_start_3f .. :try_end_46} :catchall_268

    .line 87
    :try_start_46
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v5
    :try_end_4e
    .catchall {:try_start_46 .. :try_end_4e} :catchall_21e

    .line 88
    if-nez v5, :cond_97

    .line 89
    :try_start_50
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->lockBusy()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_211

    .line 140
    if-eqz v5, :cond_58

    :try_start_55
    invoke-virtual {v5}, Ljava/nio/channels/FileLock;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_21e

    :cond_58
    :try_start_58
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5b
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_58 .. :try_end_5b} :catch_229
    .catchall {:try_start_58 .. :try_end_5b} :catchall_268

    .line 147
    :try_start_5b
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_95

    .line 148
    const-string v0, "sr_cleanup_success"

    const-string v2, "sr_cleanup"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "operation=delete result=success deleted_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " deleted_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " cleanup_failures="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_95
    .catchall {:try_start_5b .. :try_end_95} :catchall_31b

    .line 90
    :cond_95
    monitor-exit v1

    return-void

    .line 92
    :cond_97
    :try_start_97
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 93
    const-string v8, "SR"

    const-wide/32 v9, 0x40000

    const-wide/32 v11, 0x989680

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    invoke-static {v7, v8, v0, v9}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v0

    .line 94
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 95
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v10

    .line 97
    if-eqz v10, :cond_209

    .line 98
    array-length v13, v10

    const/4 v14, 0x0

    move v15, v14

    :goto_cc
    if-ge v15, v13, :cond_fb

    move-wide/from16 v16, v11

    aget-object v11, v10, v15

    .line 99
    invoke-static {v4, v11}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v12

    if-nez v12, :cond_d9

    goto :goto_f6

    .line 100
    :cond_d9
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v18

    cmp-long v12, v18, v16

    if-gtz v12, :cond_f3

    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v18

    sub-long v18, v7, v18

    const-wide/32 v20, 0xf731400

    cmp-long v12, v18, v20

    if-lez v12, :cond_ef

    goto :goto_f3

    .line 102
    :cond_ef
    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f6

    .line 101
    :cond_f3
    :goto_f3
    invoke-static {v4, v11}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    .line 98
    :goto_f6
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v11, v16

    goto :goto_cc

    .line 104
    :cond_fb
    move-wide/from16 v16, v11

    new-instance v7, Lcom/hozonauto/multiwindow/roadtest/SrLogStore$1;

    invoke-direct {v7}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore$1;-><init>()V

    invoke-static {v9, v7}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 111
    :goto_105
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x5

    if-le v7, v8, :cond_119

    .line 112
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    invoke-static {v4, v7}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    .line 113
    invoke-interface {v9, v14}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_105

    .line 115
    :cond_119
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const/4 v10, 0x1

    if-eqz v7, :cond_122

    const/4 v7, 0x0

    goto :goto_12d

    :cond_122
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v10

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    .line 116
    :goto_12d
    if-eqz v7, :cond_13d

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v11

    array-length v13, v0

    move-wide/from16 v18, v11

    int-to-long v10, v13

    add-long v11, v18, v10

    cmp-long v10, v11, v16

    if-lez v10, :cond_1b7

    .line 118
    :cond_13d
    :goto_13d
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    if-lt v7, v8, :cond_150

    .line 119
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    invoke-static {v4, v7}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    .line 120
    invoke-interface {v9, v14}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_13d

    .line 122
    :cond_150
    nop

    .line 124
    :goto_151
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyyMMdd-HHmmss"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 125
    if-nez v14, :cond_168

    const-string v8, ""

    goto :goto_18b

    :cond_168
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "-"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%02d"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v9, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 126
    :goto_18b
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "sr_full_log_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".txt"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    invoke-static {v4, v9}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 128
    invoke-virtual {v9}, Ljava/io/File;->createNewFile()Z

    move-result v7

    if-eqz v7, :cond_1e7

    move-object v7, v9

    .line 133
    :cond_1b7
    invoke-static {v4, v7}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 134
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v8, 0x1

    invoke-direct {v4, v7, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1c0
    .catchall {:try_start_97 .. :try_end_1c0} :catchall_211

    :try_start_1c0
    invoke-virtual {v4, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1c3
    .catchall {:try_start_1c0 .. :try_end_1c3} :catchall_1dc

    :try_start_1c3
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_1c6
    .catchall {:try_start_1c3 .. :try_end_1c6} :catchall_211

    .line 136
    :try_start_1c6
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-static {v0, v7, v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLogSR(Ljava/lang/String;J)V
    :try_end_1d1
    .catchall {:try_start_1c6 .. :try_end_1d1} :catchall_1d2

    .line 139
    goto :goto_1d3

    .line 137
    :catchall_1d2
    move-exception v0

    .line 140
    :goto_1d3
    if-eqz v5, :cond_1d8

    :try_start_1d5
    invoke-virtual {v5}, Ljava/nio/channels/FileLock;->close()V
    :try_end_1d8
    .catchall {:try_start_1d5 .. :try_end_1d8} :catchall_21e

    :cond_1d8
    :try_start_1d8
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1db
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_1d8 .. :try_end_1db} :catch_229
    .catchall {:try_start_1d8 .. :try_end_1db} :catchall_268

    .line 142
    goto :goto_22d

    .line 134
    :catchall_1dc
    move-exception v0

    move-object v7, v0

    :try_start_1de
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_1e1
    .catchall {:try_start_1de .. :try_end_1e1} :catchall_1e2

    goto :goto_1e6

    :catchall_1e2
    move-exception v0

    :try_start_1e3
    invoke-virtual {v7, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1e6
    throw v7

    .line 129
    :cond_1e7
    const/4 v8, 0x1

    add-int/lit8 v14, v14, 0x1

    const/16 v7, 0x20

    if-ge v14, v7, :cond_1f0

    .line 131
    goto/16 :goto_151

    .line 130
    :cond_1f0
    new-instance v0, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "create_conflict_limit conflicts="

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_209
    new-instance v0, Ljava/io/IOException;

    const-string v4, "list_failed"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_211
    .catchall {:try_start_1e3 .. :try_end_211} :catchall_211

    .line 86
    :catchall_211
    move-exception v0

    move-object v4, v0

    if-eqz v5, :cond_21d

    :try_start_215
    invoke-virtual {v5}, Ljava/nio/channels/FileLock;->close()V
    :try_end_218
    .catchall {:try_start_215 .. :try_end_218} :catchall_219

    goto :goto_21d

    :catchall_219
    move-exception v0

    :try_start_21a
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21d
    :goto_21d
    throw v4
    :try_end_21e
    .catchall {:try_start_21a .. :try_end_21e} :catchall_21e

    :catchall_21e
    move-exception v0

    move-object v4, v0

    :try_start_220
    invoke-virtual {v6}, Ljava/io/RandomAccessFile;->close()V
    :try_end_223
    .catchall {:try_start_220 .. :try_end_223} :catchall_224

    goto :goto_228

    :catchall_224
    move-exception v0

    :try_start_225
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_228
    throw v4
    :try_end_229
    .catch Ljava/nio/channels/OverlappingFileLockException; {:try_start_225 .. :try_end_229} :catch_229
    .catchall {:try_start_225 .. :try_end_229} :catchall_268

    .line 140
    :catch_229
    move-exception v0

    .line 141
    :try_start_22a
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->lockBusy()V
    :try_end_22d
    .catchall {:try_start_22a .. :try_end_22d} :catchall_268

    .line 147
    :goto_22d
    :try_start_22d
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_2db

    .line 148
    const-string v0, "sr_cleanup_success"

    const-string v2, "sr_cleanup"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "operation=delete result=success deleted_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " deleted_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " cleanup_failures="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_264
    invoke-static {v0, v2, v3}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_267
    .catchall {:try_start_22d .. :try_end_267} :catchall_31b

    goto :goto_2db

    .line 143
    :catchall_268
    move-exception v0

    .line 144
    :try_start_269
    const-string v4, "sr_io_error"

    const-string v5, "sr_error"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "operation=append result=failed type="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " detail="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 145
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " sr_send_not_aborted=true"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-static {v4, v5, v0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2a3
    .catchall {:try_start_269 .. :try_end_2a3} :catchall_2dd

    .line 147
    :try_start_2a3
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    cmp-long v0, v4, v2

    if-eqz v0, :cond_2db

    .line 148
    const-string v0, "sr_cleanup_success"

    const-string v2, "sr_cleanup"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "operation=delete result=success deleted_files="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " deleted_bytes="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " cleanup_failures="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2da
    .catchall {:try_start_2a3 .. :try_end_2da} :catchall_31b

    goto :goto_264

    .line 152
    :cond_2db
    :goto_2db
    monitor-exit v1

    return-void

    .line 147
    :catchall_2dd
    move-exception v0

    :try_start_2de
    sget-wide v4, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    cmp-long v2, v4, v2

    if-eqz v2, :cond_318

    .line 148
    const-string v2, "sr_cleanup_success"

    const-string v3, "sr_cleanup"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "operation=delete result=success deleted_files="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " deleted_bytes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " cleanup_failures="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    :cond_318
    throw v0
    :try_end_319
    .catchall {:try_start_2de .. :try_end_319} :catchall_31b

    .line 75
    :cond_319
    :goto_319
    monitor-exit v1

    return-void

    .line 74
    :catchall_31b
    move-exception v0

    :try_start_31c
    monitor-exit v1
    :try_end_31d
    .catchall {:try_start_31c .. :try_end_31d} :catchall_31b

    throw v0
.end method

.method private static checkDirectory(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 25
    return-void

    .line 24
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string v0, "redirected_directory"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static checkPath(Ljava/io/File;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkDirectory(Ljava/io/File;)V

    .line 29
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 30
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    .line 32
    return-void

    .line 31
    :cond_20
    new-instance p0, Ljava/io/IOException;

    const-string p1, "redirected_file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static deleteManaged(Ljava/io/File;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    nop

    .line 45
    const-wide/16 v0, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 46
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 47
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    .line 48
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_25

    .line 49
    nop

    .line 50
    const/4 v2, 0x1

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    add-long/2addr v5, v0

    sput-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedFiles:J

    .line 51
    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    add-long/2addr v5, v3

    sput-wide v5, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupDeletedBytes:J

    .line 53
    nop

    .line 59
    return-void

    .line 48
    :cond_25
    new-instance p0, Ljava/io/IOException;

    const-string v3, "managed_delete_failed"

    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_2d
    new-instance p0, Ljava/io/IOException;

    const-string v3, "unmanaged_delete_rejected"

    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_35
    .catchall {:try_start_4 .. :try_end_35} :catchall_35

    .line 53
    :catchall_35
    move-exception p0

    if-nez v2, :cond_6d

    .line 54
    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    add-long/2addr v2, v0

    sput-wide v2, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "operation=delete result=failed path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " cleanup_failures="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->cleanupFailures:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " sr_send_not_aborted=true"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sr_cleanup_error"

    const-string v1, "sr_cleanup"

    invoke-static {v0, v1, p1}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :cond_6d
    throw p0
.end method

.method private static lockBusy()V
    .registers 4

    .line 62
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->lockContentions:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->lockContentions:J

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "operation=append result=skipped reason=lock_busy lock_contentions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-wide v1, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->lockContentions:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sr_send_not_aborted=true"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sr_lock_contention"

    const-string v2, "sr_lock"

    invoke-static {v1, v2, v0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method private static owned(Ljava/io/File;Ljava/io/File;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/SrLogStore;->checkDirectory(Ljava/io/File;)V

    .line 69
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sr_full_log_[0-9_-]+\\.txt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 70
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 71
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    const/4 p0, 0x1

    goto :goto_38

    :cond_37
    const/4 p0, 0x0

    .line 69
    :goto_38
    return p0
.end method

.method private static receipt(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 36
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 39
    :cond_9
    goto :goto_b

    .line 37
    :catchall_a
    move-exception p0

    .line 40
    :goto_b
    return-void
.end method
