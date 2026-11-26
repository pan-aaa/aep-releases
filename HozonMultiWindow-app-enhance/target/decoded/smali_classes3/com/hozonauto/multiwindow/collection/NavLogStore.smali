.class final Lcom/hozonauto/multiwindow/collection/NavLogStore;
.super Ljava/lang/Object;
.source "NavLogStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;
    }
.end annotation


# static fields
.field static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

.field static final MAX_FILES:I = 0x6

.field private static final MIN_FREE:J = 0x5f5e100L

.field private static final PREFIX:Ljava/lang/String; = "navcollect-v2-"

.field private static final RESUME_FREE:J = 0x8f0d180L

.field static final SEALED_FILES:I = 0x5

.field static final VOLUME_BYTES:J = 0xbebc200L


# instance fields
.field private committedCheckpoint:Ljava/lang/String;

.field private current:Ljava/io/File;

.field private lowSpace:Z

.field private sequence:J

.field private session:Ljava/lang/String;

.field private stateGeneration:J


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->safeSession(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    return-void
.end method

.method private static checked(Ljava/io/File;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 65
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    .line 66
    return-void

    .line 65
    :cond_1d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "path_changed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private checkpoint(Ljava/io/File;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    nop

    .line 42
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-eqz v0, :cond_4c

    .line 43
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 44
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4e

    .line 44
    :cond_44
    new-instance p1, Ljava/io/IOException;

    const-string v0, "managed_corruption"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 42
    :cond_4c
    const-string v0, "none"

    .line 47
    :goto_4e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->ownerFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const/16 v3, 0x80

    invoke-static {p1, v2, v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->smallSignature(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->state(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const/high16 v4, 0x10000

    invoke-static {p1, v3, v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->smallSignature(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 48
    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateBackup(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-static {p1, v3, v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->smallSignature(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    return-object p1
.end method

.method private static line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static managedName(Ljava/io/File;)Z
    .registers 2

    .line 68
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "navcollect-v2-[0-9a-f]{32}-[0-9]{20}\\.jsonl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static owned(Ljava/io/File;Ljava/io/File;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->managedName(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 72
    :cond_8
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1d

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/32 v2, 0xbebc200

    cmp-long p0, p0, v2

    if-gtz p0, :cond_1d

    const/4 v1, 0x1

    :cond_1d
    return v1
.end method

.method private static ownerFile(Ljava/io/File;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    new-instance v0, Ljava/io/File;

    const-string v1, ".navcollect-v2.owner"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    return-object v0
.end method

.method private persist(Ljava/io/File;Ljava/io/File;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->ownerFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 231
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_59

    .line 232
    new-instance v3, Ljava/io/File;

    const-string v5, ".navcollect-v2.owner.tmp"

    invoke-direct {v3, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 233
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    :try_start_1e
    iget-object v6, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_33
    .catchall {:try_start_1e .. :try_end_33} :catchall_4e

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 234
    invoke-virtual {v3, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_59

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_59

    :cond_46
    new-instance v0, Ljava/io/IOException;

    const-string v2, "owner_commit_uncertain"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 233
    :catchall_4e
    move-exception v0

    move-object v2, v0

    :try_start_50
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_58

    :catchall_54
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_58
    throw v2

    .line 236
    :cond_59
    :goto_59
    new-instance v2, Ljava/io/File;

    const-string v3, ".navcollect-v2.state.tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 237
    iget-wide v5, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateGeneration:J

    const-wide/16 v7, 0x1

    add-long v15, v5, v7

    iget-object v9, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    iget-wide v10, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    if-eqz p3, :cond_72

    const-string v3, ""

    goto :goto_76

    :cond_72
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    :goto_76
    move-object v12, v3

    if-eqz p3, :cond_7c

    const-wide/16 v5, 0x0

    goto :goto_80

    :cond_7c
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v5

    :goto_80
    move-wide v13, v5

    invoke-static/range {v9 .. v16}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateBody(Ljava/lang/String;JLjava/lang/String;JJ)Ljava/lang/String;

    move-result-object v3

    .line 238
    move-wide v5, v15

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v2, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    :try_start_8b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "checksum"

    invoke-static {v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v7}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v7}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_b9
    .catchall {:try_start_8b .. :try_end_b9} :catchall_fc

    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V

    .line 239
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->state(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateBackup(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 240
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_d9

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_d1

    goto :goto_d9

    :cond_d1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "state_backup_uncertain"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 241
    :cond_d9
    :goto_d9
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_f0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_e8

    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_e8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "state_commit_uncertain"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 242
    :cond_f0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_f9

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_f9
    iput-wide v5, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateGeneration:J

    .line 243
    return-void

    .line 238
    :catchall_fc
    move-exception v0

    move-object v2, v0

    :try_start_fe
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_101
    .catchall {:try_start_fe .. :try_end_101} :catchall_102

    goto :goto_106

    :catchall_102
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_106
    throw v2
.end method

.method private static readState(Ljava/io/File;)Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    const-string v0, "0"

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_9e

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x10000

    cmp-long v1, v3, v5

    if-lez v1, :cond_16

    goto/16 :goto_9e

    .line 94
    :cond_16
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V

    :try_start_1b
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_20} :catch_9c

    :try_start_20
    invoke-virtual {v1, v3}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_91

    :try_start_23
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_26} :catch_9c

    .line 95
    const-string p0, "owner"

    invoke-virtual {v1, p0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string p0, "active"

    invoke-virtual {v1, p0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string p0, "checksum"

    invoke-virtual {v1, p0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 96
    :try_start_38
    const-string v4, "next"

    invoke-virtual {v1, v4, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v7, "generation"

    invoke-virtual {v1, v7, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    const-string v7, "active_size"

    invoke-virtual {v1, v7, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_56} :catch_8f

    .line 97
    const-string v0, "version"

    invoke-virtual {v1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v11, "2"

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8e

    if-eqz v3, :cond_8e

    const-string v0, "[0-9a-f]{32}"

    invoke-virtual {v3, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8e

    if-eqz v6, :cond_8e

    if-eqz p0, :cond_8e

    const-wide/16 v11, 0x0

    cmp-long v0, v9, v11

    if-gez v0, :cond_79

    goto :goto_8e

    .line 98
    :cond_79
    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateBody(Ljava/lang/String;JLjava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_88

    return-object v2

    .line 99
    :cond_88
    new-instance p0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;

    invoke-direct {p0, v1, v9, v10}, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;-><init>(Ljava/util/Properties;J)V

    return-object p0

    .line 97
    :cond_8e
    :goto_8e
    return-object v2

    .line 96
    :catch_8f
    move-exception v0

    return-object v2

    .line 94
    :catchall_91
    move-exception v0

    move-object p0, v0

    :try_start_93
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_97

    goto :goto_9b

    :catchall_97
    move-exception v0

    :try_start_98
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9b
    throw p0
    :try_end_9c
    .catch Ljava/io/IOException; {:try_start_98 .. :try_end_9c} :catch_9c

    :catch_9c
    move-exception v0

    return-object v2

    .line 93
    :cond_9e
    :goto_9e
    return-object v2
.end method

.method private recover(Ljava/io/File;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v3, 0x0

    iput-object v3, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 148
    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->state(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateBackup(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    new-instance v5, Ljava/util/Properties;

    invoke-direct {v5}, Ljava/util/Properties;-><init>()V

    .line 149
    invoke-static {v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->ownerFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    .line 150
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    const-wide/16 v8, 0x80

    const-string v10, "managed_owner_corruption"

    if-eqz v7, :cond_37

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_31

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v11

    cmp-long v7, v11, v8

    if-gtz v7, :cond_31

    goto :goto_37

    :cond_31
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 153
    :cond_37
    :goto_37
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    const-string v11, "[0-9a-f]{32}"

    const/4 v12, 0x0

    if-eqz v7, :cond_87

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v13

    cmp-long v7, v13, v8

    if-gtz v7, :cond_87

    :try_start_48
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4d} :catch_80

    .line 154
    :try_start_4d
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v8

    long-to-int v8, v8

    new-array v8, v8, [B

    invoke-virtual {v7, v8}, Ljava/io/FileInputStream;->read([B)I

    move-result v9

    .line 155
    new-instance v13, Ljava/lang/String;

    sget-object v14, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v13, v8, v12, v9, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 156
    invoke-virtual {v8, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6f

    .line 157
    iput-object v8, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;
    :try_end_6b
    .catchall {:try_start_4d .. :try_end_6b} :catchall_75

    .line 158
    :try_start_6b
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6e} :catch_80

    goto :goto_87

    .line 156
    :cond_6f
    :try_start_6f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_75

    .line 153
    :catchall_75
    move-exception v0

    move-object v2, v0

    :try_start_77
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_7a
    .catchall {:try_start_77 .. :try_end_7a} :catchall_7b

    goto :goto_7f

    :catchall_7b
    move-exception v0

    :try_start_7c
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7f
    throw v2
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_80} :catch_80

    .line 158
    :catch_80
    move-exception v0

    new-instance v2, Ljava/io/IOException;

    invoke-direct {v2, v10, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 159
    :cond_87
    :goto_87
    invoke-static {v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->readState(Ljava/io/File;)Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;

    move-result-object v0

    invoke-static {v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->readState(Ljava/io/File;)Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;

    move-result-object v4

    .line 160
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    const-string v8, "managed_owner_mismatch"

    const-string v9, "owner"

    if-eqz v7, :cond_c0

    if-eqz v0, :cond_a9

    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    iget-object v10, v0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    invoke-virtual {v10, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ba

    :cond_a9
    if-eqz v4, :cond_c0

    iget-object v7, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    iget-object v10, v4, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    .line 161
    invoke-virtual {v10, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ba

    goto :goto_c0

    .line 162
    :cond_ba
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_c0
    :goto_c0
    if-eqz v0, :cond_dd

    if-eqz v4, :cond_dd

    iget-object v7, v0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    invoke-virtual {v7, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v10, v4, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    invoke-virtual {v10, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d7

    goto :goto_dd

    .line 164
    :cond_d7
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_dd
    :goto_dd
    if-eqz v0, :cond_ed

    if-eqz v4, :cond_ed

    iget-wide v13, v0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->generation:J

    move-wide v15, v13

    iget-wide v12, v4, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->generation:J

    cmp-long v10, v15, v12

    if-ltz v10, :cond_eb

    goto :goto_f1

    :cond_eb
    move-object v0, v4

    goto :goto_f1

    .line 166
    :cond_ed
    if-eqz v0, :cond_f0

    goto :goto_f1

    :cond_f0
    move-object v0, v4

    .line 167
    :goto_f1
    const/4 v4, 0x1

    if-eqz v0, :cond_fc

    iget-object v5, v0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->props:Ljava/util/Properties;

    iget-wide v12, v0, Lcom/hozonauto/multiwindow/collection/NavLogStore$StateData;->generation:J

    iput-wide v12, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->stateGeneration:J

    move v10, v4

    goto :goto_fd

    :cond_fc
    const/4 v10, 0x0

    .line 168
    :goto_fd
    invoke-virtual {v5, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 169
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_111

    if-eqz v0, :cond_111

    invoke-virtual {v0, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_111

    iput-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    .line 170
    :cond_111
    const-string v0, "active"

    invoke-virtual {v5, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 171
    if-eqz v10, :cond_122

    if-eqz v0, :cond_122

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_122

    goto :goto_123

    :cond_122
    const/4 v4, 0x0

    .line 172
    :goto_123
    const-string v9, "navcollect-v2-"

    if-eqz v0, :cond_15f

    const-string v11, "navcollect-v2-[0-9a-f]{32}-[0-9]{20}\\.jsonl"

    invoke-virtual {v0, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_15f

    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v11}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_15f

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget-object v13, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "-"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15f

    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 173
    :cond_15f
    const-wide/16 v11, 0x0

    iput-wide v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    :try_start_163
    const-string v0, "next"

    const-string v13, "0"

    invoke-virtual {v5, v0, v13}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    iput-wide v13, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J
    :try_end_171
    .catch Ljava/lang/Exception; {:try_start_163 .. :try_end_171} :catch_172

    goto :goto_173

    :catch_172
    move-exception v0

    .line 174
    :goto_173
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_28f

    .line 175
    iget-wide v13, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    .line 176
    nop

    .line 177
    array-length v5, v0

    const-wide/16 v15, -0x1

    move-wide/from16 v17, v11

    const/4 v7, 0x0

    move-object v11, v3

    :goto_183
    if-ge v7, v5, :cond_223

    aget-object v12, v0, v7

    invoke-static {v12}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->managedName(Ljava/io/File;)Z

    move-result v19

    if-eqz v19, :cond_20d

    .line 178
    invoke-static {v2, v12}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 179
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v19

    const-string v3, "managed_corruption"

    if-eqz v19, :cond_207

    .line 180
    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v20

    const-wide/32 v22, 0xbebc200

    cmp-long v19, v20, v22

    if-gtz v19, :cond_201

    .line 181
    move-object/from16 v19, v0

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v20

    move/from16 v21, v4

    add-int/lit8 v4, v20, 0x20

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 183
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1c1

    if-eqz v10, :cond_1fb

    :cond_1c1
    iget-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1fb

    .line 184
    :try_start_1c9
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x21

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, 0x35

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    move v2, v5

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    move-object/from16 v20, v6

    move v0, v7

    iget-wide v6, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    cmp-long v6, v4, v6

    if-lez v6, :cond_1ed

    iput-wide v4, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J
    :try_end_1ed
    .catch Ljava/lang/Exception; {:try_start_1c9 .. :try_end_1ed} :catch_1f4

    :cond_1ed
    cmp-long v3, v4, v15

    if-lez v3, :cond_215

    move-wide v15, v4

    move-object v11, v12

    goto :goto_215

    :catch_1f4
    move-exception v0

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_1fb
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 180
    :cond_201
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 179
    :cond_207
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_20d
    move-object/from16 v19, v0

    move/from16 v21, v4

    move v2, v5

    move-object/from16 v20, v6

    move v0, v7

    :cond_215
    :goto_215
    add-int/lit8 v7, v0, 0x1

    move v5, v2

    move-object/from16 v0, v19

    move-object/from16 v6, v20

    move/from16 v4, v21

    const/4 v3, 0x0

    move-object/from16 v2, p1

    goto/16 :goto_183

    .line 188
    :cond_223
    move/from16 v21, v4

    if-eqz v21, :cond_24b

    cmp-long v0, v15, v13

    if-lez v0, :cond_24b

    .line 192
    cmp-long v0, v13, v17

    if-ltz v0, :cond_243

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v13, v2

    if-eqz v0, :cond_243

    const-wide/16 v2, 0x1

    add-long/2addr v13, v2

    cmp-long v0, v15, v13

    if-nez v0, :cond_243

    .line 194
    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 195
    const/4 v12, 0x0

    goto :goto_24d

    .line 193
    :cond_243
    new-instance v0, Ljava/io/IOException;

    const-string v2, "managed_sequence_ambiguity"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 197
    :cond_24b
    move/from16 v12, v21

    :goto_24d
    if-nez v12, :cond_253

    if-eqz v11, :cond_253

    iput-object v11, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 198
    :cond_253
    if-eqz v12, :cond_258

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    .line 199
    :cond_258
    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-eqz v0, :cond_28e

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {v1, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->validBoundary(Ljava/io/File;)J

    move-result-wide v2

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_28e

    .line 200
    new-instance v4, Ljava/io/RandomAccessFile;

    iget-object v0, v1, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    const-string v5, "rw"

    invoke-direct {v4, v0, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_275
    invoke-virtual {v4, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_27f
    .catchall {:try_start_275 .. :try_end_27f} :catchall_283

    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_28e

    :catchall_283
    move-exception v0

    move-object v2, v0

    :try_start_285
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_288
    .catchall {:try_start_285 .. :try_end_288} :catchall_289

    goto :goto_28d

    :catchall_289
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_28d
    throw v2

    .line 202
    :cond_28e
    :goto_28e
    return-void

    .line 174
    :cond_28f
    new-instance v0, Ljava/io/IOException;

    const-string v2, "directory_unreadable"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private rotate(Ljava/io/File;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_b4

    .line 220
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_e
    if-ge v4, v2, :cond_4c

    aget-object v5, v1, v4

    invoke-static {p1, v5}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_49

    .line 221
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "navcollect-v2-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_41

    .line 222
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49

    .line 221
    :cond_41
    new-instance p1, Ljava/io/IOException;

    const-string v0, "managed_owner_mismatch"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 220
    :cond_49
    :goto_49
    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    .line 224
    :cond_4c
    new-instance v1, Lcom/hozonauto/multiwindow/collection/NavLogStore$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/hozonauto/multiwindow/collection/NavLogStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 225
    :goto_58
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x6

    if-lt v1, v2, :cond_77

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_58

    :cond_6f
    new-instance p1, Ljava/io/IOException;

    const-string v0, "rotation_failed"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 226
    :cond_77
    move v0, v3

    :goto_78
    const/16 v1, 0x20

    if-ge v0, v1, :cond_ac

    iget-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    const-wide/16 v4, 0x1

    add-long/2addr v1, v4

    iput-wide v1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sequence:J

    new-instance v4, Ljava/io/File;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "navcollect-v2-%s-%020d.jsonl"

    invoke-static {v5, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1, v4}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    move-result v1

    if-eqz v1, :cond_a9

    iput-object v4, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {p0, p1, v4, v3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->persist(Ljava/io/File;Ljava/io/File;Z)V

    return-void

    :cond_a9
    add-int/lit8 v0, v0, 0x1

    goto :goto_78

    .line 227
    :cond_ac
    new-instance p1, Ljava/io/IOException;

    const-string v0, "name_conflict"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 219
    :cond_b4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "directory_unreadable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static safeSession(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 61
    if-eqz p0, :cond_b

    const-string v0, "[0-9a-f]{32}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_1b

    :cond_b
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :goto_1b
    return-object p0
.end method

.method private seal(Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->persist(Ljava/io/File;Ljava/io/File;Z)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    return-void
.end method

.method private sequenceFor(Ljava/io/File;)J
    .registers 4

    .line 203
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_19

    return-wide v0

    :catch_19
    move-exception p1

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static sha256(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_33

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v5, "%02x"

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_33
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_37
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_37} :catch_38

    return-object p0

    .line 89
    :catch_38
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "sha256_unavailable"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static smallSignature(Ljava/io/File;Ljava/io/File;I)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    .line 27
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_c

    const-string p0, "absent"

    return-object p0

    .line 28
    :cond_c
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    const-string v0, "managed_sidecar_corruption"

    if-eqz p0, :cond_81

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    int-to-long v3, p2

    cmp-long p0, v1, v3

    if-gtz p0, :cond_81

    .line 29
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 30
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 31
    const/16 p1, 0x400

    :try_start_29
    new-array p1, p1, [B

    .line 32
    :goto_2b
    invoke-virtual {v1, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_44

    .line 33
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v3, p2, :cond_3e

    .line 34
    const/4 v3, 0x0

    invoke-virtual {p0, p1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2b

    .line 33
    :cond_3e
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_44
    .catchall {:try_start_29 .. :try_end_44} :catchall_77

    .line 36
    :cond_44
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p2

    int-to-long v0, p2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ":"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p2, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->sha256(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :catchall_77
    move-exception p0

    :try_start_78
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_7c

    goto :goto_80

    :catchall_7c
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_80
    throw p0

    .line 28
    :cond_81
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static state(Ljava/io/File;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/io/File;

    const-string v1, ".navcollect-v2.state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    return-object v0
.end method

.method private static stateBackup(Ljava/io/File;)Ljava/io/File;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/io/File;

    const-string v1, ".navcollect-v2.state.bak"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V

    return-object v0
.end method

.method private static stateBody(Ljava/lang/String;JLjava/lang/String;JJ)Ljava/lang/String;
    .registers 11

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 80
    const-string v1, "version"

    const-string v2, "2"

    invoke-static {v1, v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "owner"

    invoke-static {v1, p0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    const-string p0, "next"

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "active"

    invoke-static {p0, p3}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    const-string p0, "active_size"

    invoke-static {p4, p5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "generation"

    invoke-static {p6, p7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->line(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private validBoundary(Ljava/io/File;)J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 206
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-wide/16 v2, 0x0

    move-wide v4, v2

    move-wide v6, v4

    .line 208
    :cond_d
    :try_start_d
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    const/4 v8, -0x1

    if-eq p1, v8, :cond_34

    const/4 v8, 0x0

    :goto_15
    if-ge v8, p1, :cond_d

    .line 209
    const-wide/16 v9, 0x1

    add-long/2addr v4, v9

    .line 211
    const-wide/32 v9, 0x8000

    cmp-long v9, v4, v9

    if-gtz v9, :cond_2c

    .line 212
    aget-byte v9, v0, v8

    const/16 v10, 0xa

    if-ne v9, v10, :cond_29

    add-long/2addr v6, v4

    move-wide v4, v2

    .line 208
    :cond_29
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    .line 211
    :cond_2c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "managed_line_corruption"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_34
    .catchall {:try_start_d .. :try_end_34} :catchall_38

    .line 214
    :cond_34
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 215
    return-wide v6

    .line 206
    :catchall_38
    move-exception p1

    :try_start_39
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_41

    :catchall_3d
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_41
    throw p1
.end method

.method private static validateRecord([B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    nop

    .line 52
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_5
    if-ge v2, v0, :cond_20

    aget-byte v4, p0, v2

    .line 53
    add-int/lit8 v3, v3, 0x1

    const v5, 0x8000

    if-gt v3, v5, :cond_18

    .line 54
    const/16 v5, 0xa

    if-ne v4, v5, :cond_15

    move v3, v1

    .line 52
    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 53
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string v0, "sample_line_budget"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 56
    :cond_20
    if-nez v3, :cond_23

    .line 57
    return-void

    .line 56
    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string v0, "sample_incomplete_line"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method declared-synchronized append(Ljava/lang/String;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 108
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 109
    array-length v0, p1

    if-eqz v0, :cond_151

    array-length v0, p1

    const/16 v1, 0x4000

    if-gt v0, v1, :cond_151

    .line 110
    invoke-static {p1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->validateRecord([B)V

    .line 111
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_32

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_32

    :cond_2a
    new-instance p1, Ljava/io/IOException;

    const-string v0, "directory_unavailable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 113
    :cond_32
    :goto_32
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_149

    .line 114
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v1

    .line 115
    const-wide/32 v3, 0x5f5e100

    cmp-long v3, v1, v3

    const/4 v4, 0x1

    if-ltz v3, :cond_13f

    iget-boolean v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    if-eqz v3, :cond_4f

    const-wide/32 v5, 0x8f0d180

    cmp-long v1, v1, v5

    if-ltz v1, :cond_13f

    .line 116
    :cond_4f
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    .line 117
    new-instance v2, Ljava/io/File;

    const-string v3, ".navcollect-v2.lock"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checked(Ljava/io/File;Ljava/io/File;)V
    :try_end_5c
    .catchall {:try_start_1 .. :try_end_5c} :catchall_159

    .line 118
    const/4 v3, 0x0

    :try_start_5d
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "rw"

    invoke-direct {v5, v2, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_64} :catch_13b
    .catch Ljava/lang/RuntimeException; {:try_start_5d .. :try_end_64} :catch_137
    .catch Ljava/lang/Error; {:try_start_5d .. :try_end_64} :catch_133
    .catchall {:try_start_5d .. :try_end_64} :catchall_159

    .line 119
    :try_start_64
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v2
    :try_end_6c
    .catchall {:try_start_64 .. :try_end_6c} :catchall_129

    if-eqz v2, :cond_121

    .line 121
    :try_start_6e
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    if-eqz v6, :cond_7e

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checkpoint(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_83

    .line 122
    :cond_7e
    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    .line 123
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->recover(Ljava/io/File;)V

    .line 126
    :cond_83
    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    .line 127
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    const-wide/32 v7, 0xbebc200

    if-eqz v6, :cond_99

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v9

    array-length v6, p1

    int-to-long v11, v6

    add-long/2addr v9, v11

    cmp-long v6, v9, v7

    if-lez v6, :cond_a5

    .line 128
    :cond_99
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-eqz v6, :cond_a2

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {p0, v0, v6}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->seal(Ljava/io/File;Ljava/io/File;)V

    .line 129
    :cond_a2
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->rotate(Ljava/io/File;)V

    .line 131
    :cond_a5
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    if-eqz v6, :cond_10d

    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v9

    array-length v6, p1

    int-to-long v11, v6

    add-long/2addr v9, v11

    cmp-long v6, v9, v7

    if-gtz v6, :cond_10d

    .line 132
    iget-object v6, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 133
    new-instance v8, Ljava/io/FileOutputStream;

    iget-object v9, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {v8, v9, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_c3
    .catchall {:try_start_6e .. :try_end_c3} :catchall_115

    :try_start_c3
    invoke-virtual {v8, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->flush()V

    invoke-virtual {v8}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V
    :try_end_d0
    .catchall {:try_start_c3 .. :try_end_d0} :catchall_103

    :try_start_d0
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V

    .line 134
    iget-object v4, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v8

    sub-long/2addr v8, v6

    array-length p1, p1

    int-to-long v6, p1

    cmp-long p1, v8, v6

    if-nez p1, :cond_fb

    .line 135
    iget-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->current:Ljava/io/File;

    invoke-direct {p0, v0, p1, v1}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->persist(Ljava/io/File;Ljava/io/File;Z)V

    .line 136
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/collection/NavLogStore;->checkpoint(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;
    :try_end_eb
    .catchall {:try_start_d0 .. :try_end_eb} :catchall_115

    .line 138
    :try_start_eb
    invoke-virtual {v2}, Ljava/nio/channels/FileLock;->release()V
    :try_end_ee
    .catch Ljava/io/IOException; {:try_start_eb .. :try_end_ee} :catch_f7
    .catch Ljava/lang/RuntimeException; {:try_start_eb .. :try_end_ee} :catch_f5
    .catchall {:try_start_eb .. :try_end_ee} :catchall_129

    .line 140
    nop

    .line 142
    :try_start_ef
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f2
    .catch Ljava/io/IOException; {:try_start_ef .. :try_end_f2} :catch_13b
    .catch Ljava/lang/RuntimeException; {:try_start_ef .. :try_end_f2} :catch_137
    .catch Ljava/lang/Error; {:try_start_ef .. :try_end_f2} :catch_133
    .catchall {:try_start_ef .. :try_end_f2} :catchall_159

    .line 144
    nop

    .line 145
    monitor-exit p0

    return-void

    .line 140
    :catch_f5
    move-exception p1

    goto :goto_11c

    .line 139
    :catch_f7
    move-exception p1

    :goto_f8
    :try_start_f8
    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    throw p1
    :try_end_fb
    .catchall {:try_start_f8 .. :try_end_fb} :catchall_129

    .line 134
    :cond_fb
    :try_start_fb
    new-instance p1, Ljava/io/IOException;

    const-string v0, "append_uncertain"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_103
    .catchall {:try_start_fb .. :try_end_103} :catchall_115

    .line 133
    :catchall_103
    move-exception p1

    :try_start_104
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_107
    .catchall {:try_start_104 .. :try_end_107} :catchall_108

    goto :goto_10c

    :catchall_108
    move-exception v0

    :try_start_109
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10c
    throw p1

    .line 131
    :cond_10d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "volume_budget"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_115
    .catchall {:try_start_109 .. :try_end_115} :catchall_115

    .line 138
    :catchall_115
    move-exception p1

    :try_start_116
    invoke-virtual {v2}, Ljava/nio/channels/FileLock;->release()V
    :try_end_119
    .catch Ljava/io/IOException; {:try_start_116 .. :try_end_119} :catch_11f
    .catch Ljava/lang/RuntimeException; {:try_start_116 .. :try_end_119} :catch_11b
    .catchall {:try_start_116 .. :try_end_119} :catchall_129

    .line 140
    nop

    .line 141
    :try_start_11a
    throw p1

    .line 140
    :catch_11b
    move-exception p1

    :goto_11c
    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    throw p1

    .line 139
    :catch_11f
    move-exception p1

    goto :goto_f8

    .line 119
    :cond_121
    new-instance p1, Ljava/io/IOException;

    const-string v0, "writer_busy"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_129
    .catchall {:try_start_11a .. :try_end_129} :catchall_129

    .line 118
    :catchall_129
    move-exception p1

    :try_start_12a
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_12d
    .catchall {:try_start_12a .. :try_end_12d} :catchall_12e

    goto :goto_132

    :catchall_12e
    move-exception v0

    :try_start_12f
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_132
    throw p1
    :try_end_133
    .catch Ljava/io/IOException; {:try_start_12f .. :try_end_133} :catch_13b
    .catch Ljava/lang/RuntimeException; {:try_start_12f .. :try_end_133} :catch_137
    .catch Ljava/lang/Error; {:try_start_12f .. :try_end_133} :catch_133
    .catchall {:try_start_12f .. :try_end_133} :catchall_159

    .line 144
    :catch_133
    move-exception p1

    :try_start_134
    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    throw p1

    .line 143
    :catch_137
    move-exception p1

    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    throw p1

    .line 142
    :catch_13b
    move-exception p1

    iput-object v3, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->committedCheckpoint:Ljava/lang/String;

    throw p1

    .line 115
    :cond_13f
    iput-boolean v4, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->lowSpace:Z

    new-instance p1, Ljava/io/IOException;

    const-string v0, "low_space"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 113
    :cond_149
    new-instance p1, Ljava/io/IOException;

    const-string v0, "directory_unavailable"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 109
    :cond_151
    new-instance p1, Ljava/io/IOException;

    const-string v0, "sample_budget"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 107
    :catchall_159
    move-exception p1

    monitor-exit p0
    :try_end_15b
    .catchall {:try_start_134 .. :try_end_15b} :catchall_159

    throw p1
.end method

.method declared-synchronized sessionId()Ljava/lang/String;
    .registers 7

    monitor-enter p0

    .line 103
    :try_start_1
    new-instance v0, Ljava/io/File;

    const-string v1, "/storage/emulated/0/Download/zq-log/Mutwindown/nav-collection"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, ".navcollect-v2.owner"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_62

    .line 104
    :try_start_f
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x80

    cmp-long v0, v2, v4

    if-gtz v0, :cond_5e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_29
    .catchall {:try_start_f .. :try_end_29} :catchall_5d

    :goto_29
    :try_start_29
    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_3d

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x80

    if-gt v3, v4, :cond_3d

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_3c
    .catchall {:try_start_29 .. :try_end_3c} :catchall_53

    goto :goto_29

    :cond_3d
    :try_start_3d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[0-9a-f]{32}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;
    :try_end_52
    .catchall {:try_start_3d .. :try_end_52} :catchall_5d

    goto :goto_5e

    :catchall_53
    move-exception v0

    :try_start_54
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5c

    :catchall_58
    move-exception v1

    :try_start_59
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5c
    throw v0
    :try_end_5d
    .catchall {:try_start_59 .. :try_end_5d} :catchall_5d

    :catchall_5d
    move-exception v0

    .line 105
    :cond_5e
    :goto_5e
    :try_start_5e
    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/NavLogStore;->session:Ljava/lang/String;
    :try_end_60
    .catchall {:try_start_5e .. :try_end_60} :catchall_62

    monitor-exit p0

    return-object v0

    .line 102
    :catchall_62
    move-exception v0

    :try_start_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_62

    throw v0
.end method
