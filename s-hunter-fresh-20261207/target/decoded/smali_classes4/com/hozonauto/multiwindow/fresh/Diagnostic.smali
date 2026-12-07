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
.field public static final EVENT_BURST:I = 0x4

.field public static final GLOBAL_BURST:I = 0x20

.field public static final MAX_BYTES:I = 0x300

.field public static final SOURCE_BURST:I = 0xc

.field public static final SUMMARY_MS:J = 0x2710L

.field public static final TAG:Ljava/lang/String; = "SFeatureDiag"

.field public static final WINDOW_MS:J = 0x3e8L

.field private static final events:[I

.field private static global:I

.field private static limited:I

.field private static outputFailed:I

.field private static oversized:I

.field private static previous:Ljava/lang/String;

.field private static repeated:I

.field private static seq:J

.field private static session:Ljava/lang/String;

.field private static final sources:[I

.field private static summaryAt:J

.field private static window:J


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 37
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 39
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 40
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 42
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    .line 43
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bounded(I)I
    .locals 1

    .line 118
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

    .line 69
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

    .line 71
    monitor-exit v1

    return-void

    .line 68
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static emit(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIIIJJ)V
    .locals 16

    .line 76
    move-object/from16 v0, p5

    move/from16 v1, p10

    move/from16 v2, p11

    move-wide/from16 v3, p12

    move-wide/from16 v5, p14

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 77
    sget-wide v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sub-long v9, v7, v9

    const-wide/16 v11, 0x3e8

    cmp-long v9, v9, v11

    const/4 v10, 0x0

    if-ltz v9, :cond_0

    .line 78
    sput-wide v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 79
    sput v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 80
    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-static {v9, v10}, Ljava/util/Arrays;->fill([II)V

    .line 81
    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-static {v9, v10}, Ljava/util/Arrays;->fill([II)V

    .line 82
    const/4 v9, 0x0

    sput-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 84
    :cond_0
    sget-wide v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    sub-long v11, v7, v11

    const-wide/16 v13, 0x2710

    cmp-long v9, v11, v13

    const-string v11, "}"

    if-ltz v9, :cond_2

    .line 85
    sput-wide v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 86
    sget v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    if-nez v7, :cond_1

    sget v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    if-nez v7, :cond_1

    sget v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    if-nez v7, :cond_1

    sget v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    if-eqz v7, :cond_2

    .line 87
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v13, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v14, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v8, v9, v12, v13, v14}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",\"repeated\":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",\"limited\":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",\"oversized\":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",\"output_failed\":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 91
    invoke-static {v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    sput v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    sput v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    sput v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    sput v10, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    .line 94
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v8, p0

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v12, p1

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v13, p2

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v14, p3

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move-object/from16 v15, p4

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v10, p6

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v8, p7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v8, p8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v8, p9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 99
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p4}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, ",\"source\":\""

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, "\",\"observed_branch\":"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 100
    invoke-static {v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"effective_branch\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 101
    invoke-static/range {p7 .. p7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ",\"preference_branch\":"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 102
    const/4 v10, 0x1

    invoke-static {v2, v10}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v12, -0x1

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, ",\"generation\":"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 103
    const-wide/16 v14, -0x1

    invoke-static {v14, v15, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"operation\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v14, v15, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"before\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 104
    invoke-static/range {p8 .. p8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"after\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v8}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",\"count\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 105
    const v3, 0xffff

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 106
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    return-void

    .line 107
    :cond_3
    sget v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    const/16 v3, 0x20

    if-ge v2, v3, :cond_5

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x4

    if-ge v2, v3, :cond_5

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    .line 108
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/16 v3, 0xc

    if-lt v2, v3, :cond_4

    goto :goto_0

    .line 111
    :cond_4
    sget v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    add-int/2addr v2, v10

    sput v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 112
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v13}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v3

    aget v4, v2, v3

    add-int/2addr v4, v10

    aput v4, v2, v3

    .line 113
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v0

    aget v3, v2, v0

    add-int/2addr v3, v10

    aput v3, v2, v0

    .line 114
    sput-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 115
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z

    .line 116
    return-void

    .line 109
    :cond_5
    :goto_0
    sget v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result v0

    sput v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    return-void
.end method

.method private static envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;
    .locals 4

    .line 121
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 122
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 123
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    .line 125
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

    const-string p1, "\",\"session\":\""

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

    return-object p0
.end method

.method private static increment(I)I
    .locals 1

    .line 49
    const v0, 0x7fffffff

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p0, p0, 0x1

    :goto_0
    return p0
.end method

.method public static declared-synchronized record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V
    .locals 14

    const-class v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v1

    .line 55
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

    .line 57
    monitor-exit v1

    return-void

    .line 54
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

    .line 63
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

    .line 65
    monitor-exit v1

    return-void

    .line 62
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private static write(Ljava/lang/String;)Z
    .locals 3

    .line 132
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

    .line 134
    :cond_0
    :try_start_0
    const-string v0, "SFeatureDiag"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 135
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 136
    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    .line 137
    return v2
.end method
