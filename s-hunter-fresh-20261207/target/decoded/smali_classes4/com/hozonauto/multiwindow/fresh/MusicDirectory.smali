.class public final Lcom/hozonauto/multiwindow/fresh/MusicDirectory;
.super Ljava/lang/Object;
.source "MusicDirectory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Delivery;,
        Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Work;
    }
.end annotation


# static fields
.field private static final KEY:Ljava/lang/String; = "members"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_DIRECTORY_CHARS:I = 0x10000

.field private static final MAX_MEMBERS:I = 0x20

.field private static final OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final STORAGE:Ljava/lang/String; = "fresh_music_directory_v1"

.field private static final WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static active:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;",
            ">;"
        }
    .end annotation
.end field

.field private static final bindings:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field private static final grids:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final redraw:Ljava/lang/Runnable;

.field private static final saved:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;",
            ">;"
        }
    .end annotation
.end field

.field private static storageUncertain:Z


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    .line 47
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 48
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x4

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 50
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    .line 51
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->grids:Ljava/util/WeakHashMap;

    .line 52
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->bindings:Ljava/util/WeakHashMap;

    .line 53
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    .line 54
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->redraw:Ljava/lang/Runnable;

    .line 61
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/WeakHashMap;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->grids:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static synthetic access$1000()Ljava/util/LinkedHashMap;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method static synthetic access$200(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 0

    .line 42
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->run(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$2200()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$2500(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$2602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 42
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->availability(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .locals 1

    .line 42
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static activity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    .line 662
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 663
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 664
    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_1

    return-object v2

    .line 665
    :cond_1
    move-object v1, p0

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_2

    return-object v2

    .line 662
    :cond_2
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_0

    .line 667
    :cond_3
    return-object v2
.end method

.method private static availability(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;
    .locals 2

    .line 670
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$2;->$SwitchMap$com$hozonauto$multiwindow$fresh$MusicDiscovery$Availability:[I

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 677
    const-string p0, "\u672c\u6b21\u67e5\u8be2\u5931\u8d25"

    return-object p0

    .line 676
    :pswitch_0
    const-string p0, "\u67e5\u8be2\u6743\u9650\u88ab\u62d2\u7edd"

    return-object p0

    .line 675
    :pswitch_1
    const-string p0, "\u6682\u4e0d\u53ef\u89c1\u6216\u672a\u5b89\u88c5"

    return-object p0

    .line 674
    :pswitch_2
    const-string p0, "\u76ee\u6807\u670d\u52a1\u672a\u58f0\u660e"

    return-object p0

    .line 673
    :pswitch_3
    const-string p0, "\u5e94\u7528\u6216\u670d\u52a1\u5df2\u505c\u7528"

    return-object p0

    .line 671
    :pswitch_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7ec4\u4ef6\u53ef\u89c1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->exported:Z

    if-eqz v1, :cond_0

    const-string v1, "\uff0c\u5df2\u5bfc\u51fa"

    goto :goto_0

    :cond_0
    const-string v1, "\uff0c\u672a\u5bfc\u51fa"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 672
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->permissionRequired:Z

    if-eqz p0, :cond_1

    const-string p0, "\uff0c\u58f0\u660e\u6743\u9650\u8981\u6c42"

    goto :goto_1

    :cond_1
    const-string p0, ""

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 671
    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static bindExtra(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;I)Z
    .locals 10

    .line 286
    if-ltz p3, :cond_0

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 287
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 288
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->bindings:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    iget-object p0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->label:Ljava/lang/String;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 291
    :try_start_0
    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object p2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 294
    goto :goto_1

    .line 292
    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 293
    :goto_0
    const p0, 0x1080024

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 295
    :goto_1
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_bind:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    const-wide/16 v6, 0x0

    int-to-long v8, p3

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 296
    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->isSelected(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 298
    :cond_0
    sget-object p3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->bindings:Ljava/util/WeakHashMap;

    const/4 v0, 0x0

    invoke-virtual {p3, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    const-string p0, "\u6dfb\u52a0\u97f3\u6e90"

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    new-instance p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;

    invoke-direct {p0, p2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$AddIcon;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 301
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->ui_submit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->submitted_unobserved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v3, 0x1

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 302
    const/4 p0, 0x0

    return p0
.end method

.method private static encode(Ljava/util/LinkedHashMap;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 113
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 114
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    .line 115
    const-string v4, "package"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "service"

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->service:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    .line 116
    const-string v4, "signers"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->name()Ljava/lang/String;

    move-result-object v1

    const-string v3, "origin"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "identity"

    const-string v3, "local_snapshot"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 114
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 117
    :cond_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "version"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "members"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_1

    .line 119
    return-object p0

    .line 118
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "capacity"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static gridVisibility(Landroid/view/View;Z)V
    .locals 1

    .line 337
    const v0, 0x7f090357

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 338
    instance-of v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    if-nez v0, :cond_0

    return-void

    .line 339
    :cond_0
    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 340
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1602(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;Z)Z

    .line 341
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1700(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicCardPanel;->gridVisibility(Z)V

    .line 342
    :cond_1
    if-eqz p1, :cond_2

    .line 343
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->refreshGrid()V

    .line 344
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1800(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    goto :goto_0

    .line 345
    :cond_2
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    move-result-object p0

    invoke-virtual {p0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->resume()V

    .line 346
    :goto_0
    return-void
.end method

.method public static openFromSources(Landroid/view/View;Landroid/view/View;)V
    .locals 19

    .line 349
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v0, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const v2, 0x7f090357

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 350
    :goto_0
    instance-of v3, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    if-eqz v3, :cond_4

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->bindings:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v1}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 351
    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;

    .line 352
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->bindings:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 353
    if-nez v0, :cond_1

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$2000(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)V

    goto :goto_1

    .line 355
    :cond_1
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 356
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_2

    .line 361
    :cond_2
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_select:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v9

    const-wide/16 v7, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 362
    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->access$1900(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;)Lcom/hozonauto/multiwindow/fresh/MusicFollow;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicFollow;->manual()V

    .line 363
    invoke-virtual {v2, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$ManageButton;->select(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    .line 365
    :goto_1
    goto :goto_4

    .line 357
    :cond_3
    :goto_2
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->grid_select:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 358
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->refreshGrid()V

    .line 359
    return-void

    .line 366
    :cond_4
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->manager_open:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v12, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    if-nez v0, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->stale_card:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->missing_id:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_3
    move-object v13, v0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v18}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 368
    :goto_4
    return-void
.end method

.method private static read(Landroid/content/SharedPreferences;)Ljava/util/LinkedHashMap;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 90
    const-string v0, "{\"version\":1,\"members\":[]}"

    const-string v1, "members"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 91
    const-string v0, "capacity"

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x10000

    if-gt v2, v3, :cond_7

    .line 92
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 93
    const-string p0, "version"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_6

    .line 94
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x20

    if-gt v1, v2, :cond_5

    .line 96
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 97
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 98
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 99
    const-string v3, "package"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "service"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "signers"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 100
    const/16 v6, 0xff

    invoke-static {v3, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v6

    const-string v7, "identity"

    if-eqz v6, :cond_3

    const/16 v6, 0x200

    invoke-static {v4, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 101
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "local_snapshot"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 103
    const-string v6, "origin"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 104
    :try_start_0
    const-string v7, "browser"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "research"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_1

    .line 105
    :cond_0
    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    move-result-object v2

    goto :goto_2

    :cond_1
    :goto_1
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 106
    :goto_2
    nop

    .line 107
    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-direct {v6, v3, v4, v5, v2}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)V

    .line 108
    invoke-virtual {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    .line 97
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 108
    :cond_2
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "duplicate"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 106
    :catch_0
    move-exception p0

    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v6}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 101
    :cond_3
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v7}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 110
    :cond_4
    return-object v0

    .line 95
    :cond_5
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 93
    :cond_6
    new-instance v0, Lorg/json/JSONException;

    invoke-direct {v0, p0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 91
    :cond_7
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 10

    .line 214
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    .line 215
    const-string v1, "\u76ee\u5f55\u8bfb\u53d6\u5931\u8d25\uff0c\u4fdd\u7559\u539f\u8bb0\u5f55\uff1b\u672c\u6b21\u7981\u6b62\u589e\u5220\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\u3002"

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 216
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const/4 v5, 0x0

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide v8, p1

    move-object v4, p3

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-object v0
.end method

.method static refreshGrid()V
    .locals 2

    .line 282
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->redraw:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 283
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->redraw:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 284
    return-void
.end method

.method public static registerGrid(Ljava/lang/Runnable;)V
    .locals 2

    .line 278
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->grids:Ljava/util/WeakHashMap;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static resolve(Landroid/content/Context;Ljava/util/LinkedHashMap;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;",
            ">;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;",
            "Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;",
            "J)V"
        }
    .end annotation

    .line 202
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    invoke-virtual/range {p1 .. p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    .line 203
    iget-boolean v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v4, :cond_0

    return-void

    .line 204
    :cond_0
    iget-object v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    iget-object v5, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->service:Ljava/lang/String;

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    move-object/from16 v7, p0

    invoke-static {v7, v4, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v4

    .line 205
    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v6, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    .line 206
    :goto_1
    sget-object v8, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v5, :cond_2

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_2
    move-object v9, v6

    goto :goto_3

    :cond_2
    iget-object v6, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    :cond_3
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_2

    .line 207
    :goto_3
    if-eqz v5, :cond_4

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_4
    move-object v10, v5

    goto :goto_5

    :cond_4
    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_4

    :cond_5
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_4

    :goto_5
    iget-wide v12, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 206
    const/4 v11, 0x1

    move-wide/from16 v14, p4

    invoke-static/range {v8 .. v15}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 209
    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    invoke-direct {v6, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    goto :goto_0

    .line 211
    :cond_6
    sget-boolean v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    .line 212
    return-void
.end method

.method private static run(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 25

    .line 122
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    move-object/from16 v4, p3

    const-string v13, "members"

    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    const/4 v5, 0x0

    invoke-direct {v3, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V

    .line 126
    :try_start_0
    const-string v5, "fresh_music_directory_v1"

    const/4 v14, 0x0

    invoke-virtual {v1, v5, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v15

    invoke-static {v15}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->read(Landroid/content/SharedPreferences;)Ljava/util/LinkedHashMap;

    move-result-object v16

    .line 127
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v7, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual/range {v16 .. v16}, Ljava/util/LinkedHashMap;->size()I

    move-result v8

    iget-wide v9, v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_6

    move-wide/from16 v11, p4

    :try_start_1
    invoke-static/range {v5 .. v12}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    .line 129
    nop

    .line 130
    iget-boolean v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v5, :cond_0

    return-object v3

    .line 131
    :cond_0
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->restore:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v5, :cond_1

    .line 132
    move-wide/from16 v5, p4

    move-object/from16 v2, v16

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->resolve(Landroid/content/Context;Ljava/util/LinkedHashMap;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V

    .line 133
    move-object v11, v3

    return-object v11

    .line 135
    :cond_1
    move-object v12, v1

    move-object v11, v3

    move-object v1, v4

    move-object/from16 v3, v16

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-eq v2, v4, :cond_17

    .line 136
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v4, :cond_2

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    .line 137
    :cond_2
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v4, :cond_3

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    :cond_3
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 138
    :goto_0
    nop

    .line 139
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const/16 v16, 0x1

    if-ne v2, v5, :cond_4

    move-object v14, v3

    move-object v3, v4

    goto/16 :goto_4

    .line 141
    :cond_4
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v5, :cond_7

    .line 142
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5

    move/from16 v0, v16

    goto :goto_1

    :cond_5
    move v0, v14

    .line 143
    :goto_1
    if-nez v0, :cond_6

    move-object v5, v3

    move-object v3, v4

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_member:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v7, v6

    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    move-object v9, v7

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-object v14, v9

    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_2

    :cond_6
    move-object v14, v3

    move-object v3, v4

    .line 157
    :goto_2
    move/from16 v17, v0

    goto/16 :goto_5

    .line 144
    :cond_7
    move-object v14, v3

    move-object v3, v4

    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 145
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->already_member:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_4

    .line 146
    :cond_8
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    const/16 v5, 0x20

    if-lt v4, v5, :cond_9

    .line 147
    const-string v0, "\u6210\u5458\u5df2\u8fbe32\u4e2a\uff0c\u8bf7\u5148\u79fb\u9664\u4e0d\u9700\u8981\u7684\u6210\u5458\u3002"

    iput-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 148
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->capacity_limit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_4

    .line 150
    :cond_9
    iget-object v4, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {v12, v4, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v4

    .line 151
    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v5, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, v4, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v0, v5, :cond_a

    goto :goto_3

    .line 155
    :cond_a
    invoke-virtual {v4}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-direct {v5, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    invoke-virtual {v14, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v17, v16

    goto :goto_5

    .line 153
    :cond_b
    :goto_3
    const-string v0, "\u5019\u9009\u5df2\u53d8\u5316\u6216\u8eab\u4efd\u4e0d\u53ef\u6838\u5bf9\uff0c\u8bf7\u5237\u65b0\u540e\u518d\u6dfb\u52a0\u3002"

    iput-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 154
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 157
    :goto_4
    const/16 v17, 0x0

    :goto_5
    if-nez v17, :cond_c

    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    if-eqz v0, :cond_18

    :cond_c
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v0, :cond_18

    .line 158
    move-object v4, v3

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-object v5, v4

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v7, v6

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    move-object v9, v7

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-object v12, v9

    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 159
    nop

    .line 161
    :try_start_2
    invoke-static {v14}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->encode(Ljava/util/LinkedHashMap;)Ljava/lang/String;

    move-result-object v0

    .line 162
    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v13, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 163
    if-eqz v3, :cond_d

    :try_start_3
    const-string v4, ""

    invoke-interface {v15, v13, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_d

    move/from16 v0, v16

    goto :goto_6

    .line 164
    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    goto :goto_8

    .line 163
    :cond_d
    const/4 v0, 0x0

    .line 164
    :goto_6
    goto :goto_9

    :catch_2
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    :goto_7
    const/4 v3, 0x0

    :goto_8
    move v0, v3

    .line 165
    :goto_9
    xor-int/lit8 v3, v0, 0x1

    sput-boolean v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    .line 166
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v0, :cond_e

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_a

    :cond_e
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 167
    :goto_a
    if-eqz v0, :cond_f

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_b

    :cond_f
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_b
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 166
    move-wide/from16 v9, p4

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 168
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eq v12, v3, :cond_12

    if-eqz v0, :cond_10

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_c

    :cond_10
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_c
    move-object v4, v3

    .line 169
    if-eqz v0, :cond_11

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    :cond_11
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_d
    move-object v5, v3

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    iget-wide v7, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 168
    move-wide/from16 v9, p4

    move-object v3, v12

    invoke-static/range {v3 .. v10}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 170
    :cond_12
    if-eqz v0, :cond_13

    if-eqz v17, :cond_13

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v3, :cond_13

    move/from16 v3, v16

    goto :goto_e

    :cond_13
    const/4 v3, 0x0

    :goto_e
    iput-boolean v3, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->added:Z

    .line 171
    if-eqz v0, :cond_16

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v0, :cond_14

    const-string v0, "\u5df2\u6dfb\u52a0\u5230\u97f3\u6e90\u5217\u8868\u3002"

    goto :goto_f

    .line 172
    :cond_14
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v0, :cond_15

    const-string v0, "\u5df2\u79fb\u9664\u97f3\u6e90\u3002"

    goto :goto_f

    :cond_15
    const-string v0, "\u5df2\u91cd\u65b0\u4fdd\u5b58\u3002"

    goto :goto_f

    .line 173
    :cond_16
    const-string v0, "\u4fdd\u5b58\u5931\u8d25\uff0c\u5f53\u524d\u8bb0\u5f55\u53ef\u80fd\u53ea\u5728\u5185\u5b58\u4e2d\uff0c\u8bf7\u91cd\u8bd5\uff1b\u4e0d\u4fdd\u8bc1\u91cd\u542f\u4fdd\u7559\u3002"

    :goto_f
    iput-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    goto :goto_10

    .line 135
    :cond_17
    move-object v14, v3

    .line 176
    :cond_18
    :goto_10
    iget-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v0, :cond_19

    return-object v11

    .line 177
    :cond_19
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v3, v2

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v4, v3

    const/4 v3, 0x0

    move-object v6, v4

    iget-wide v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-object v8, v1

    move-object v1, v6

    move-wide/from16 v6, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 178
    invoke-static/range {p0 .. p0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->scan(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    move-result-object v0

    iput-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    .line 179
    nop

    .line 180
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 181
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->oem:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v2, v3, :cond_1a

    add-int/lit8 v21, v21, 0x1

    goto :goto_12

    .line 182
    :cond_1a
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->legacy:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v2, v3, :cond_1b

    add-int/lit8 v22, v22, 0x1

    goto :goto_12

    .line 183
    :cond_1b
    iget-object v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->system:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    if-ne v1, v2, :cond_1c

    add-int/lit8 v23, v23, 0x1

    goto :goto_12

    .line 184
    :cond_1c
    add-int/lit8 v24, v24, 0x1

    .line 185
    :goto_12
    goto :goto_11

    .line 186
    :cond_1d
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->truncated:Z

    if-eqz v0, :cond_1e

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->capacity_limit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v1, v0

    goto :goto_15

    .line 187
    :cond_1e
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    if-nez v0, :cond_21

    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    if-eqz v0, :cond_1f

    goto :goto_14

    .line 188
    :cond_1f
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->no_candidates:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_13

    :cond_20
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_13
    move-object v1, v0

    goto :goto_15

    .line 187
    :cond_21
    :goto_14
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->partial_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v1, v0

    .line 189
    :goto_15
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    if-nez v0, :cond_22

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_16

    :cond_22
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_16
    iget-object v2, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    .line 190
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-wide v3, v8, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    iget-object v5, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v5, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    iget-object v6, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v6, v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    iget-object v7, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v7, v7, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    .line 192
    iget-object v9, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-boolean v9, v9, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->truncated:Z

    move/from16 v17, v5

    move/from16 v18, v6

    move/from16 v19, v7

    move/from16 v20, v9

    filled-new-array/range {v17 .. v24}, [I

    move-result-object v7

    .line 189
    move-wide/from16 v5, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directoryScan(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ[I)V

    .line 194
    iget-object v0, v11, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_17
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 195
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->candidate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v2, v3, :cond_23

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_18

    :cond_23
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 196
    :goto_18
    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_19

    :cond_24
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_19
    iget-wide v4, v8, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 195
    const/4 v3, 0x1

    move-object v6, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v6

    move-wide/from16 v6, p4

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_17

    .line 197
    :cond_25
    move-object/from16 v1, p0

    move-wide/from16 v5, p4

    move-object v4, v8

    move-object v3, v11

    move-object v2, v14

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->resolve(Landroid/content/Context;Ljava/util/LinkedHashMap;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)V

    .line 198
    return-object v3

    .line 129
    :catch_4
    move-exception v0

    move-wide v9, v11

    goto :goto_1a

    .line 128
    :catch_5
    move-exception v0

    move-wide v9, v11

    goto :goto_1b

    .line 129
    :catch_6
    move-exception v0

    move-wide/from16 v9, p4

    :goto_1a
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v4, v9, v10, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object v0

    return-object v0

    .line 128
    :catch_7
    move-exception v0

    move-wide/from16 v9, p4

    :goto_1b
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->malformed_directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v4, v9, v10, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object v0

    return-object v0
.end method

.method public static savedCount()I
    .locals 1

    .line 279
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    return v0
.end method

.method static savedSource(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;
    .locals 1

    .line 280
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->saved:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    return-object p0
.end method
