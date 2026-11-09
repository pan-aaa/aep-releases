.class public Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;
.super Ljava/lang/Object;
.source "RoadTestLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;
    }
.end annotation


# static fields
.field private static final DIR:Ljava/lang/String; = "/storage/emulated/0/Download/zq-log/Mutwindown"

.field private static final HEADER:Ljava/lang/String; = "# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output"

.field private static final MAX_BYTES:J = 0x989680L

.field private static final MAX_CREATE_CONFLICTS:I = 0x20

.field private static final MAX_FILES:I = 0x2

.field private static sDiagnosticRotations:J

.field private static sGateLast:Ljava/lang/String;

.field private static sGateLoggedAtNs:J

.field private static sLogFailures:J

.field private static sLogFallbackAtNs:J

.field private static sLogFallbackAttempted:Z

.field private static sLogLastFailure:Ljava/lang/String;

.field private static sLogLockContentions:J

.field private static sLogReportedFailures:J

.field private static final sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static final sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

.field private static sSrLastPath:Ljava/lang/String;

.field private static final sTicks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    .line 34
    const-string v0, ""

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 42
    const-string v0, "none"

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 45
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>(Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 46
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>(Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 47
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>(Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    .line 48
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>(Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;)V

    sput-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B
    .registers 11

    .line 275
    const-string v0, "unknown"

    if-nez p1, :cond_5

    move-object p1, v0

    .line 276
    :cond_5
    if-nez p2, :cond_8

    move-object p2, v0

    .line 278
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x80

    const/4 v2, 0x0

    if-gt v0, v1, :cond_1a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p3, :cond_18

    goto :goto_1a

    :cond_18
    move v0, v2

    goto :goto_1b

    :cond_1a
    :goto_1a
    const/4 v0, 0x1

    .line 279
    :goto_1b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 280
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {p3, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p2, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 281
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, " | "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v4, 0xa

    const/16 v5, 0x20

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const/16 v6, 0xd

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 282
    nop

    .line 283
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 284
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " [truncated]\n"

    if-eqz v0, :cond_85

    move-object p2, p1

    goto :goto_87

    :cond_85
    const-string p2, "\n"

    :goto_87
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 285
    array-length p2, p0

    if-gt p2, p3, :cond_99

    return-object p0

    .line 286
    :cond_99
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    array-length p2, p2

    sub-int/2addr p3, p2

    .line 287
    invoke-static {v2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 289
    :goto_a5
    if-lez p2, :cond_b0

    aget-byte p3, p0, p2

    and-int/lit16 p3, p3, 0xc0

    if-ne p3, v1, :cond_b0

    add-int/lit8 p2, p2, -0x1

    goto :goto_a5

    .line 290
    :cond_b0
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 291
    array-length p3, p1

    add-int/2addr p3, p2

    new-array p3, p3, [B

    .line 292
    invoke-static {p0, v2, p3, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 293
    array-length p0, p1

    invoke-static {p1, v2, p3, p2, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 294
    return-object p3
.end method

.method private static checkPath(Ljava/io/File;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 232
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 233
    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_23

    .line 234
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    .line 236
    return-void

    .line 235
    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string p1, "log_path_redirect"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static compareVolumes(Ljava/io/File;Ljava/io/File;)I
    .registers 6

    .line 246
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 247
    if-nez v0, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :cond_1a
    return v0
.end method

.method private static deleteManaged(Ljava/io/File;Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 252
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 253
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 254
    return-void

    .line 253
    :cond_10
    new-instance p0, Ljava/io/IOException;

    const-string p1, "managed_delete_failed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 252
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "unmanaged_delete_rejected"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8

    .line 257
    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    .line 258
    const-string v0, "lock_contention"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    add-long/2addr v0, v2

    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    .line 259
    :cond_14
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    .line 261
    :try_start_16
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 262
    sget-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    if-eqz v2, :cond_2a

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x3b9aca00

    cmp-long v2, v2, v4

    if-gez v2, :cond_2a

    return-void

    .line 263
    :cond_2a
    const/4 v2, 0x1

    sput-boolean v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAttempted:Z

    .line 264
    sput-wide v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFallbackAtNs:J

    .line 265
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 267
    const-string v1, "RoadTestLog"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | ssLog | reason="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " failures="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " lock_contentions="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " error="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 269
    if-nez p1, :cond_79

    const-string p1, "none"

    goto :goto_81

    :cond_79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_81
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 267
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8c
    .catchall {:try_start_16 .. :try_end_8c} :catchall_8d

    .line 271
    goto :goto_8e

    .line 270
    :catchall_8d
    move-exception p0

    .line 272
    :goto_8e
    return-void
.end method

.method private static owned(Ljava/io/File;Ljava/io/File;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mutwindown-[0-9]{8}-[0-9]{4}(?:-(?:0[1-9]|[1-9][0-9]+))?\\.log"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 240
    const/4 p0, 0x0

    return p0

    .line 241
    :cond_e
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 242
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private static declared-synchronized snapshot()Ljava/lang/String;
    .registers 2

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 103
    const/4 v1, 0x1

    :try_start_4
    invoke-static {v1}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot(Z)Ljava/lang/String;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_a

    monitor-exit v0

    return-object v1

    .line 103
    :catchall_a
    move-exception v1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v1
.end method

.method private static declared-synchronized snapshot(Z)Ljava/lang/String;
    .registers 5

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 107
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " snapshot_source=RoadTestReceiver.static_cache snapshot_atomic=false vehicle_truth=unknown state_domain=normalized state_authority=DrivingStatusHelper normalized_enum=DrivingStatusHelper_0..4 active=2 paused=3 pilot="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nnp="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "pilot_raw"

    .line 111
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "pilot_normalized"

    .line 112
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_raw"

    .line 113
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v3, "nnp_normalized"

    .line 114
    invoke-virtual {v2, v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->snapshot(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " lcc="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " nnpIcon="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " adas="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sAdasAlwaysOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " srlog="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " naming="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNamingMode:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " swap="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSwapSide:Z

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_9c
    .catchall {:try_start_3 .. :try_end_9c} :catchall_9e

    .line 107
    monitor-exit v0

    return-object p0

    .line 106
    :catchall_9e
    move-exception p0

    :try_start_9f
    monitor-exit v0
    :try_end_a0
    .catchall {:try_start_9f .. :try_end_a0} :catchall_9e

    throw p0
.end method

.method public static declared-synchronized ssDiagnosticCounters()[J
    .registers 5

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 38
    const/4 v1, 0x3

    :try_start_4
    new-array v1, v1, [J

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    const/4 v4, 0x1

    aput-wide v2, v1, v4

    sget-wide v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    const/4 v4, 0x2

    aput-wide v2, v1, v4
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_19

    monitor-exit v0

    return-object v1

    .line 38
    :goto_17
    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_19

    throw v1

    :catchall_19
    move-exception v1

    goto :goto_17
.end method

.method public static declared-synchronized ssLog(Ljava/lang/String;Ljava/lang/String;)V
    .registers 25

    const-class v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v1

    .line 121
    :try_start_3
    const-string v2, "directory_create"
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_2c9

    .line 125
    :try_start_5
    new-instance v0, Ljava/io/File;

    const-string v3, "/storage/emulated/0/Download/zq-log/Mutwindown"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_22

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_22

    .line 127
    invoke-static {v2, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_2bb

    .line 128
    monitor-exit v1

    return-void

    .line 130
    :cond_22
    :try_start_22
    const-string v2, "lock_path_check"

    .line 131
    new-instance v3, Ljava/io/File;

    const-string v5, ".mutwindown.lock"

    invoke-direct {v3, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b3

    .line 133
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2b3

    .line 134
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_53

    goto/16 :goto_2b3

    .line 138
    :cond_53
    const-string v2, "lock_open"

    .line 139
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "rw"

    invoke-direct {v5, v3, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_5c
    .catchall {:try_start_22 .. :try_end_5c} :catchall_2bb

    .line 140
    :try_start_5c
    const-string v2, "lock_acquire"

    .line 141
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v6
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_2a4

    .line 142
    if-nez v6, :cond_77

    .line 143
    :try_start_68
    const-string v0, "lock_contention"

    invoke-static {v0, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6d
    .catchall {:try_start_68 .. :try_end_6d} :catchall_294

    .line 220
    if-eqz v6, :cond_72

    :try_start_6f
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_72
    .catchall {:try_start_6f .. :try_end_72} :catchall_2a4

    .line 222
    :cond_72
    :try_start_72
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_2bb

    .line 144
    monitor-exit v1

    return-void

    .line 146
    :cond_77
    :try_start_77
    const-string v2, "log_path_check"

    .line 147
    invoke-static {v0, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 148
    const-string v2, "log_prepare"

    .line 149
    const-string v3, "# Mutwindown rolling log v1 | rotation=2 files | max_bytes=10000000 | line=timestamp | tag | params | output\n"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 150
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v7, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    .line 151
    array-length v8, v3

    int-to-long v8, v8

    const-wide/32 v10, 0x989680

    sub-long v8, v10, v8

    const-wide/32 v12, 0x8000

    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    .line 152
    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    sget-wide v14, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogReportedFailures:J

    cmp-long v9, v12, v14

    if-eqz v9, :cond_e3

    .line 155
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " [ssLog_recovered failures="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " lock_contentions="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-wide v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLockContentions:J

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " last="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v12, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogLastFailure:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, "]"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_e5

    :cond_e3
    const-string v9, ""

    :goto_e5
    sget-object v12, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v12}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    .line 156
    array-length v12, v9

    sub-int/2addr v8, v12

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    invoke-static {v7, v12, v13, v8}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->boundedLine(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)[B

    move-result-object v7

    .line 157
    array-length v8, v9

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v8, :cond_110

    .line 159
    array-length v8, v7

    array-length v14, v9

    add-int/2addr v8, v14

    new-array v14, v8, [B

    .line 160
    array-length v15, v7

    sub-int/2addr v15, v13

    invoke-static {v7, v12, v14, v12, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 161
    array-length v7, v7

    sub-int/2addr v7, v13

    array-length v15, v9

    invoke-static {v9, v12, v14, v7, v15}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 162
    sub-int/2addr v8, v13

    const/16 v7, 0xa

    aput-byte v7, v14, v8

    .line 163
    move-object v7, v14

    .line 165
    :cond_110
    const-string v2, "log_rotate"

    .line 166
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    .line 167
    if-eqz v8, :cond_28c

    .line 168
    nop

    .line 169
    array-length v9, v8

    move v14, v12

    move v15, v14

    :goto_11c
    if-ge v14, v9, :cond_13f

    move-wide/from16 v16, v10

    aget-object v10, v8, v14

    .line 170
    invoke-static {v0, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v11

    if-nez v11, :cond_129

    goto :goto_13a

    .line 171
    :cond_129
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v18

    cmp-long v11, v18, v16

    if-lez v11, :cond_135

    .line 172
    invoke-static {v0, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    goto :goto_13a

    .line 174
    :cond_135
    add-int/lit8 v11, v15, 0x1

    aput-object v10, v8, v15

    move v15, v11

    .line 169
    :goto_13a
    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v10, v16

    goto :goto_11c

    .line 178
    :cond_13f
    move-wide/from16 v16, v10

    move v9, v12

    :goto_142
    if-ge v9, v15, :cond_167

    .line 179
    nop

    .line 180
    add-int/lit8 v10, v9, 0x1

    move v14, v9

    move v11, v10

    :goto_149
    if-ge v11, v15, :cond_15b

    .line 181
    aget-object v12, v8, v11

    aget-object v4, v8, v14

    invoke-static {v12, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->compareVolumes(Ljava/io/File;Ljava/io/File;)I

    move-result v4

    if-gez v4, :cond_156

    move v14, v11

    .line 180
    :cond_156
    add-int/lit8 v11, v11, 0x1

    const/4 v4, 0x0

    const/4 v12, 0x0

    goto :goto_149

    .line 183
    :cond_15b
    aget-object v4, v8, v9

    .line 184
    aget-object v11, v8, v14

    aput-object v11, v8, v9

    .line 185
    aput-object v4, v8, v14

    .line 178
    move v9, v10

    const/4 v4, 0x0

    const/4 v12, 0x0

    goto :goto_142

    .line 187
    :cond_167
    const/4 v4, 0x0

    .line 188
    :goto_168
    sub-int v9, v15, v4

    const/4 v10, 0x2

    if-le v9, v10, :cond_176

    add-int/lit8 v9, v4, 0x1

    aget-object v4, v8, v4

    invoke-static {v0, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    move v4, v9

    goto :goto_168

    .line 189
    :cond_176
    nop

    .line 190
    add-int/lit8 v9, v15, -0x1

    :goto_179
    if-lt v9, v4, :cond_19e

    .line 191
    aget-object v14, v8, v9

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v19

    .line 192
    array-length v14, v7

    const-wide/16 v21, 0x0

    int-to-long v11, v14

    add-long v11, v19, v11

    cmp-long v14, v19, v21

    if-nez v14, :cond_18e

    array-length v14, v3

    int-to-long v13, v14

    goto :goto_190

    :cond_18e
    move-wide/from16 v13, v21

    :goto_190
    add-long/2addr v11, v13

    cmp-long v11, v11, v16

    if-gtz v11, :cond_19a

    .line 193
    aget-object v9, v8, v9

    .line 194
    move-object/from16 v18, v9

    goto :goto_1a2

    .line 190
    :cond_19a
    add-int/lit8 v9, v9, -0x1

    const/4 v13, 0x1

    goto :goto_179

    :cond_19e
    const-wide/16 v21, 0x0

    const/16 v18, 0x0

    .line 197
    :goto_1a2
    if-nez v18, :cond_23f

    .line 199
    :goto_1a4
    sub-int v9, v15, v4

    if-lt v9, v10, :cond_1b1

    add-int/lit8 v9, v4, 0x1

    aget-object v4, v8, v4

    invoke-static {v0, v4}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->deleteManaged(Ljava/io/File;Ljava/io/File;)V

    move v4, v9

    goto :goto_1a4

    .line 200
    :cond_1b1
    const/4 v4, 0x0

    .line 202
    :goto_1b2
    new-instance v8, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyyMMdd-HHmm"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v8, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    .line 203
    if-nez v4, :cond_1c9

    const-string v9, ""

    goto :goto_1ec

    :cond_1c9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "-"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "%02d"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v10, v11, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 204
    :goto_1ec
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "mutwindown-"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".log"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    invoke-static {v0, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 206
    invoke-virtual {v10}, Ljava/io/File;->createNewFile()Z

    move-result v8

    if-eqz v8, :cond_21f

    sget-wide v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    const-wide/16 v11, 0x1

    add-long/2addr v8, v11

    sput-wide v8, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sDiagnosticRotations:J

    goto :goto_241

    .line 207
    :cond_21f
    add-int/lit8 v4, v4, 0x1

    const/16 v8, 0x20

    if-ge v4, v8, :cond_226

    .line 209
    goto :goto_1b2

    .line 208
    :cond_226
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "create_conflict_limit conflicts="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 197
    :cond_23f
    move-object/from16 v10, v18

    .line 211
    :goto_241
    const-string v2, "log_write"

    .line 212
    invoke-static {v0, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->checkPath(Ljava/io/File;Ljava/io/File;)V

    .line 213
    invoke-static {v0, v10}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->owned(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_284

    .line 214
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v8

    cmp-long v0, v8, v21

    if-nez v0, :cond_256

    const/4 v12, 0x1

    goto :goto_257

    :cond_256
    const/4 v12, 0x0

    .line 215
    :goto_257
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v0, 0x1

    invoke-direct {v4, v10, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_25d
    .catchall {:try_start_77 .. :try_end_25d} :catchall_294

    .line 216
    if-eqz v12, :cond_262

    :try_start_25f
    invoke-virtual {v4, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 217
    :cond_262
    invoke-virtual {v4, v7}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_265
    .catchall {:try_start_25f .. :try_end_265} :catchall_279

    .line 218
    :try_start_265
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 219
    const-string v2, "lock_release"
    :try_end_26a
    .catchall {:try_start_265 .. :try_end_26a} :catchall_294

    .line 220
    if-eqz v6, :cond_26f

    :try_start_26c
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V

    .line 221
    :cond_26f
    const-string v2, "lock_close"
    :try_end_271
    .catchall {:try_start_26c .. :try_end_271} :catchall_2a4

    .line 222
    :try_start_271
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    .line 223
    sget-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogFailures:J

    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sLogReportedFailures:J
    :try_end_278
    .catchall {:try_start_271 .. :try_end_278} :catchall_2bb

    .line 227
    goto :goto_2c7

    .line 215
    :catchall_279
    move-exception v0

    move-object v3, v0

    :try_start_27b
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_27e
    .catchall {:try_start_27b .. :try_end_27e} :catchall_27f

    goto :goto_283

    :catchall_27f
    move-exception v0

    :try_start_280
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_283
    throw v3

    .line 213
    :cond_284
    new-instance v0, Ljava/io/IOException;

    const-string v3, "unmanaged_append_rejected"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_28c
    new-instance v0, Ljava/io/IOException;

    const-string v3, "list_failed"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_294
    .catchall {:try_start_280 .. :try_end_294} :catchall_294

    .line 141
    :catchall_294
    move-exception v0

    move-object v3, v2

    move-object v2, v0

    if-eqz v6, :cond_2a1

    :try_start_299
    invoke-virtual {v6}, Ljava/nio/channels/FileLock;->close()V
    :try_end_29c
    .catchall {:try_start_299 .. :try_end_29c} :catchall_29d

    goto :goto_2a1

    :catchall_29d
    move-exception v0

    :try_start_29e
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a1
    :goto_2a1
    throw v2
    :try_end_2a2
    .catchall {:try_start_29e .. :try_end_2a2} :catchall_2a2

    .line 139
    :catchall_2a2
    move-exception v0

    goto :goto_2a6

    :catchall_2a4
    move-exception v0

    move-object v3, v2

    :goto_2a6
    move-object v2, v0

    :try_start_2a7
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2aa
    .catchall {:try_start_2a7 .. :try_end_2aa} :catchall_2ab

    goto :goto_2af

    :catchall_2ab
    move-exception v0

    :try_start_2ac
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2af
    throw v2
    :try_end_2b0
    .catchall {:try_start_2ac .. :try_end_2b0} :catchall_2b0

    .line 224
    :catchall_2b0
    move-exception v0

    move-object v2, v3

    goto :goto_2bc

    .line 135
    :cond_2b3
    :goto_2b3
    :try_start_2b3
    const-string v0, "lock_path_redirect"

    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2b9
    .catchall {:try_start_2b3 .. :try_end_2b9} :catchall_2bb

    .line 136
    monitor-exit v1

    return-void

    .line 224
    :catchall_2bb
    move-exception v0

    .line 225
    :goto_2bc
    :try_start_2bc
    instance-of v3, v0, Ljava/nio/channels/OverlappingFileLockException;

    if-eqz v3, :cond_2c3

    .line 226
    const-string v2, "lock_contention"

    goto :goto_2c4

    :cond_2c3
    nop

    .line 225
    :goto_2c4
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->logFailure(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2c7
    .catchall {:try_start_2bc .. :try_end_2c7} :catchall_2c9

    .line 228
    :goto_2c7
    monitor-exit v1

    return-void

    .line 120
    :catchall_2c9
    move-exception v0

    :try_start_2ca
    monitor-exit v1
    :try_end_2cb
    .catchall {:try_start_2ca .. :try_end_2cb} :catchall_2c9

    throw v0
.end method

.method public static ssLogBroadcast(Ljava/lang/String;)V
    .registers 3

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cmd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p0, :cond_f

    const-string p0, "unknown"

    :cond_f
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=RoadTestReceiver.onReceive phase=received result=pending"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 307
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 306
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    return-void
.end method

.method public static ssLogBroadcastResult(Ljava/lang/String;)V
    .registers 4

    .line 311
    const-string v0, "swap"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "adas_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "adas_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 312
    const-string v0, "lcc_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "lcc_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "srlog_off"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 313
    const-string v0, "srlog_on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "naming_next"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_43

    :cond_41
    const/4 v0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 v0, 0x1

    .line 314
    :goto_44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cmd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p0, :cond_54

    const-string v2, "unknown"

    goto :goto_55

    :cond_54
    move-object v2, p0

    :goto_55
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " source=RoadTestReceiver.onReceive phase=return_reached result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 316
    if-nez p0, :cond_64

    const-string p0, "ignored_missing_command"

    goto :goto_6b

    :cond_64
    if-eqz v0, :cond_69

    const-string p0, "handler_returned"

    goto :goto_6b

    :cond_69
    const-string p0, "ignored_unknown_command"

    :goto_6b
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " effect_applied=unknown rendered=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 317
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 314
    const-string v0, "bc"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    return-void
.end method

.method public static declared-synchronized ssLogGate(Ljava/lang/String;)V
    .registers 10

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 336
    if-nez p0, :cond_7

    .line 337
    monitor-exit v0

    return-void

    .line 340
    :cond_7
    :try_start_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 341
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    const/4 v2, 0x1

    .line 342
    :cond_26
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 343
    if-nez v2, :cond_39

    sget-wide v5, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLoggedAtNs:J
    :try_end_2e
    .catchall {:try_start_7 .. :try_end_2e} :catchall_be

    sub-long v5, v3, v5

    const-wide/32 v7, 0x3b9aca00

    cmp-long v2, v5, v7

    if-gez v2, :cond_39

    monitor-exit v0

    return-void

    .line 344
    :cond_39
    :try_start_39
    sput-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLast:Ljava/lang/String;

    .line 345
    sput-wide v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sGateLoggedAtNs:J

    .line 346
    sget v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpState:I

    .line 347
    sget v2, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sPilotState:I

    .line 348
    sget-boolean v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sLccBandOn:Z

    .line 349
    sget-boolean v4, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sNnpIconOn:Z

    .line 351
    const/4 v5, 0x2

    if-ne v1, v5, :cond_4b

    .line 352
    const-string v5, "r1"

    goto :goto_65

    .line 353
    :cond_4b
    if-ne v2, v5, :cond_52

    if-eqz v3, :cond_52

    .line 354
    const-string v5, "r2"

    goto :goto_65

    .line 355
    :cond_52
    const/4 v5, 0x3

    if-ne v1, v5, :cond_5a

    if-eqz v4, :cond_5a

    .line 356
    const-string v5, "r3"

    goto :goto_65

    .line 357
    :cond_5a
    if-ne v2, v5, :cond_63

    if-eqz v3, :cond_63

    if-eqz v4, :cond_63

    .line 358
    const-string v5, "r4"

    goto :goto_65

    .line 360
    :cond_63
    const-string v5, "none"

    .line 362
    :goto_65
    const-string v6, "gate"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "pilot="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " lcc="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " nnp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nnpIcon="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " override="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " phase=pre_send consumer=unknown"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 363
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 362
    invoke-static {v6, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_bd
    .catchall {:try_start_39 .. :try_end_bd} :catchall_be

    .line 365
    goto :goto_bf

    .line 364
    :catchall_be
    move-exception p0

    .line 366
    :goto_bf
    monitor-exit v0

    return-void
.end method

.method public static ssLogIcons(Z)V
    .registers 3

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "requested_adas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hide7types_requested="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    xor-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " phase=refresh_returned visible_actual=unknown consumer=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 331
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 330
    const-string v0, "icons"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    return-void
.end method

.method public static ssLogNaming(I)V
    .registers 3

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->ssModeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=ssNextNamingMode result=ssRefresh_returned rendered=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 326
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 325
    const-string v0, "naming"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    return-void
.end method

.method public static ssLogSR(Ljava/lang/String;J)V
    .registers 7

    .line 370
    if-nez p0, :cond_3

    .line 371
    return-void

    .line 374
    :cond_3
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_61

    const-string v1, " bytes="

    const-string v2, "srfile"

    if-nez v0, :cond_30

    .line 375
    :try_start_f
    sput-object p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sSrLastPath:Ljava/lang/String;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "volume path="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    return-void

    .line 379
    :cond_30
    invoke-static {v2}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssTick(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "path="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " gate="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_60
    .catchall {:try_start_f .. :try_end_60} :catchall_61

    .line 384
    :cond_60
    goto :goto_62

    .line 383
    :catchall_61
    move-exception p0

    .line 385
    :goto_62
    return-void
.end method

.method public static ssLogSwap(Z)V
    .registers 3

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "side="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " source=ssApplySwap action=hozon.intent.action.setBounds level=3 result=sendBroadcast_returned bounds_applied=unknown"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "swap"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    return-void
.end method

.method public static ssLogSwitch(Ljava/lang/String;Z)V
    .registers 4

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " requested="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "switch"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    return-void
.end method

.method public static ssLogSwitchInt(Ljava/lang/String;I)V
    .registers 4

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " requested="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " source=SharedPreferences.Editor.apply result=returned disk_persisted=unknown band_update=next_valid_SR_frame immediate_display=false rendered=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "switch"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    return-void
.end method

.method public static declared-synchronized ssState(Ljava/lang/String;I)V
    .registers 11

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 76
    :try_start_3
    const-string v1, "DrivingStatusHelper.updatePilotState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 77
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_raw"

    goto :goto_36

    .line 78
    :cond_10
    const-string v1, "DrivingStatusHelper.updatePilotState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 79
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sPilotNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "pilot_normalized"

    goto :goto_36

    .line 80
    :cond_1d
    const-string v1, "DrivingStatusHelper.updateNnpState.raw"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 81
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpRaw:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_raw"

    goto :goto_36

    .line 82
    :cond_2a
    const-string v1, "DrivingStatusHelper.updateNnpState.normalized"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b8

    .line 83
    sget-object v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sNnpNormalized:Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;

    const-string v2, "nnp_normalized"

    .line 87
    :goto_36
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 88
    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    if-eqz v5, :cond_51

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, p1, :cond_51

    iget-object v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 89
    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4f

    goto :goto_51

    :cond_4f
    const/4 v5, 0x0

    goto :goto_52

    :cond_51
    :goto_51
    const/4 v5, 0x1

    .line 90
    :goto_52
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    .line 91
    iput-object p0, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    .line 92
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    .line 93
    if-nez v5, :cond_6f

    iget-wide v5, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->loggedAtNs:J
    :try_end_64
    .catchall {:try_start_3 .. :try_end_64} :catchall_ba

    sub-long v5, v3, v5

    const-wide/32 v7, 0x3b9aca00

    cmp-long v5, v5, v7

    if-gez v5, :cond_6f

    monitor-exit v0

    return-void

    .line 94
    :cond_6f
    :try_start_6f
    iput-wide v3, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->loggedAtNs:J

    .line 95
    const-string v3, "state"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "channel="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " source="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " value="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " observed_at_ms="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " result=observation_recorded vehicle_truth=unknown"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 97
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->snapshot()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 95
    invoke-static {v3, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b7
    .catchall {:try_start_6f .. :try_end_b7} :catchall_ba

    .line 99
    goto :goto_bb

    .line 85
    :cond_b8
    monitor-exit v0

    return-void

    .line 98
    :catchall_ba
    move-exception p0

    .line 100
    :goto_bb
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized ssTick(Ljava/lang/String;)Z
    .registers 8

    const-class v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;

    monitor-enter v0

    .line 65
    :try_start_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 66
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 67
    if-eqz v3, :cond_21

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_2d

    sub-long v3, v1, v3

    const-wide/32 v5, 0x3b9aca00

    cmp-long v3, v3, v5

    if-gez v3, :cond_21

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 68
    :cond_21
    :try_start_21
    sget-object v3, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->sTicks:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_2d

    .line 69
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 64
    :catchall_2d
    move-exception p0

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw p0
.end method
