.class public final Lcom/hozonauto/multiwindow/fresh/SrNaming;
.super Ljava/lang/Object;
.source "SrNaming.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;,
        Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;,
        Lcom/hozonauto/multiwindow/fresh/SrNaming$NamingButton;
    }
.end annotation


# static fields
.field private static final INDICATORS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/ImageView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final KEYS:[Ljava/lang/String;

.field private static final LABELS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final NNP:[Ljava/lang/String;

.field private static final PILOT:[Ljava/lang/String;

.field private static effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

.field private static initialized:Z

.field private static observationRecorded:Z

.field private static observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

.field private static final pendingWrites:[Z

.field private static persistenceRunning:Z

.field private static preferences:Landroid/content/SharedPreferences;

.field private static renderPending:Z

.field private static final slots:[I

.field private static startupRecorded:Z

.field private static final writeVersions:[J


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 30
    const-string v0, "LCC"

    const-string v1, "NCA"

    const-string v2, "NOA"

    const-string v3, "MMP"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->PILOT:[Ljava/lang/String;

    .line 31
    const-string v0, "NNP"

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->NNP:[Ljava/lang/String;

    .line 32
    const-string v0, "pilot_slot"

    const-string v1, "nnp_slot"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->KEYS:[Ljava/lang/String;

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->MAIN:Landroid/os/Handler;

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->LABELS:Ljava/util/ArrayList;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->INDICATORS:Ljava/util/ArrayList;

    .line 36
    const/4 v0, 0x2

    new-array v1, v0, [I

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    .line 37
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->PILOT:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 38
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->UNKNOWN:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 45
    new-array v1, v0, [Z

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    .line 46
    new-array v0, v0, [J

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 28
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;
    .locals 1

    .line 28
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    return-object v0
.end method

.method static synthetic access$1000()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->render()V

    return-void
.end method

.method static synthetic access$1100(II)V
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->queueWrite(II)V

    return-void
.end method

.method static synthetic access$1200()V
    .locals 0

    .line 28
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->persist()V

    return-void
.end method

.method static synthetic access$200()Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;
    .locals 1

    .line 28
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    return-object v0
.end method

.method static synthetic access$300()[I
    .locals 1

    .line 28
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    return-object v0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 28
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v0

    return v0
.end method

.method static synthetic access$500()[J
    .locals 1

    .line 28
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    return-object v0
.end method

.method static synthetic access$600(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->initialize(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$700(Landroid/widget/TextView;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->register(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    .locals 0

    .line 28
    invoke-static {p0, p1, p2, p3, p4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    return-void
.end method

.method static synthetic access$900(Landroid/widget/TextView;)V
    .locals 0

    .line 28
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->unregister(Landroid/widget/TextView;)V

    return-void
.end method

.method public static declared-synchronized applyIndicator(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .locals 5

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 121
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->initialize(Landroid/content/Context;)V

    .line 122
    instance-of v1, p1, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v2, -0x1

    if-nez v1, :cond_0

    .line 123
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 124
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->indicator_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->component_unavailable:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v4

    aget v3, v3, v4

    invoke-static {p0, p1, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    monitor-exit v0

    return-void

    .line 127
    :cond_0
    :try_start_1
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v1, p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;-><init>(Landroid/graphics/drawable/BitmapDrawable;)V

    .line 128
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->INDICATORS:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 129
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 130
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 131
    if-eqz v3, :cond_1

    if-ne v3, p0, :cond_2

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 132
    :cond_2
    goto :goto_0

    .line 133
    :cond_3
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->INDICATORS:Ljava/util/ArrayList;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 135
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->indicator_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v4

    aget v3, v3, v4

    invoke-static {p0, p1, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 136
    monitor-exit v0

    return-void

    .line 120
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method private static index()I
    .locals 2

    .line 50
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->NNP:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static declared-synchronized initialize(Landroid/content/Context;)V
    .locals 18

    const-class v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v1

    .line 65
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->initialize(Landroid/content/Context;)V

    .line 66
    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->initialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit v1

    return-void

    .line 67
    :cond_0
    const/4 v2, 0x1

    :try_start_1
    sput-boolean v2, Lcom/hozonauto/multiwindow/fresh/SrNaming;->initialized:Z

    .line 70
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->startup()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    const/4 v3, -0x1

    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "fresh_sr_naming_v1"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->preferences:Landroid/content/SharedPreferences;

    .line 73
    move v4, v5

    :goto_0
    const/4 v0, 0x2

    if-ge v4, v0, :cond_4

    .line 74
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->no_saved_value:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    .line 75
    nop

    .line 76
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/SrNaming;->preferences:Landroid/content/SharedPreferences;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/SrNaming;->KEYS:[Ljava/lang/String;

    aget-object v7, v7, v4

    invoke-interface {v6, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_3

    .line 78
    :try_start_3
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->preferences:Landroid/content/SharedPreferences;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/SrNaming;->KEYS:[Ljava/lang/String;

    aget-object v6, v6, v4

    invoke-interface {v0, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_3
    .catch Ljava/lang/ClassCastException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 79
    if-ltz v6, :cond_2

    const/4 v0, 0x3

    if-le v6, v0, :cond_1

    goto :goto_1

    .line 80
    :cond_1
    :try_start_4
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;
    :try_end_4
    .catch Ljava/lang/ClassCastException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_3

    .line 81
    :catch_0
    move-exception v0

    goto :goto_2

    .line 79
    :cond_2
    :goto_1
    :try_start_5
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->invalid_saved_value:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;
    :try_end_5
    .catch Ljava/lang/ClassCastException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move v6, v5

    goto :goto_3

    .line 81
    :catch_1
    move-exception v0

    move v6, v5

    :goto_2
    :try_start_6
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->invalid_saved_value:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_3
    move-object v10, v0

    move v15, v6

    goto :goto_4

    .line 76
    :cond_3
    move-object v10, v0

    move v15, v5

    .line 83
    :goto_4
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aput v15, v0, v4

    .line 84
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v9, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 85
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v12, v0, -0x1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v13, v0, -0x1

    .line 84
    const/4 v14, -0x1

    const/16 v16, 0x0

    move/from16 v17, v4

    invoke-static/range {v6 .. v17}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIIII)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 73
    add-int/lit8 v4, v17, 0x1

    goto :goto_0

    .line 90
    :cond_4
    goto :goto_5

    .line 87
    :catch_2
    move-exception v0

    .line 88
    const/4 v0, 0x0

    :try_start_7
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->preferences:Landroid/content/SharedPreferences;

    .line 89
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v6

    aget v5, v5, v6

    invoke-static {v0, v2, v4, v3, v5}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 91
    :goto_5
    monitor-exit v1

    return-void

    .line 64
    :catchall_0
    move-exception v0

    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    throw v0
.end method

.method private static declared-synchronized log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    .locals 13

    const-class v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v1

    .line 54
    :try_start_0
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;->sr_naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;->naming:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;->sr:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 55
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v8, v0, -0x1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v0

    add-int/lit8 v9, v0, -0x1

    .line 54
    const/4 v12, 0x0

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move/from16 v10, p3

    move/from16 v11, p4

    invoke-static/range {v2 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->record(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Module;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Feature;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Source;IIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    monitor-exit v1

    return-void

    .line 53
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static name()Ljava/lang/String;
    .locals 3

    .line 51
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->NNP:[Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->PILOT:[Ljava/lang/String;

    :goto_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v2

    aget v1, v1, v2

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static declared-synchronized observe(Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;)V
    .locals 7

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 95
    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->startup()V

    .line 96
    if-nez p0, :cond_0

    sget-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->UNKNOWN:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 97
    :cond_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-ne p0, v1, :cond_1

    sget-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observationRecorded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 98
    :cond_1
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observationRecorded:Z

    .line 99
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 100
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->UNKNOWN:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-ne p0, v2, :cond_2

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 101
    :goto_0
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->NNP:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-ne p0, v3, :cond_3

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->explicit_nnp:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_3
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->PILOT:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-ne p0, v3, :cond_4

    .line 102
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->explicit_pilot:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1

    :cond_4
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->ambiguous_input:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v5

    aget v4, v4, v5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v6

    aget v5, v5, v6

    .line 100
    invoke-static {v1, v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 103
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->UNKNOWN:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-eq p0, v1, :cond_5

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    if-eq p0, v1, :cond_5

    .line 104
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v2

    aget v1, v1, v2

    .line 105
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 106
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->branch_change:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->index()I

    move-result v5

    aget v4, v4, v5

    invoke-static {p0, v2, v3, v1, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V

    .line 107
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->render()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :cond_5
    monitor-exit v0

    return-void

    .line 94
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static onNnpRaw(I)V
    .locals 1

    .line 115
    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    const/4 v0, 0x5

    if-ne p0, v0, :cond_1

    sget-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->PILOT:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    goto :goto_1

    :cond_1
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->UNKNOWN:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    goto :goto_1

    .line 115
    :cond_2
    :goto_0
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->NNP:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    :goto_1
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observe(Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;)V

    .line 117
    return-void
.end method

.method private static persist()V
    .locals 12

    .line 363
    nop

    :goto_0
    const-class v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v1

    .line 364
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    const/4 v2, 0x0

    aget-boolean v0, v0, v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    move v7, v2

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    aget-boolean v0, v0, v4

    if-eqz v0, :cond_1

    move v7, v4

    goto :goto_1

    :cond_1
    move v7, v3

    .line 365
    :goto_1
    if-gez v7, :cond_2

    sput-boolean v2, Lcom/hozonauto/multiwindow/fresh/SrNaming;->persistenceRunning:Z

    monitor-exit v1

    return-void

    .line 366
    :cond_2
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    aput-boolean v2, v0, v7

    .line 367
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aget v9, v0, v7

    .line 368
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    aget-wide v10, v0, v7

    .line 369
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->preferences:Landroid/content/SharedPreferences;

    .line 370
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 371
    nop

    .line 373
    if-eqz v0, :cond_3

    :try_start_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/SrNaming;->KEYS:[Ljava/lang/String;

    aget-object v5, v5, v7

    invoke-interface {v1, v5, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v1, :cond_3

    move v1, v4

    goto :goto_2

    .line 375
    :catch_0
    move-exception v0

    goto :goto_3

    .line 373
    :cond_3
    move v1, v2

    .line 374
    :goto_2
    if-eqz v1, :cond_4

    :try_start_2
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/SrNaming;->KEYS:[Ljava/lang/String;

    aget-object v5, v5, v7

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    if-ne v0, v9, :cond_4

    move v2, v4

    goto :goto_3

    .line 375
    :catch_1
    move-exception v0

    move v2, v1

    :cond_4
    :goto_3
    nop

    .line 376
    const-class v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v3

    .line 377
    if-nez v2, :cond_5

    :try_start_3
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v8, -0x1

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIJ)V

    .line 378
    :cond_5
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    aget-wide v0, v0, v7

    cmp-long v0, v10, v0

    if-eqz v0, :cond_6

    .line 379
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->superseded:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v8, -0x1

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIJ)V

    goto :goto_4

    .line 380
    :cond_6
    if-eqz v2, :cond_7

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v8, -0x1

    invoke-static/range {v5 .. v11}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIJ)V

    .line 381
    :cond_7
    :goto_4
    monitor-exit v3

    .line 382
    goto/16 :goto_0

    .line 381
    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 370
    :catchall_1
    move-exception v0

    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method private static queueWrite(II)V
    .locals 7

    .line 339
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    aget-boolean v0, v0, p0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    .line 340
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->superseded:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aget v3, v3, p0

    invoke-static {v0, v2, p0, v1, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;III)V

    .line 341
    :cond_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, p0

    .line 342
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    aget-wide v3, v0, p0

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    aput-wide v3, v0, p0

    .line 343
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aget v4, v4, p0

    invoke-static {v0, v3, p0, p1, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;III)V

    .line 344
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->queued:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aget v4, v4, p0

    invoke-static {v0, v3, p0, p1, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;III)V

    .line 345
    sget-boolean p0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->persistenceRunning:Z

    if-eqz p0, :cond_1

    return-void

    .line 346
    :cond_1
    sput-boolean v2, Lcom/hozonauto/multiwindow/fresh/SrNaming;->persistenceRunning:Z

    .line 348
    :try_start_0
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lcom/hozonauto/multiwindow/fresh/SrNaming$1;

    invoke-direct {p1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$1;-><init>()V

    const-string v0, "FreshSrSave"

    invoke-direct {p0, p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 355
    goto :goto_1

    .line 349
    :catch_0
    move-exception p0

    .line 350
    const/4 p0, 0x0

    sput-boolean p0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->persistenceRunning:Z

    .line 351
    move p1, p0

    :goto_0
    const/4 v0, 0x2

    if-ge p1, v0, :cond_3

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_2

    .line 352
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->pendingWrites:[Z

    aput-boolean p0, v0, p1

    .line 353
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;->slots:[I

    aget v3, v3, p1

    invoke-static {v0, v2, p1, v1, v3}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;III)V

    .line 351
    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 356
    :cond_3
    :goto_1
    return-void
.end method

.method private static declared-synchronized register(Landroid/widget/TextView;)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 386
    :try_start_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->unregister(Landroid/widget/TextView;)V

    .line 387
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->LABELS:Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 388
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->render()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 389
    monitor-exit v0

    return-void

    .line 385
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized render()V
    .locals 6

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 400
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    .line 401
    sget-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->renderPending:Z

    if-nez v1, :cond_0

    .line 402
    sput-boolean v3, Lcom/hozonauto/multiwindow/fresh/SrNaming;->renderPending:Z

    .line 403
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/SrNaming$2;

    invoke-direct {v2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$2;-><init>()V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 405
    :cond_0
    monitor-exit v0

    return-void

    .line 407
    :cond_1
    const/4 v1, 0x0

    :try_start_1
    sput-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->renderPending:Z

    .line 408
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->INDICATORS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 409
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 410
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 411
    if-nez v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 412
    :cond_2
    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    instance-of v4, v4, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;

    if-eqz v4, :cond_3

    .line 413
    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;

    .line 414
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->access$1302(Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;Ljava/lang/String;)Ljava/lang/String;

    .line 415
    invoke-virtual {v2}, Lcom/hozonauto/multiwindow/fresh/SrNaming$NameDrawable;->invalidateSelf()V

    .line 417
    :cond_3
    :goto_1
    goto :goto_0

    .line 418
    :cond_4
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->LABELS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 419
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 420
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 421
    if-nez v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_3

    .line 423
    :cond_5
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u667a\u9a7e\u663e\u793a\u547d\u540d\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\uff0c\u70b9\u51fb\u5207\u6362\u540d\u79f0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 425
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEnabled(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 427
    :goto_3
    goto :goto_2

    .line 428
    :cond_6
    monitor-exit v0

    return-void

    .line 399
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static declared-synchronized startup()V
    .locals 6

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->startupRecorded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 60
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->startupRecorded:Z

    .line 61
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->startup:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->process_default:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-static {v1, v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->log(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 62
    monitor-exit v0

    return-void

    .line 58
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method private static declared-synchronized unregister(Landroid/widget/TextView;)V
    .locals 3

    const-class v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;

    monitor-enter v0

    .line 392
    :try_start_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->LABELS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 393
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 394
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 395
    if-eqz v2, :cond_0

    if-ne v2, p0, :cond_1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    :cond_1
    goto :goto_0

    .line 397
    :cond_2
    monitor-exit v0

    return-void

    .line 391
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;III)V
    .locals 8

    .line 330
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeVersions:[J

    aget-wide v6, v0, p2

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v1 .. v7}, Lcom/hozonauto/multiwindow/fresh/SrNaming;->writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIJ)V

    .line 331
    return-void
.end method

.method private static writeLog(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIJ)V
    .locals 10

    .line 333
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->preference_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->observed:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    .line 334
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v1

    add-int/lit8 v3, v1, -0x1

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/SrNaming;->effective:Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/SrNaming$Branch;->ordinal()I

    move-result v1

    add-int/lit8 v4, v1, -0x1

    .line 333
    move-object v1, p0

    move-object v2, p1

    move v7, p2

    move v5, p3

    move v6, p4

    move-wide v8, p5

    invoke-static/range {v0 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->naming(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IIIIIJ)V

    .line 335
    return-void
.end method
