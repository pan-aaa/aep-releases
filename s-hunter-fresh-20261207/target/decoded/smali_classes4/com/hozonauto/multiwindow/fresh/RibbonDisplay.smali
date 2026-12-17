.class public final Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;
.super Ljava/lang/Object;
.source "RibbonDisplay.java"


# static fields
.field private static final DEFAULTS:I

.field static final HOLD:I = 0x2

.field static final LCC:I = 0x4

.field static final NNP:I = 0x1

.field static final SAMPLE:I = 0x8

.field private static final SAMPLE_KEY:Ljava/lang/String;

.field private static volatile flags:I

.field private static last:I

.field private static nnp:I

.field private static pilot:I

.field private static volatile preview:[F

.field private static projectedActive:Z

.field private static requestedAt:J

.field private static sampledAt:J

.field private static saving:Z

.field private static settings:Landroid/content/SharedPreferences;

.field private static waitingOptions:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    .line 11
    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->TEST_BUILD:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    or-int/lit8 v0, v0, 0x1

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->DEFAULTS:I

    .line 13
    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->TEST_BUILD:Z

    if-eqz v0, :cond_1

    const-string v0, "sample_test"

    goto :goto_1

    :cond_1
    const-string v0, "sample_release"

    :goto_1
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->SAMPLE_KEY:Ljava/lang/String;

    .line 14
    sget v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->DEFAULTS:I

    sput v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 7
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->persist()V

    return-void
.end method

.method static enabled(I)Z
    .locals 1

    .line 40
    sget v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static declared-synchronized generate()Z
    .locals 5

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 79
    const/4 v1, 0x1

    :try_start_0
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x2

    if-eqz v2, :cond_0

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    if-eq v2, v4, :cond_1

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    if-ne v2, v3, :cond_0

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v2

    if-nez v2, :cond_1

    .line 80
    :cond_0
    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v2

    if-eqz v2, :cond_2

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    if-eq v2, v4, :cond_1

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 79
    :goto_0
    monitor-exit v0

    return v1

    .line 78
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized load(Landroid/content/Context;)V
    .locals 5

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 32
    :try_start_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->settings:Landroid/content/SharedPreferences;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 33
    :cond_0
    :try_start_1
    const-string v1, "fresh_sr_display_v1"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 34
    const-string v1, "options"

    sget v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->DEFAULTS:I

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    and-int/lit8 v1, v1, 0x7

    .line 35
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->SAMPLE_KEY:Ljava/lang/String;

    sget-boolean v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->TEST_BUILD:Z

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    const/16 v2, 0x8

    :cond_1
    or-int/2addr v1, v2

    sput v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    .line 36
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->settings:Landroid/content/SharedPreferences;

    .line 37
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 38
    monitor-exit v0

    return-void

    .line 31
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized nnp(I)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 28
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    if-eq v1, p0, :cond_0

    sput p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    :cond_0
    monitor-exit v0

    return-void

    .line 27
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static options()I
    .locals 1

    .line 41
    sget v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    return v0
.end method

.method public static declared-synchronized pending()I
    .locals 10

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 92
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const/4 v2, -0x1

    if-gez v1, :cond_0

    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez v1, :cond_0

    monitor-exit v0

    return v2

    .line 93
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->generate()Z

    move-result v1

    .line 94
    if-nez v1, :cond_1

    sget-boolean v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->projectedActive:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_1

    monitor-exit v0

    return v2

    .line 95
    :cond_1
    if-eqz v1, :cond_2

    const/4 v3, 0x2

    goto :goto_0

    :cond_2
    :try_start_2
    sget v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 96
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 97
    if-eqz v1, :cond_3

    sget v6, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    if-ne v3, v6, :cond_3

    sget-wide v6, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-eqz v6, :cond_3

    sget-wide v6, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long v6, v4, v6

    const-wide/16 v8, 0x3e8

    cmp-long v6, v6, v8

    if-gez v6, :cond_3

    monitor-exit v0

    return v2

    .line 98
    :cond_3
    :try_start_3
    sput-boolean v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->projectedActive:Z

    .line 99
    sput v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->last:I

    .line 100
    sput-wide v4, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 101
    monitor-exit v0

    return v3

    .line 91
    :catchall_0
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method private static persist()V
    .locals 7

    .line 60
    nop

    :goto_0
    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 61
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->waitingOptions:I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    sput-boolean v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->saving:Z

    monitor-exit v0

    return-void

    .line 62
    :cond_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->waitingOptions:I

    .line 63
    sput v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->waitingOptions:I

    .line 64
    sget v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    .line 65
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    nop

    .line 68
    :try_start_1
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->settings:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 69
    and-int/lit8 v4, v1, 0x8

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->SAMPLE_KEY:Ljava/lang/String;

    and-int/lit8 v6, v3, 0x8

    if-eqz v6, :cond_1

    move v6, v5

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 70
    :cond_2
    and-int/lit8 v4, v1, -0x9

    if-eqz v4, :cond_3

    const-string v4, "options"

    and-int/lit8 v6, v3, -0x9

    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 71
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->settings:Landroid/content/SharedPreferences;

    const-string v4, "options"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    and-int/lit8 v4, v3, -0x9

    if-ne v0, v4, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->settings:Landroid/content/SharedPreferences;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->SAMPLE_KEY:Ljava/lang/String;

    sget-boolean v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->TEST_BUILD:Z

    .line 72
    invoke-interface {v0, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    and-int/lit8 v4, v3, 0x8

    if-eqz v4, :cond_4

    move v4, v5

    goto :goto_2

    :cond_4
    move v4, v2

    :goto_2
    if-ne v0, v4, :cond_5

    move v2, v5

    goto :goto_3

    :cond_5
    goto :goto_3

    .line 73
    :catch_0
    move-exception v0

    :goto_3
    nop

    .line 74
    if-eqz v2, :cond_6

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_4

    :cond_6
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_4
    invoke-static {v1, v3, v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->option(IILcom/hozonauto/multiwindow/fresh/Diagnostic$Result;)V

    .line 75
    goto :goto_0

    .line 65
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized pilot(I)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 24
    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    if-eq v1, p0, :cond_0

    sput p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    :cond_0
    monitor-exit v0

    return-void

    .line 23
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized project(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 84
    const v1, 0x21400844

    if-eq p0, v1, :cond_0

    monitor-exit v0

    return-object p1

    .line 85
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp(I)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    nop

    .line 87
    :try_start_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->generate()Z

    move-result p0

    sput-boolean p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->projectedActive:Z

    .line 88
    sget-boolean p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->projectedActive:Z

    if-eqz p0, :cond_1

    const-string p1, "2"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    monitor-exit v0

    return-object p1

    .line 83
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 86
    :catch_0
    move-exception p0

    monitor-exit v0

    return-object p1
.end method

.method static declared-synchronized recentLane()[F
    .locals 5

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 143
    const/16 v1, 0x8

    :try_start_0
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sget-wide v3, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sampledAt:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->preview:[F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return-object v1

    .line 143
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static sample([F[F[F[F[B)V
    .locals 22

    .line 111
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const/16 v5, 0x8

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v6

    if-nez v6, :cond_0

    return-void

    .line 112
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 114
    const-class v8, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v8

    .line 115
    :try_start_0
    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v9

    if-eqz v9, :cond_15

    sget-wide v9, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sampledAt:J

    sub-long v9, v6, v9

    const-wide/16 v11, 0x3e8

    cmp-long v9, v9, v11

    if-gez v9, :cond_1

    goto/16 :goto_d

    .line 116
    :cond_1
    sput-wide v6, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sampledAt:J

    .line 117
    sget v10, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    sget v11, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    sget v12, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    .line 118
    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 119
    const/4 v8, -0x1

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    if-eqz v3, :cond_3

    if-nez v4, :cond_2

    goto :goto_0

    .line 120
    :cond_2
    array-length v9, v4

    array-length v13, v0

    array-length v14, v1

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    array-length v14, v2

    array-length v15, v3

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v9

    move v13, v9

    goto :goto_1

    .line 119
    :cond_3
    :goto_0
    move v13, v8

    .line 121
    :goto_1
    nop

    .line 122
    const/16 v9, 0x40

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-ltz v13, :cond_6

    if-gt v13, v9, :cond_4

    move/from16 v16, v5

    array-length v5, v4

    if-ne v13, v5, :cond_5

    array-length v5, v0

    if-ne v13, v5, :cond_5

    array-length v5, v1

    if-ne v13, v5, :cond_5

    array-length v5, v2

    if-ne v13, v5, :cond_5

    array-length v5, v3

    if-eq v13, v5, :cond_7

    goto :goto_2

    :cond_4
    move/from16 v16, v5

    :cond_5
    :goto_2
    move/from16 v5, v16

    move/from16 v16, v14

    goto :goto_3

    :cond_6
    move/from16 v16, v5

    :cond_7
    move/from16 v5, v16

    move/from16 v16, v15

    .line 124
    :goto_3
    move/from16 v17, v5

    move v5, v15

    move/from16 v18, v5

    move/from16 v21, v18

    :goto_4
    if-ge v5, v13, :cond_c

    if-ge v5, v9, :cond_c

    .line 125
    aget-byte v9, v4, v5

    if-ne v9, v14, :cond_b

    aget v9, v0, v5

    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_b

    aget v9, v0, v5

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v20, 0x40800000    # 4.0f

    cmpl-float v9, v9, v20

    if-gtz v9, :cond_b

    aget v9, v1, v5

    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_b

    aget v9, v2, v5

    .line 126
    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_b

    aget v9, v3, v5

    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-nez v9, :cond_8

    goto :goto_5

    .line 127
    :cond_8
    add-int/lit8 v18, v18, 0x1

    .line 128
    aget v9, v0, v5

    const/16 v20, 0x0

    cmpl-float v9, v9, v20

    if-nez v9, :cond_9

    aget v9, v1, v5

    cmpl-float v9, v9, v20

    if-nez v9, :cond_9

    aget v9, v2, v5

    cmpl-float v9, v9, v20

    if-nez v9, :cond_9

    aget v9, v3, v5

    cmpl-float v9, v9, v20

    if-nez v9, :cond_9

    goto :goto_5

    .line 129
    :cond_9
    add-int/lit8 v21, v21, 0x1

    .line 130
    if-ltz v8, :cond_a

    aget v9, v0, v5

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    aget v20, v0, v8

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(F)F

    move-result v20

    cmpg-float v9, v9, v20

    if-gez v9, :cond_b

    :cond_a
    move v8, v5

    .line 124
    :cond_b
    :goto_5
    add-int/lit8 v5, v5, 0x1

    const/16 v9, 0x40

    goto :goto_4

    .line 132
    :cond_c
    const/4 v5, 0x3

    const/4 v9, 0x2

    if-gez v8, :cond_d

    const/4 v4, 0x0

    goto :goto_6

    :cond_d
    const/4 v4, 0x4

    new-array v4, v4, [F

    aget v0, v0, v8

    aput v0, v4, v15

    aget v0, v1, v8

    aput v0, v4, v14

    aget v0, v2, v8

    aput v0, v4, v9

    aget v0, v3, v8

    aput v0, v4, v5

    .line 133
    :goto_6
    const-class v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v1

    .line 134
    :try_start_1
    invoke-static/range {v17 .. v17}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->enabled(I)Z

    move-result v0

    if-eqz v0, :cond_14

    sget-wide v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sampledAt:J

    cmp-long v0, v2, v6

    if-eqz v0, :cond_e

    goto :goto_c

    .line 135
    :cond_e
    if-nez v21, :cond_f

    const/4 v0, 0x0

    goto :goto_7

    :cond_f
    move-object v0, v4

    :goto_7
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->preview:[F

    .line 136
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    nop

    .line 138
    if-nez v4, :cond_10

    move/from16 v17, v15

    goto :goto_8

    :cond_10
    aget v0, v4, v15

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move/from16 v17, v0

    :goto_8
    if-nez v4, :cond_11

    move v0, v15

    goto :goto_9

    :cond_11
    aget v0, v4, v14

    const v1, 0x461c4000    # 10000.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 139
    :goto_9
    if-nez v4, :cond_12

    move/from16 v19, v15

    goto :goto_a

    :cond_12
    aget v1, v4, v9

    const v2, 0x49742400    # 1000000.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move/from16 v19, v1

    :goto_a
    if-nez v4, :cond_13

    goto :goto_b

    :cond_13
    aget v1, v4, v5

    const v2, 0x4cbebc20    # 1.0E8f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v15

    :goto_b
    move/from16 v20, v15

    move v15, v8

    move/from16 v14, v18

    move/from16 v18, v0

    filled-new-array/range {v10 .. v21}, [I

    move-result-object v0

    .line 137
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->environment([I)V

    .line 140
    return-void

    .line 134
    :cond_14
    :goto_c
    :try_start_2
    monitor-exit v1

    return-void

    .line 136
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 115
    :cond_15
    :goto_d
    :try_start_3
    monitor-exit v8

    return-void

    .line 118
    :catchall_1
    move-exception v0

    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public static submitted(I)V
    .locals 3

    .line 106
    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->pilot:I

    sget v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->nnp:I

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 107
    invoke-static {v1, v2, p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->ribbonDisplay(III)V

    .line 108
    return-void

    .line 106
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized toggle(Landroid/content/Context;I)I
    .locals 4

    const-class v0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;

    monitor-enter v0

    .line 44
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->load(Landroid/content/Context;)V

    .line 45
    sget p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    xor-int/2addr p0, p1

    .line 46
    sget-boolean v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->saving:Z

    if-nez v1, :cond_0

    .line 47
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay$1;

    invoke-direct {v2}, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay$1;-><init>()V

    const-string v3, "FreshRibbonSave"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 48
    const/4 v1, 0x1

    sput-boolean v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->saving:Z

    .line 50
    :cond_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->waitingOptions:I

    or-int/2addr v1, p1

    sput v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->waitingOptions:I

    .line 51
    sput p0, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->flags:I

    .line 52
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->requestedAt:J

    .line 53
    const/16 v3, 0x8

    if-ne p1, v3, :cond_1

    const/4 p1, 0x0

    sput-object p1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->preview:[F

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/RibbonDisplay;->sampledAt:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    :cond_1
    monitor-exit v0

    return p0

    .line 43
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
