.class public final Lcom/hozonauto/multiwindow/fresh/Diagnostic;
.super Ljava/lang/Object;
.source "Diagnostic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;,
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;,
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;,
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;,
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;,
        Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;
    }
.end annotation


# static fields
.field public static final BUILD:Ljava/lang/String; = "s-hunter-route-a-r2.3-20261212"

.field public static final EVENT_BURST:I = 0x4

.field private static final FILES:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final FILE_BYTES:I = 0x20000

.field private static final FILE_COUNT:I = 0x8

.field public static final GLOBAL_BURST:I = 0x20

.field public static final MAX_BYTES:I = 0x300

.field public static final SOURCE_BURST:I = 0xc

.field public static final SUMMARY_MS:J = 0x2710L

.field public static final TAG:Ljava/lang/String; = "SFeatureDiag"

.field public static final WINDOW_MS:J = 0x3e8L

.field private static volatile app:Landroid/content/Context;

.field private static final events:[I

.field private static fileDropped:I

.field private static fileFailed:I

.field private static global:I

.field private static limited:I

.field private static outputFailed:I

.field private static oversized:I

.field private static previous:Ljava/lang/String;

.field private static remoteOperation:J

.field private static repeated:I

.field private static ribbonFrame:J

.field private static seq:J

.field private static session:Ljava/lang/String;

.field private static final sources:[I

.field private static started:Z

.field private static summaryAt:J

.field private static window:J


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 57
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 59
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 60
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 62
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    .line 63
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    .line 67
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x80

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->FILES:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 72
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->FILES:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->append(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100()Ljava/io/File;
    .locals 1

    .line 20
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->folder()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200(Ljava/io/File;)[Ljava/io/File;
    .locals 0

    .line 20
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->logs(Ljava/io/File;)[Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static append(Ljava/lang/String;)V
    .locals 11

    .line 350
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->folder()Ljava/io/File;

    move-result-object v0

    .line 351
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "diag-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".jsonl"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 353
    nop

    .line 354
    const-class v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 355
    :try_start_1
    sget v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    sget v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileFailed:I

    .line 356
    if-nez v3, :cond_1

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->output_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v6, v7, v8, v9, v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",\"file_dropped\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ",\"file_failed\":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "}\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 359
    :goto_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 360
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v5, :cond_2

    const-string v5, ""

    :cond_2
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 361
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    array-length v2, p0

    int-to-long v7, v2

    add-long/2addr v5, v7

    const-wide/32 v7, 0x20000

    cmp-long v2, v5, v7

    if-lez v2, :cond_6

    .line 362
    new-instance v2, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "diag-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "-previous.jsonl"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 363
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 364
    :cond_4
    :goto_2
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 366
    :cond_6
    :goto_3
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v5, 0x1

    invoke-direct {v2, v1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 367
    const-class p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :try_start_5
    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    sub-int/2addr v1, v3

    sput v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileFailed:I

    sub-int/2addr v1, v4

    sput v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileFailed:I

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 368
    :try_start_6
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->logs(Ljava/io/File;)[Ljava/io/File;

    move-result-object p0

    .line 369
    const/16 v0, 0x8

    :goto_4
    array-length v1, p0

    if-ge v0, v1, :cond_8

    .line 370
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 369
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 370
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 373
    :cond_8
    goto :goto_6

    .line 367
    :catchall_0
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 366
    :catchall_1
    move-exception p0

    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    :try_start_a
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 359
    :catchall_3
    move-exception p0

    :try_start_b
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    :try_start_c
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 371
    :catchall_4
    move-exception p0

    .line 372
    const-class p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter p0

    :try_start_d
    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileFailed:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileFailed:I

    monitor-exit p0

    .line 374
    :goto_6
    return-void

    .line 372
    :catchall_5
    move-exception v0

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    throw v0
.end method

.method private static bounded(I)I
    .locals 1

    .line 300
    const/4 v0, 0x4

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, -0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static declared-synchronized directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    .locals 18

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 114
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v11, -0x1

    const/4 v13, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v12, p3

    move-wide/from16 v14, p4

    move-wide/from16 v16, p6

    invoke-static/range {v2 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 116
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 117
    monitor-exit v1

    return-void
.end method

.method public static declared-synchronized directoryScan(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ[I)V
    .locals 19

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 122
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->music_source:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v11, -0x1

    const/4 v13, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move/from16 v12, p2

    move-wide/from16 v14, p3

    move-wide/from16 v16, p5

    move-object/from16 v18, p7

    invoke-static/range {v2 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 124
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 125
    monitor-exit v1

    return-void
.end method

.method private static emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    .locals 17

    .line 239
    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move-wide/from16 v12, p12

    move-wide/from16 v14, p14

    invoke-static/range {v0 .. v16}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V

    .line 241
    return-void
.end method

.method private static emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V
    .locals 20

    .line 246
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    move/from16 v3, p10

    move/from16 v4, p11

    move-wide/from16 v5, p12

    move-wide/from16 v7, p14

    move-object/from16 v9, p16

    .line 247
    const v10, 0xffff

    const/16 v11, 0xc

    const/4 v12, 0x0

    if-eqz v9, :cond_2

    .line 248
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, ",\"geometry\":["

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 249
    move v14, v12

    :goto_0
    array-length v15, v9

    invoke-static {v15, v11}, Ljava/lang/Math;->min(II)I

    move-result v15

    if-ge v14, v15, :cond_1

    .line 250
    if-eqz v14, :cond_0

    const/16 v15, 0x2c

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    :cond_0
    aget v15, v9, v14

    invoke-static {v15, v10}, Ljava/lang/Math;->min(II)I

    move-result v15

    const v11, -0xffff

    invoke-static {v11, v15}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 249
    add-int/lit8 v14, v14, 0x1

    const/16 v11, 0xc

    goto :goto_0

    .line 253
    :cond_1
    const/16 v9, 0x5d

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    .line 247
    :cond_2
    const-string v9, ""

    .line 255
    :goto_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    .line 256
    sget-wide v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sub-long v16, v13, v16

    const-wide/16 v18, 0x3e8

    cmp-long v11, v16, v18

    if-ltz v11, :cond_3

    .line 257
    sput-wide v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 258
    sput v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 259
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-static {v11, v12}, Ljava/util/Arrays;->fill([II)V

    .line 260
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-static {v11, v12}, Ljava/util/Arrays;->fill([II)V

    .line 261
    const/4 v11, 0x0

    sput-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 263
    :cond_3
    sget-wide v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    sub-long v16, v13, v16

    const-wide/16 v18, 0x2710

    cmp-long v11, v16, v18

    const-string v15, "}"

    if-ltz v11, :cond_6

    .line 264
    sput-wide v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 265
    sget v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    if-nez v11, :cond_5

    sget v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    if-nez v11, :cond_5

    sget v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    if-nez v11, :cond_5

    sget v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    if-eqz v11, :cond_4

    goto :goto_2

    :cond_4
    move-object/from16 v18, v9

    move/from16 v16, v12

    goto :goto_3

    .line 266
    :cond_5
    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    move/from16 v16, v12

    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object/from16 v18, v9

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v13, v14, v12, v10, v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"repeated\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"limited\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"oversized\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"output_failed\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    sget v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 270
    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    sput v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    sput v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    sput v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    sput v16, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    goto :goto_3

    .line 263
    :cond_6
    move-object/from16 v18, v9

    move/from16 v16, v12

    .line 273
    :cond_7
    :goto_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, p0

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "/"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v12, p1

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v13, p4

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v14, p6

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v10, p7

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v10, p8

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v10, p9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v11, v18

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 278
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p4}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ",\"source\":\""

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "\",\"observed_branch\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 279
    invoke-static {v14}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ",\"effective_branch\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 280
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ",\"preference_branch\":"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 281
    const/4 v12, 0x1

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v13, -0x1

    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, ",\"generation\":"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 282
    const-wide/16 v13, -0x1

    invoke-static {v13, v14, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"operation\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"before\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 283
    invoke-static/range {p8 .. p8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"after\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static/range {p9 .. p9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ",\"count\":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 284
    const v5, 0xffff

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    move/from16 v5, v16

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 285
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eq v0, v4, :cond_8

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eq v0, v4, :cond_8

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    if-eq v1, v4, :cond_8

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    if-eq v1, v4, :cond_8

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->operation_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eq v0, v1, :cond_8

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-ne v0, v1, :cond_9

    :cond_8
    move v5, v12

    .line 288
    :cond_9
    if-nez v5, :cond_a

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    return-void

    .line 289
    :cond_a
    if-nez v5, :cond_c

    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    const/16 v4, 0x20

    if-ge v1, v4, :cond_b

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v4

    aget v1, v1, v4

    const/4 v4, 0x4

    if-ge v1, v4, :cond_b

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    .line 290
    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v4

    aget v1, v1, v4

    const/16 v4, 0xc

    if-lt v1, v4, :cond_c

    .line 291
    :cond_b
    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    return-void

    .line 293
    :cond_c
    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    add-int/2addr v1, v12

    sput v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 294
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v0

    aget v4, v1, v0

    add-int/2addr v4, v12

    aput v4, v1, v0

    .line 295
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v1

    aget v2, v0, v1

    add-int/2addr v2, v12

    aput v2, v0, v1

    .line 296
    sput-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 297
    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z

    .line 298
    return-void
.end method

.method private static envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;
    .locals 4

    .line 303
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 304
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 305
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    .line 307
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"tag\":\"SFeatureDiag\",\"module\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\",\"feature\":\""

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"event\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"result\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"reason\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"build\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "s-hunter-route-a-r2.3-20261212"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"pid\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 309
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",\"elapsed_ms\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 310
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ",\"session\":\""

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"seq\":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-wide p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    const-wide/16 p3, 0x1

    add-long/2addr p1, p3

    sput-wide p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 307
    return-object p0
.end method

.method public static export(Landroid/content/Context;)V
    .locals 8

    .line 378
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 379
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->export_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    const/4 v3, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 381
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->FILES:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$4;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 413
    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->export_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->queue_full:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v4, -0x1

    const-wide/16 v6, -0x1

    const/4 v3, 0x0

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 414
    :goto_0
    return-void
.end method

.method private static folder()Ljava/io/File;
    .locals 3

    .line 334
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "s-feature-diag"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 335
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    .line 336
    :cond_1
    :goto_0
    return-object v0
.end method

.method private static increment(I)I
    .locals 1

    .line 91
    const v0, 0x7fffffff

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    :goto_0
    return p0
.end method

.method public static declared-synchronized initialize(Landroid/content/Context;)V
    .locals 13

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 77
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->app:Landroid/content/Context;

    if-nez v0, :cond_1

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 79
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->app:Landroid/content/Context;

    .line 81
    :cond_1
    sget-boolean p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->started:Z

    if-nez p0, :cond_2

    .line 82
    const/4 p0, 0x1

    sput-boolean p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->started:Z

    .line 83
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 86
    :catchall_0
    move-exception v0

    :cond_2
    :goto_1
    nop

    .line 87
    monitor-exit v1

    return-void
.end method

.method public static isRemoteVisibilityNpe(Ljava/lang/NullPointerException;)Z
    .locals 3

    .line 226
    invoke-virtual {p0}, Ljava/lang/NullPointerException;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    .line 227
    array-length v0, p0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    aget-object v0, p0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android.os.Parcel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    aget-object p0, p0, v1

    .line 228
    invoke-virtual {p0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "createExceptionOrNull"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 227
    :goto_0
    return v1
.end method

.method private static logs(Ljava/io/File;)[Ljava/io/File;
    .locals 1

    .line 339
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$2;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$2;-><init>()V

    invoke-virtual {p0, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p0

    .line 342
    if-eqz p0, :cond_0

    .line 343
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$3;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$3;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 346
    return-object p0

    .line 342
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public static declared-synchronized music(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    .locals 18

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 130
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->playback:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->control:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->music:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v11, -0x1

    const/4 v13, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v12, p3

    move-wide/from16 v14, p4

    move-wide/from16 v16, p6

    invoke-static/range {v2 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 132
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 133
    monitor-exit v1

    return-void
.end method

.method public static declared-synchronized naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V
    .locals 18

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 138
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v12, 0x0

    const-wide/16 v14, -0x1

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    move/from16 v11, p6

    move/from16 v13, p7

    move-wide/from16 v16, p8

    invoke-static/range {v2 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 140
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 141
    monitor-exit v1

    return-void
.end method

.method public static declared-synchronized record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V
    .locals 14

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 97
    const/4 v13, -0x1

    move-object v2, p0

    move-object v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    :try_start_0
    invoke-static/range {v2 .. v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    monitor-exit v1

    return-void

    .line 96
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIII)V
    .locals 18

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 106
    const-wide/16 v14, -0x1

    const-wide/16 v16, -0x1

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v13, p11

    :try_start_0
    invoke-static/range {v2 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 109
    :goto_1
    monitor-exit v1

    return-void
.end method

.method public static declared-synchronized remoteBegin(ZZ)J
    .locals 12

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 208
    :try_start_0
    sget-wide v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteOperation:J

    const-wide v4, 0x7fffffffffffffffL

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteOperation:J

    .line 209
    :cond_0
    sget-wide v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteOperation:J

    const-wide/16 v4, 0x1

    add-long v10, v2, v4

    sput-wide v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteOperation:J

    .line 210
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_gate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz p1, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_0
    move-object v7, v0

    .line 211
    if-eqz p1, :cond_2

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    move-object v8, v0

    .line 210
    move v9, p0

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteEvent(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;ZJ)V

    .line 212
    if-eqz p1, :cond_3

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_request:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static/range {v6 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteEvent(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;ZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    :cond_3
    monitor-exit v1

    return-wide v10

    .line 207
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized remoteEnd(ZIJ)V
    .locals 8

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 218
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_not_ready:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v4, v0

    goto :goto_1

    .line 217
    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_3

    .line 218
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 219
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_exception:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->remote_disconnected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_0
    move-object v4, v0

    .line 220
    :goto_1
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-nez p1, :cond_3

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    :cond_3
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_2
    move-object v3, p1

    move v5, p0

    move-wide v6, p2

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteEvent(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;ZJ)V

    .line 221
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->remote_observation:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->remoteEvent(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;ZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 222
    monitor-exit v1

    return-void

    .line 217
    :goto_3
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static remoteEvent(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;ZJ)V
    .locals 10

    .line 233
    const/4 v7, -0x1

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v6, p3

    move-wide v8, p4

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 234
    return-void
.end method

.method public static declared-synchronized ribbon(IJ[F)V
    .locals 24

    move/from16 v0, p0

    move-object/from16 v1, p3

    const-class v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v2

    .line 172
    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    if-nez v0, :cond_0

    :try_start_0
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_0
    move-object v9, v6

    goto :goto_3

    .line 201
    :catchall_0
    move-exception v0

    goto/16 :goto_11

    .line 172
    :cond_0
    if-ne v0, v5, :cond_1

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_lane:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    .line 173
    :cond_1
    if-ne v0, v3, :cond_2

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_endpoint:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_1
    move-object v9, v6

    goto :goto_3

    :cond_2
    const/4 v6, 0x3

    if-ne v0, v6, :cond_3

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_points:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_1

    .line 174
    :cond_3
    if-ne v0, v4, :cond_4

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_environment:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_2

    :cond_4
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    :goto_2
    move-object v9, v6

    .line 175
    :goto_3
    const/4 v6, 0x0

    if-nez v1, :cond_5

    move v7, v6

    goto :goto_4

    :cond_5
    array-length v7, v1

    :goto_4
    const/16 v8, 0xc

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    new-array v8, v7, [I

    .line 176
    move v10, v6

    :goto_5
    const/4 v11, 0x5

    if-ge v10, v7, :cond_b

    .line 177
    aget v12, v1, v10

    .line 178
    if-ne v0, v5, :cond_8

    if-lt v10, v4, :cond_8

    const/4 v13, 0x6

    if-gt v10, v13, :cond_8

    .line 179
    if-ne v10, v4, :cond_6

    const/16 v11, 0x2710

    goto :goto_6

    :cond_6
    if-ne v10, v11, :cond_7

    const v11, 0xf4240

    goto :goto_6

    :cond_7
    const v11, 0x5f5e100

    :goto_6
    int-to-float v11, v11

    goto :goto_7

    :cond_8
    const/high16 v11, 0x42c80000    # 100.0f

    .line 180
    :goto_7
    invoke-static {v12}, Ljava/lang/Float;->isNaN(F)Z

    move-result v13

    if-nez v13, :cond_a

    invoke-static {v12}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v13

    if-eqz v13, :cond_9

    goto :goto_8

    .line 181
    :cond_9
    mul-float/2addr v12, v11

    const v11, 0x477ffe00    # 65534.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const v12, -0x38800200    # -65534.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    goto :goto_9

    .line 180
    :cond_a
    :goto_8
    const v11, -0xffff

    .line 181
    :goto_9
    aput v11, v8, v10

    .line 176
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    .line 183
    :cond_b
    const/4 v7, 0x0

    if-nez v0, :cond_d

    if-eqz v1, :cond_d

    array-length v10, v1

    if-lt v10, v3, :cond_d

    aget v10, v1, v6

    cmpl-float v10, v10, v7

    if-eqz v10, :cond_c

    aget v10, v1, v5

    cmpl-float v10, v10, v7

    if-nez v10, :cond_d

    :cond_c
    move v10, v5

    goto :goto_a

    :cond_d
    move v10, v6

    .line 185
    :goto_a
    if-ne v0, v5, :cond_e

    if-eqz v1, :cond_e

    array-length v12, v1

    const/16 v13, 0x8

    if-le v12, v13, :cond_e

    aget v12, v1, v13

    cmpl-float v12, v12, v7

    if-nez v12, :cond_e

    move v12, v5

    goto :goto_b

    :cond_e
    move v12, v6

    .line 187
    :goto_b
    if-ne v0, v5, :cond_f

    if-eqz v1, :cond_f

    array-length v13, v1

    if-lt v13, v3, :cond_f

    aget v13, v1, v6

    cmpg-float v13, v13, v7

    if-gez v13, :cond_f

    aget v13, v1, v5

    cmpg-float v13, v13, v7

    if-gez v13, :cond_f

    move v13, v5

    goto :goto_c

    :cond_f
    move v13, v6

    .line 189
    :goto_c
    if-ne v0, v11, :cond_10

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->partial_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    :cond_10
    if-ne v0, v4, :cond_11

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 190
    :cond_11
    if-eqz v10, :cond_13

    aget v1, v1, v6

    cmpl-float v1, v1, v7

    if-nez v1, :cond_12

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ribbon_not_initialized:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    :cond_12
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ribbon_null_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 191
    :cond_13
    if-eqz v12, :cond_14

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ribbon_lane_input_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 192
    :cond_14
    if-eqz v13, :cond_15

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ribbon_no_lane_selected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 193
    :cond_15
    if-ne v0, v5, :cond_16

    if-eqz v1, :cond_16

    array-length v5, v1

    const/4 v6, 0x7

    if-le v5, v6, :cond_16

    aget v5, v1, v6

    cmpl-float v5, v5, v7

    if-eqz v5, :cond_16

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->zero_c0_selected:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 194
    :cond_16
    if-ne v0, v3, :cond_17

    if-eqz v1, :cond_17

    array-length v3, v1

    const/16 v5, 0xa

    if-le v3, v5, :cond_17

    aget v1, v1, v5

    cmpl-float v1, v1, v7

    if-eqz v1, :cond_17

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->endpoint_nonpositive:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    .line 195
    :cond_17
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    .line 196
    :goto_d
    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    move-object/from16 v23, v8

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    .line 197
    if-ne v0, v11, :cond_18

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v10, v0

    goto :goto_10

    :cond_18
    if-nez v10, :cond_1b

    if-nez v12, :cond_1b

    if-eqz v13, :cond_19

    goto :goto_e

    .line 198
    :cond_19
    if-ne v0, v4, :cond_1a

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_f

    :cond_1a
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_f

    :cond_1b
    :goto_e
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_f
    move-object v10, v0

    :goto_10
    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    .line 196
    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v15, -0x1

    const/16 v16, -0x1

    const/16 v17, 0x0

    const/16 v18, -0x1

    move-wide/from16 v21, p1

    move-wide/from16 v19, p1

    move-object v11, v1

    invoke-static/range {v7 .. v23}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 201
    :goto_11
    nop

    .line 202
    monitor-exit v2

    return-void
.end method

.method public static declared-synchronized ribbonBegin(ZZ)J
    .locals 5

    const-class v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v0

    .line 163
    :try_start_0
    sget-wide v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonFrame:J

    const-wide v3, 0x7fffffffffffffffL

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonFrame:J

    .line 164
    :cond_0
    sget-wide v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonFrame:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonFrame:J

    .line 165
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    if-eqz p0, :cond_1

    move p0, v3

    goto :goto_0

    :cond_1
    move p0, v4

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v3, v4

    :goto_1
    const/4 p1, 0x2

    new-array p1, p1, [F

    const/4 v4, 0x0

    aput p0, p1, v4

    const/4 p0, 0x1

    aput v3, p1, p0

    invoke-static {v4, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbon(IJ[F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    monitor-exit v0

    return-wide v1

    .line 167
    :catchall_0
    move-exception p0

    monitor-exit v0

    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method public static declared-synchronized ribbonDisplay(III)V
    .locals 19

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 155
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->ribbon:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ribbon_display:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    sget-wide v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonFrame:J

    filled-new-array/range {p0 .. p2}, [I

    move-result-object v18

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    const/4 v13, -0x1

    const-wide/16 v16, -0x1

    invoke-static/range {v2 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 158
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 159
    monitor-exit v1

    return-void
.end method

.method public static declared-synchronized srGeometry(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;J[I)V
    .locals 19

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 146
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    const/4 v13, -0x1

    const-wide/16 v16, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-wide/from16 v14, p3

    move-object/from16 v18, p5

    invoke-static/range {v2 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ[I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 148
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 149
    monitor-exit v1

    return-void
.end method

.method private static write(Ljava/lang/String;)Z
    .locals 3

    .line 316
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x300

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    return v2

    .line 317
    :cond_0
    nop

    .line 319
    :try_start_0
    const-string v0, "SFeatureDiag"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    move v2, v0

    goto :goto_0

    .line 320
    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    .line 321
    if-nez v2, :cond_2

    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    .line 322
    :cond_2
    nop

    .line 324
    :try_start_1
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->app:Landroid/content/Context;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->FILES:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$1;

    invoke-direct {v1, p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$1;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 327
    :cond_3
    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 328
    :goto_1
    goto :goto_2

    :catchall_1
    move-exception p0

    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->fileDropped:I

    .line 329
    :goto_2
    return v2
.end method
