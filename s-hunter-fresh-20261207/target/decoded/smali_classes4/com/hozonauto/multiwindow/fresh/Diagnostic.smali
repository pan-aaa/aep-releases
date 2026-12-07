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

    .line 33
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 35
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 36
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 38
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    .line 39
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->values()[Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bounded(I)I
    .locals 1

    .line 90
    const/4 v0, 0x4

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, -0x1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;
    .locals 4

    .line 93
    sget-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 94
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->session:Ljava/lang/String;

    .line 95
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->seq:J

    .line 97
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

    .line 45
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

    move-object/from16 v0, p5

    move/from16 v1, p10

    const-class v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic;

    monitor-enter v2

    .line 51
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 52
    sget-wide v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3e8

    cmp-long v5, v5, v7

    const/4 v6, 0x0

    if-ltz v5, :cond_0

    .line 53
    sput-wide v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->window:J

    .line 54
    sput v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 55
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([II)V

    .line 56
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-static {v5, v6}, Ljava/util/Arrays;->fill([II)V

    .line 57
    const/4 v5, 0x0

    sput-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 59
    :cond_0
    sget-wide v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    sub-long v7, v3, v7

    const-wide/16 v9, 0x2710

    cmp-long v5, v7, v9

    if-ltz v5, :cond_2

    .line 60
    sput-wide v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->summaryAt:J

    .line 61
    sget v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    if-nez v3, :cond_1

    sget v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    if-nez v3, :cond_1

    sget v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    if-nez v3, :cond_1

    sget v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    if-eqz v3, :cond_2

    .line 62
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->diagnostic:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->drop_summary:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v4, v5, v7, v8, v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"repeated\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"limited\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"oversized\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",\"output_failed\":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 66
    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    sput v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    sput v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->oversized:I

    sput v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    sput v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    .line 69
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v5, p2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v7, p3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "/"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v8, p4

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "/"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "/"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v9, p6

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, "/"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v10, p7

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, "/"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v11, p8

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, "/"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move/from16 v12, p9

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v13, "/"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 73
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p0 .. p4}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->envelope(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v13, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ",\"source\":\""

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "\",\"observed_branch\":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 74
    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ",\"effective_branch\":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 75
    invoke-static {v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ",\"before\":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 76
    invoke-static {v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ",\"after\":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->bounded(I)I

    move-result v4

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, ",\"count\":"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 77
    const v4, 0xffff

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 78
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->repeated:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-void

    .line 79
    :cond_3
    :try_start_1
    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    const/16 v4, 0x20

    if-ge v1, v4, :cond_5

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v4

    aget v1, v1, v4

    const/4 v4, 0x4

    if-ge v1, v4, :cond_5

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    .line 80
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v4

    aget v1, v1, v4

    const/16 v4, 0xc

    if-lt v1, v4, :cond_4

    goto :goto_0

    .line 83
    :cond_4
    sget v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->global:I

    .line 84
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->events:[I

    invoke-virtual {v5}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ordinal()I

    move-result v4

    aget v5, v1, v4

    add-int/lit8 v5, v5, 0x1

    aput v5, v1, v4

    .line 85
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->sources:[I

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->ordinal()I

    move-result v0

    aget v4, v1, v0

    add-int/lit8 v4, v4, 0x1

    aput v4, v1, v0

    .line 86
    sput-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->previous:Ljava/lang/String;

    .line 87
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->write(Ljava/lang/String;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    monitor-exit v2

    return-void

    .line 81
    :cond_5
    :goto_0
    :try_start_2
    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->limited:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v2

    return-void

    .line 50
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static write(Ljava/lang/String;)Z
    .locals 3

    .line 104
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

    .line 106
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

    .line 107
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 108
    sget p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->increment(I)I

    move-result p0

    sput p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->outputFailed:I

    .line 109
    return v2
.end method
