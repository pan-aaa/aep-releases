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

.field private static storageUncertain:Z


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    .line 38
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    .line 39
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 41
    new-instance v1, Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    .line 44
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 0

    .line 33
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->run(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Landroid/content/Context;)Landroid/app/Activity;
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->activity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 33
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1102(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 33
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->active:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1400()Ljava/util/concurrent/atomic/AtomicLong;
    .locals 1

    .line 33
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->OPERATIONS:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static synthetic access$1500()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 1

    .line 33
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic access$1600(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;
    .locals 0

    .line 33
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->availability(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 33
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private static activity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 3

    .line 378
    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 379
    instance-of v1, p0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    check-cast p0, Landroid/app/Activity;

    return-object p0

    .line 380
    :cond_0
    instance-of v1, p0, Landroid/content/ContextWrapper;

    if-nez v1, :cond_1

    return-object v2

    .line 381
    :cond_1
    move-object v1, p0

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    if-ne v1, p0, :cond_2

    return-object v2

    .line 378
    :cond_2
    add-int/lit8 v0, v0, 0x1

    move-object p0, v1

    goto :goto_0

    .line 383
    :cond_3
    return-object v2
.end method

.method private static availability(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)Ljava/lang/String;
    .locals 2

    .line 386
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;->$SwitchMap$com$hozonauto$multiwindow$fresh$MusicDiscovery$Availability:[I

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    invoke-virtual {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 393
    const-string p0, "\u672c\u6b21\u67e5\u8be2\u5931\u8d25"

    return-object p0

    .line 392
    :pswitch_0
    const-string p0, "\u67e5\u8be2\u6743\u9650\u88ab\u62d2\u7edd"

    return-object p0

    .line 391
    :pswitch_1
    const-string p0, "\u6682\u4e0d\u53ef\u89c1\u6216\u672a\u5b89\u88c5"

    return-object p0

    .line 390
    :pswitch_2
    const-string p0, "\u76ee\u6807\u670d\u52a1\u672a\u58f0\u660e"

    return-object p0

    .line 389
    :pswitch_3
    const-string p0, "\u5e94\u7528\u6216\u670d\u52a1\u5df2\u505c\u7528"

    return-object p0

    .line 387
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

    .line 388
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

    .line 387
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

    .line 94
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 95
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

    .line 96
    const-string v4, "package"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "service"

    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->service:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    .line 97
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

    .line 95
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 98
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

    .line 99
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_1

    .line 100
    return-object p0

    .line 99
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "capacity"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static read(Landroid/content/SharedPreferences;)Ljava/util/LinkedHashMap;
    .locals 10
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

    .line 73
    const-string v0, "origin"

    const-string v1, "{\"version\":1,\"members\":[]}"

    const-string v2, "members"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 74
    const-string v1, "capacity"

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/high16 v4, 0x10000

    if-gt v3, v4, :cond_5

    .line 75
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 76
    const-string p0, "version"

    invoke-virtual {v3, p0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_4

    .line 77
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 78
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/16 v3, 0x20

    if-gt v2, v3, :cond_3

    .line 79
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 80
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 81
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 82
    const-string v4, "package"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "service"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "signers"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 83
    const/16 v7, 0xff

    invoke-static {v4, v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v7

    const-string v8, "identity"

    if-eqz v7, :cond_1

    const/16 v7, 0x200

    invoke-static {v5, v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validName(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 84
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "local_snapshot"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 86
    :try_start_0
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;->valueOf(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    nop

    .line 88
    new-instance v7, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-direct {v7, v4, v5, v6, v3}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)V

    .line 89
    invoke-virtual {v7}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_0

    .line 80
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 89
    :cond_0
    new-instance p0, Lorg/json/JSONException;

    const-string v0, "duplicate"

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :catch_0
    move-exception p0

    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 84
    :cond_1
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v8}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 91
    :cond_2
    return-object v1

    .line 78
    :cond_3
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 76
    :cond_4
    new-instance v0, Lorg/json/JSONException;

    invoke-direct {v0, p0}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_5
    new-instance p0, Lorg/json/JSONException;

    invoke-direct {p0, v1}, Lorg/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 10

    .line 176
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->writable:Z

    .line 177
    const-string v1, "\u76ee\u5f55\u8bfb\u53d6\u5931\u8d25\uff0c\u4fdd\u7559\u539f\u8bb0\u5f55\uff1b\u672c\u6b21\u7981\u6b62\u589e\u5220\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5\u3002"

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 178
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v3, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    const/4 v5, 0x0

    iget-wide v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide v8, p1

    move-object v4, p3

    invoke-static/range {v2 .. v9}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    return-object v0
.end method

.method private static run(Landroid/content/Context;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;J)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;
    .locals 18

    .line 103
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    move-object/from16 v3, p3

    const-string v12, "members"

    new-instance v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    const/4 v4, 0x0

    invoke-direct {v13, v4}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$1;)V

    .line 107
    :try_start_0
    const-string v4, "fresh_music_directory_v1"

    const/4 v14, 0x0

    invoke-virtual {v1, v4, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v15

    invoke-static {v15}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->read(Landroid/content/SharedPreferences;)Ljava/util/LinkedHashMap;

    move-result-object v4

    .line 108
    move-object v5, v4

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_read:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v7, v6

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v8, v7

    invoke-virtual {v8}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    move-object v10, v8

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_6

    move-object v14, v10

    move-wide/from16 v10, p4

    :try_start_1
    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_4

    .line 110
    nop

    .line 111
    iget-boolean v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v4, :cond_0

    return-object v13

    .line 112
    :cond_0
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    const/16 v16, 0x1

    if-eq v2, v4, :cond_17

    .line 113
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v4, :cond_1

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_add:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    .line 114
    :cond_1
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v4, :cond_2

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->member_remove:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    goto :goto_0

    :cond_2
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    .line 115
    :goto_0
    nop

    .line 116
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->retry:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v5, :cond_3

    goto/16 :goto_3

    .line 118
    :cond_3
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v5, :cond_5

    .line 119
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4

    move/from16 v0, v16

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    .line 120
    :goto_1
    if-nez v0, :cond_a

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->not_member:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto/16 :goto_4

    .line 121
    :cond_5
    invoke-virtual {v0}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 122
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->already_member:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_3

    .line 123
    :cond_6
    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    const/16 v6, 0x20

    if-lt v5, v6, :cond_7

    .line 124
    const-string v0, "\u6210\u5458\u5df2\u8fbe32\u4e2a\uff0c\u8bf7\u5148\u79fb\u9664\u4e0d\u9700\u8981\u7684\u6210\u5458\u3002"

    iput-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 125
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->capacity_limit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_3

    .line 127
    :cond_7
    iget-object v5, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->service:Ljava/lang/String;

    iget-object v7, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {v1, v5, v6, v7}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v5

    .line 128
    iget-object v6, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->validSigners(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    iget-object v6, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, v5, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->unavailable:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v0, v6, :cond_8

    goto :goto_2

    .line 132
    :cond_8
    invoke-virtual {v5}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->key()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    invoke-direct {v6, v5}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    invoke-virtual {v14, v0, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v0, v16

    goto :goto_4

    .line 130
    :cond_9
    :goto_2
    const-string v0, "\u5019\u9009\u5df2\u53d8\u5316\u6216\u8eab\u4efd\u4e0d\u53ef\u6838\u5bf9\uff0c\u8bf7\u5237\u65b0\u540e\u518d\u6dfb\u52a0\u3002"

    iput-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    .line 131
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->skipped:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 134
    :goto_3
    const/4 v0, 0x0

    :cond_a
    :goto_4
    if-nez v0, :cond_c

    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    if-eqz v0, :cond_b

    goto :goto_5

    :cond_b
    move-object/from16 v17, v14

    goto/16 :goto_f

    :cond_c
    :goto_5
    iget-boolean v0, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-eqz v0, :cond_16

    .line 135
    move-object v5, v4

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    move-object v6, v5

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    move-object v7, v6

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v8, v7

    invoke-virtual {v14}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    move-object v10, v8

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-object/from16 v17, v14

    move-object v14, v10

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 136
    nop

    .line 138
    :try_start_2
    invoke-static/range {v17 .. v17}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->encode(Ljava/util/LinkedHashMap;)Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-interface {v15}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v12, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_2

    .line 140
    if-eqz v4, :cond_d

    :try_start_3
    const-string v5, ""

    invoke-interface {v15, v12, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_d

    move/from16 v0, v16

    goto :goto_6

    .line 141
    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    goto :goto_8

    .line 140
    :cond_d
    const/4 v0, 0x0

    .line 141
    :goto_6
    goto :goto_9

    :catch_2
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    :goto_7
    const/4 v4, 0x0

    :goto_8
    move v0, v4

    .line 142
    :goto_9
    xor-int/lit8 v4, v0, 0x1

    sput-boolean v4, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    .line 143
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v0, :cond_e

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_a

    :cond_e
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 144
    :goto_a
    if-eqz v0, :cond_f

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_b

    :cond_f
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_b
    invoke-virtual/range {v17 .. v17}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 143
    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 145
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->directory_write:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eq v14, v4, :cond_12

    if-eqz v0, :cond_10

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->saved:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_c

    :cond_10
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_c
    move-object v5, v4

    .line 146
    if-eqz v0, :cond_11

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_d

    :cond_11
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_d
    move-object v6, v4

    invoke-virtual/range {v17 .. v17}, Ljava/util/LinkedHashMap;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 145
    move-wide/from16 v10, p4

    move-object v4, v14

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 147
    :cond_12
    if-eqz v0, :cond_15

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->add:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v0, :cond_13

    const-string v0, "\u5df2\u6dfb\u52a0\u6210\u5458\u610f\u56fe\u3002"

    goto :goto_e

    .line 148
    :cond_13
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;->remove:Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Action;

    if-ne v2, v0, :cond_14

    const-string v0, "\u5df2\u79fb\u9664\u6210\u5458\u610f\u56fe\u3002"

    goto :goto_e

    :cond_14
    const-string v0, "\u76ee\u5f55\u610f\u56fe\u5df2\u91cd\u65b0\u4fdd\u5b58\u3002"

    goto :goto_e

    .line 149
    :cond_15
    const-string v0, "\u4fdd\u5b58\u5931\u8d25\uff0c\u5f53\u524d\u8bb0\u5f55\u53ef\u80fd\u53ea\u5728\u5185\u5b58\u4e2d\uff0c\u8bf7\u91cd\u8bd5\uff1b\u4e0d\u4fdd\u8bc1\u91cd\u542f\u4fdd\u7559\u3002"

    :goto_e
    iput-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->message:Ljava/lang/String;

    goto :goto_f

    .line 134
    :cond_16
    move-object/from16 v17, v14

    goto :goto_f

    .line 112
    :cond_17
    move-object/from16 v17, v14

    .line 152
    :goto_f
    iget-boolean v0, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v0, :cond_18

    return-object v13

    .line 153
    :cond_18
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_start:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->requested:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    const/4 v7, 0x0

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 154
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->scan(Landroid/content/Context;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    move-result-object v0

    iput-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    .line 155
    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->truncated:Z

    if-eqz v0, :cond_19

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->capacity_limit:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v6, v0

    goto :goto_12

    .line 156
    :cond_19
    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsDenied:I

    if-nez v0, :cond_1c

    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsFailed:I

    if-eqz v0, :cond_1a

    goto :goto_11

    .line 157
    :cond_1a
    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1b

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->no_candidates:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_10

    :cond_1b
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_10
    move-object v6, v0

    goto :goto_12

    .line 156
    :cond_1c
    :goto_11
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->partial_result:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    move-object v6, v0

    .line 158
    :goto_12
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->discovery_end:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->channelsSucceeded:I

    if-nez v0, :cond_1d

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_13

    :cond_1d
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    :goto_13
    move-object v5, v0

    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    .line 159
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 158
    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 160
    iget-object v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->scan:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Scan;->candidates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    .line 161
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->candidate:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    iget-object v5, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->availability:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;->visible:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Availability;

    if-ne v5, v6, :cond_1e

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_15

    :cond_1e
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 162
    :goto_15
    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_16

    :cond_1f
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_16
    move-object v6, v2

    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 161
    const/4 v7, 0x1

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    goto :goto_14

    .line 163
    :cond_20
    invoke-virtual/range {v17 .. v17}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;

    .line 164
    iget-boolean v4, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->valid:Z

    if-nez v4, :cond_21

    return-object v13

    .line 165
    :cond_21
    iget-object v4, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->packageName:Ljava/lang/String;

    iget-object v5, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->service:Ljava/lang/String;

    iget-object v6, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->origin:Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;

    invoke-static {v1, v4, v5, v6}, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery;->inspect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Origin;)Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;

    move-result-object v12

    .line 166
    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_22

    iget-object v4, v12, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    iget-object v5, v2, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;->signers:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    move/from16 v4, v16

    goto :goto_18

    :cond_22
    const/4 v4, 0x0

    .line 167
    :goto_18
    move v5, v4

    sget-object v4, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;->identity_check:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;

    if-eqz v5, :cond_23

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->observed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_19

    :cond_23
    iget-object v6, v12, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_24

    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    goto :goto_19

    :cond_24
    sget-object v6, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;->failed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;

    .line 168
    :goto_19
    if-eqz v5, :cond_25

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->none:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1a

    :cond_25
    iget-object v5, v12, Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;->signers:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_26

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_unknown:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    goto :goto_1a

    :cond_26
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->identity_changed:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    :goto_1a
    iget-wide v8, v3, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;->generation:J

    .line 167
    const/4 v7, 0x1

    move-object v10, v6

    move-object v6, v5

    move-object v5, v10

    move-wide/from16 v10, p4

    invoke-static/range {v4 .. v11}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->directory(Lcom/hozonauto/multiwindow/fresh/Diagnostic$Event;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Result;Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;IJJ)V

    .line 170
    iget-object v4, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->members:Ljava/util/List;

    new-instance v5, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;

    invoke-direct {v5, v2, v12}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Row;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Member;Lcom/hozonauto/multiwindow/fresh/MusicDiscovery$Candidate;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    goto :goto_17

    .line 172
    :cond_27
    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->storageUncertain:Z

    iput-boolean v0, v13, Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;->uncertain:Z

    .line 173
    return-object v13

    .line 110
    :catch_4
    move-exception v0

    goto :goto_1b

    .line 109
    :catch_5
    move-exception v0

    goto :goto_1c

    .line 110
    :catch_6
    move-exception v0

    move-wide/from16 v10, p4

    :goto_1b
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->storage_failure:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v3, v10, v11, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object v0

    return-object v0

    .line 109
    :catch_7
    move-exception v0

    move-wide/from16 v10, p4

    :goto_1c
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;->malformed_directory:Lcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;

    invoke-static {v3, v10, v11, v0}, Lcom/hozonauto/multiwindow/fresh/MusicDirectory;->readFailure(Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Lease;JLcom/hozonauto/multiwindow/fresh/Diagnostic$Reason;)Lcom/hozonauto/multiwindow/fresh/MusicDirectory$Model;

    move-result-object v0

    return-object v0
.end method
