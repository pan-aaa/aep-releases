.class public final Lcom/hozonauto/multiwindow/fresh/MusicLyrics;
.super Ljava/lang/Object;
.source "MusicLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;,
        Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;,
        Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;,
        Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;,
        Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;
    }
.end annotation


# static fields
.field private static final DETAIL_BLUETOOTH:I = 0x2

.field private static final DETAIL_OEM:I = 0x1

.field private static final DETAIL_ROWS_3:I = 0x3

.field private static final DETAIL_ROWS_5:I = 0x5

.field private static final DETAIL_THIRD_PARTY:I = 0x0

.field private static final MAX_ENTRIES:I = 0x1000

.field private static final MAX_INPUT_CHARS:I = 0x10000

.field private static final META:Ljava/util/regex/Pattern;

.field private static final OEM_LOCK:Ljava/lang/Object;

.field private static final OEM_MAIN:Landroid/os/Handler;

.field private static final OEM_SCROLL_LINES:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OFFSET:Ljava/util/regex/Pattern;

.field private static final REQUESTS:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final RESULT_CANCELLED:I = 0x7

.field private static final RESULT_ERROR:I = 0x8

.field private static final RESULT_LOCAL_SYNC:I = 0x3

.field private static final RESULT_LOCAL_TEXT:I = 0x4

.field private static final RESULT_MISSING:I = 0x6

.field private static final RESULT_NONE:I = 0x0

.field private static final RESULT_PLAYER_SYNC:I = 0x1

.field private static final RESULT_PLAYER_TEXT:I = 0x2

.field private static final RESULT_TITLE_SCROLL:I = 0x5

.field private static final SEARCHER:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final TIMESTAMP:Ljava/util/regex/Pattern;

.field private static oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field private static oemIndex:I

.field private static oemInfo:Ljava/lang/Object;

.field private static oemLastTitle:Ljava/lang/String;

.field private static oemPlayerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field private static oemPlaying:Z

.field private static oemPosition:J

.field private static oemRaw:Ljava/lang/String;

.field private static oemRenderKey:Ljava/lang/String;

.field private static oemRequest:I

.field private static oemScrolling:Z

.field private static oemSource:I

.field private static oemTrack:Ljava/lang/String;


# instance fields
.field private closed:Z

.field private drawnResult:I

.field private frozenPosition:J

.field private havePosition:Z

.field private lastControlGap:I

.field private lastLyricGap:I

.field private lastRenderKey:Ljava/lang/String;

.field private lastTitle:Ljava/lang/String;

.field private latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

.field private final listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

.field private localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field private final lookup:Ljava/lang/Runnable;

.field private final main:Landroid/os/Handler;

.field private pendingDrawResult:I

.field private playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field private playerRaw:Ljava/lang/String;

.field private request:I

.field private retried:Z

.field private retryAt:J

.field private rows:I

.field private scrollMode:Z

.field private scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

.field private search:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private searchAttempted:Z

.field private source:I

.field private track:Ljava/lang/String;

.field private wasPlaying:Z


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 62
    const-string v0, "\\[(\\d{1,3}):(\\d{2})(?:[.:](\\d{1,3}))?\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->TIMESTAMP:Ljava/util/regex/Pattern;

    .line 63
    const-string v0, "\\[offset:([+-]?\\d+)\\]"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OFFSET:Ljava/util/regex/Pattern;

    .line 64
    const-string v0, "\\[(?:ar|ti|al|by|re|ve|length):.*?\\]"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->META:Ljava/util/regex/Pattern;

    .line 65
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->REQUESTS:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 66
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v0, 0x1

    invoke-direct {v7, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$1;

    invoke-direct {v8}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$1;-><init>()V

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    invoke-direct {v9}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x1e

    invoke-direct/range {v1 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->SEARCHER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 74
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_MAIN:Landroid/os/Handler;

    .line 75
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    .line 76
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    .line 81
    const-string v0, ""

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemTrack:Ljava/lang/String;

    .line 83
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRaw:Ljava/lang/String;

    .line 84
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    .line 88
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    .line 89
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;)V
    .locals 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->main:Landroid/os/Handler;

    .line 98
    const-string v0, ""

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerRaw:Ljava/lang/String;

    .line 99
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    .line 100
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    .line 101
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    .line 104
    const/4 v0, 0x3

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    .line 105
    const/4 v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    .line 115
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastLyricGap:I

    .line 116
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastControlGap:I

    .line 117
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$2;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lookup:Ljava/lang/Runnable;

    .line 124
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    .line 125
    return-void
.end method

.method static synthetic access$000(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Ljava/util/concurrent/Future;)Ljava/util/concurrent/Future;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->search:Ljava/util/concurrent/Future;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retried:Z

    return p0
.end method

.method static synthetic access$1402(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;J)J
    .locals 0

    .line 27
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retryAt:J

    return-wide p1
.end method

.method static synthetic access$1500(I)I
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->detailSource(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderCurrent()V

    return-void
.end method

.method static synthetic access$1700(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Landroid/os/Handler;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->display(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900()Ljava/lang/Object;
    .locals 1

    .line 27
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$200(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    return p0
.end method

.method static synthetic access$2000()I
    .locals 1

    .line 27
    sget v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    return v0
.end method

.method static synthetic access$2100()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 1

    .line 27
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0
.end method

.method static synthetic access$300(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Z
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeSynced()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->startSearch(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    return-void
.end method

.method static synthetic access$500(IIII)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parse(Ljava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    return p0
.end method

.method static synthetic access$900(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;)Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    return-object p0
.end method

.method private activeDocument()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0

    .line 232
    :cond_0
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollMode:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0

    .line 233
    :cond_1
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0

    .line 234
    :cond_2
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0

    .line 235
    :cond_3
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    return-object v0
.end method

.method private activeSynced()Z
    .locals 1

    .line 239
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeDocument()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    .line 240
    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private beginTrack(Ljava/lang/String;ILcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 6

    .line 188
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->cancelSearch(I)V

    .line 189
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    .line 190
    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    .line 191
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->nextRequest()I

    move-result p1

    iput p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    .line 192
    const-string p1, ""

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerRaw:Ljava/lang/String;

    .line 193
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 194
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 195
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 196
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    .line 197
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollMode:Z

    .line 198
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->searchAttempted:Z

    .line 199
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retryAt:J

    .line 200
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retried:Z

    .line 201
    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->drawnResult:I

    .line 202
    iget-wide v4, p3, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->frozenPosition:J

    .line 203
    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->havePosition:Z

    .line 204
    iget-boolean p3, p3, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    iput-boolean p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->wasPlaying:Z

    .line 205
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    .line 206
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    invoke-static {p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->detailSource(I)I

    move-result p2

    invoke-static {p1, v0, v1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 207
    return-void
.end method

.method private static bounded(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 374
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 375
    :cond_0
    const-string v0, "\r\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 376
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private cancelSearch(I)V
    .locals 3

    .line 306
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lookup:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 307
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->search:Ljava/util/concurrent/Future;

    .line 308
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->search:Ljava/util/concurrent/Future;

    .line 309
    if-nez v0, :cond_0

    return-void

    .line 310
    :cond_0
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 311
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->SEARCHER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    .line 312
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    const/4 v1, 0x5

    const/4 v2, 0x7

    invoke-static {v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 313
    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 371
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static clearOemView(Landroid/view/View;)V
    .locals 2

    .line 748
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 749
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$4;

    invoke-direct {v0, v1, p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$4;-><init>(ILandroid/view/View;)V

    .line 758
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne p0, v1, :cond_0

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 759
    :cond_0
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 760
    :goto_0
    return-void

    .line 748
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static contains(Ljava/lang/StringBuilder;Ljava/lang/String;)Z
    .locals 5

    .line 471
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 472
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 473
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 474
    :cond_1
    nop

    .line 475
    move v0, v1

    .line 476
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_4

    .line 477
    const-string v3, " / "

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    .line 478
    if-gez v4, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    .line 479
    :cond_2
    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v2

    .line 480
    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, v4

    .line 481
    goto :goto_0

    .line 482
    :cond_4
    return v1
.end method

.method private static detailSource(I)I
    .locals 1

    .line 344
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :cond_0
    if-gez p0, :cond_1

    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private static display(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;)Ljava/lang/String;
    .locals 1

    .line 577
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->interlude:Z

    if-eqz v0, :cond_0

    const-string p0, "\u266a \u95f4\u594f"

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->text:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method private static invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 4

    .line 831
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 832
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 833
    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    :goto_0
    return-object v0
.end method

.method private static listText(Ljava/util/List;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 592
    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 593
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 594
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x1000

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 595
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 596
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 597
    instance-of v4, v3, Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_1

    .line 598
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 599
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    const/high16 v5, 0x10000

    if-le v4, v5, :cond_3

    goto :goto_2

    .line 600
    :cond_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 595
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 602
    :cond_4
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 592
    :cond_5
    :goto_3
    const-string p0, ""

    return-object p0
.end method

.method private static log(IIII)V
    .locals 0

    .line 387
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->lyric(IIII)V

    .line 388
    return-void
.end method

.method private static nextRequest()I
    .locals 3

    .line 380
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->REQUESTS:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 381
    if-lez v0, :cond_0

    return v0

    .line 382
    :cond_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->REQUESTS:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    .line 383
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->REQUESTS:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method

.method public static oemClear(Landroid/view/View;)V
    .locals 1

    .line 708
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->resetOemLocked()V

    monitor-exit p0

    .line 709
    return-void

    .line 708
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static oemLyric(IILjava/util/List;Landroid/view/View;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "*>;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 674
    if-nez p3, :cond_0

    return-void

    .line 675
    :cond_0
    invoke-static {p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listText(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    .line 676
    invoke-static {p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parse(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    .line 680
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 681
    :try_start_0
    sget v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq p0, v2, :cond_1

    .line 682
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->resetOemLocked()V

    .line 683
    sput p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    .line 684
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->nextRequest()I

    move-result v2

    sput v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    .line 685
    sget v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->detailSource(I)I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 687
    :cond_1
    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    sput v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemIndex:I

    .line 688
    sput-object p2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRaw:Ljava/lang/String;

    .line 689
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlayerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 690
    sget-object p2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 691
    nop

    .line 692
    if-ne p0, v3, :cond_3

    if-eqz v0, :cond_2

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-nez v2, :cond_3

    :cond_2
    sget-boolean v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    if-eqz v2, :cond_3

    .line 693
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrollDocumentLocked()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    goto :goto_0

    .line 694
    :cond_3
    if-eqz v0, :cond_4

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v2, :cond_4

    .line 695
    sput-boolean v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    .line 696
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 698
    :cond_4
    :goto_0
    sput-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 699
    move v2, v4

    sget-wide v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPosition:J

    .line 700
    if-eqz p2, :cond_5

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    move v3, v2

    .line 701
    :goto_1
    const-string p2, ""

    sput-object p2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    .line 702
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 703
    if-eqz v3, :cond_6

    invoke-static {p3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clearOemView(Landroid/view/View;)V

    goto :goto_2

    .line 704
    :cond_6
    move v7, p0

    move v6, p1

    move-object v2, p3

    move-object v3, v0

    invoke-static/range {v2 .. v7}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderOem(Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)V

    .line 705
    :goto_2
    return-void

    .line 702
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static oemProgress(ILjava/lang/Object;Landroid/view/View;J)V
    .locals 9

    .line 656
    if-eqz p1, :cond_6

    if-nez p2, :cond_0

    goto :goto_2

    .line 658
    :cond_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    if-ne p0, v0, :cond_1

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemInfo:Ljava/lang/Object;

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 659
    if-nez v0, :cond_2

    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemUpdate(ILjava/lang/Object;Landroid/view/View;)V

    .line 663
    :cond_2
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 664
    :try_start_1
    sget v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    if-ne p0, v0, :cond_5

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemInfo:Ljava/lang/Object;

    if-eq p1, v0, :cond_3

    goto :goto_1

    .line 665
    :cond_3
    sget-boolean p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlaying:Z

    if-eqz p1, :cond_4

    const-wide/16 v0, 0x0

    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    sput-wide p3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPosition:J

    .line 666
    :cond_4
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 667
    sget v7, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemIndex:I

    .line 668
    sget-wide v5, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPosition:J

    .line 669
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 670
    move v8, p0

    move-object v3, p2

    invoke-static/range {v3 .. v8}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderOem(Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)V

    .line 671
    return-void

    .line 664
    :cond_5
    :goto_1
    :try_start_2
    monitor-exit v2

    return-void

    .line 669
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 658
    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    .line 656
    :cond_6
    :goto_2
    return-void
.end method

.method private static oemScrollDocumentLocked()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 8

    .line 736
    sget-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 737
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 739
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 740
    new-instance v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    const-wide/16 v5, -0x1

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v3, v7}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;-><init>(JLjava/lang/String;Z)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 741
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 742
    goto :goto_0

    .line 743
    :cond_1
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;-><init>(Ljava/util/ArrayList;ZZLjava/lang/String;I)V

    return-object v1

    .line 736
    :cond_2
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static oemTrackKey(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 713
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "|"

    if-eqz v0, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "|id|"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-ne p0, v1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 714
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 715
    if-ne p0, v1, :cond_2

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method

.method public static oemUpdate(ILjava/lang/Object;Landroid/view/View;)V
    .locals 12

    .line 606
    if-eqz p1, :cond_c

    if-nez p2, :cond_0

    goto/16 :goto_3

    .line 607
    :cond_0
    const-string v0, "getTitle"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 608
    const-string v0, "getArtist"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 609
    const-string v0, "getAlbum"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 610
    const-string v0, "getMediaId"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 611
    const-string v0, "getDuration"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    .line 612
    const-string v0, "getProgress"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 613
    const-string v0, "isPlaying"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readBoolean(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v9

    .line 614
    const-string v0, "getLyricIndex"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    long-to-int v10, v10

    .line 615
    const-string v0, "getLyricList"

    invoke-static {p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->readList(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    .line 616
    move v0, p0

    invoke-static/range {v0 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemTrackKey(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 617
    invoke-static {v11}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listText(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 620
    sget-object v3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 621
    :try_start_0
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemTrack:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v11, 0x0

    if-eqz v4, :cond_1

    sget v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    if-eq p0, v4, :cond_2

    .line 622
    :cond_1
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->resetOemLocked()V

    .line 623
    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemTrack:Ljava/lang/String;

    .line 624
    sput p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    .line 625
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->nextRequest()I

    move-result v1

    sput v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    .line 626
    sget v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->detailSource(I)I

    move-result v4

    invoke-static {v1, v5, v11, v4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 628
    :cond_2
    sput-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemInfo:Ljava/lang/Object;

    .line 629
    sput-boolean v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlaying:Z

    .line 630
    if-nez v9, :cond_3

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-nez v1, :cond_4

    :cond_3
    sput-wide v7, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPosition:J

    .line 631
    :cond_4
    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemIndex:I

    .line 632
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRaw:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 633
    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRaw:Ljava/lang/String;

    .line 634
    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parse(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v1

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlayerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 636
    :cond_5
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 637
    sget-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlayerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 638
    if-ne p0, v5, :cond_8

    if-eqz v2, :cond_6

    iget-boolean v4, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-nez v4, :cond_8

    .line 639
    :cond_6
    invoke-static {v6, v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->updateOemTitleScrollLocked(Ljava/lang/String;Z)V

    .line 640
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrollDocumentLocked()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v4

    .line 641
    if-eqz v4, :cond_7

    move-object v2, v4

    .line 642
    :cond_7
    goto :goto_0

    :cond_8
    if-eqz v2, :cond_7

    iget-boolean v4, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v4, :cond_7

    .line 643
    sput-boolean v11, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    .line 644
    sput-object v6, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    .line 645
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 647
    :goto_0
    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 648
    if-eqz v1, :cond_9

    if-nez v2, :cond_9

    goto :goto_1

    :cond_9
    move v5, v11

    .line 649
    :goto_1
    if-nez v2, :cond_a

    const-string v1, ""

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    .line 650
    :cond_a
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 651
    if-eqz v5, :cond_b

    invoke-static {p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clearOemView(Landroid/view/View;)V

    goto :goto_2

    .line 652
    :cond_b
    move v5, p0

    move-object v0, p2

    move-object v1, v2

    move-wide v2, v7

    move v4, v10

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderOem(Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)V

    .line 653
    :goto_2
    return-void

    .line 650
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 606
    :cond_c
    :goto_3
    return-void
.end method

.method private static parse(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 1

    .line 390
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parse(Ljava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object p0

    return-object p0
.end method

.method private static parse(Ljava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;
    .locals 25

    .line 393
    invoke-static/range {p0 .. p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 394
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 395
    :cond_0
    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    .line 396
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 397
    nop

    .line 398
    nop

    .line 399
    const-string v0, "\n"

    const/4 v5, -0x1

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 400
    array-length v0, v5

    const/16 v6, 0x1000

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 401
    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    :goto_0
    const/4 v15, 0x3

    const/4 v1, 0x2

    const/4 v6, 0x1

    if-ge v11, v7, :cond_e

    .line 402
    aget-object v10, v5, v11

    .line 403
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OFFSET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 404
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v16

    if-eqz v16, :cond_1

    .line 405
    :try_start_0
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 406
    goto :goto_1

    :catch_0
    move-exception v0

    const-wide/16 v13, 0x0

    .line 408
    :cond_1
    :goto_1
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->TIMESTAMP:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 409
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 410
    const/4 v9, 0x0

    .line 411
    :goto_2
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v17

    if-eqz v17, :cond_5

    .line 412
    nop

    .line 413
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parseDigits(Ljava/lang/String;)J

    move-result-wide v17

    .line 414
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parseDigits(Ljava/lang/String;)J

    move-result-wide v19

    .line 415
    invoke-virtual {v0, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 416
    nop

    .line 417
    if-eqz v9, :cond_3

    .line 418
    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parseDigits(Ljava/lang/String;)J

    move-result-wide v21

    .line 419
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-ne v12, v6, :cond_2

    const-wide/16 v23, 0x64

    mul-long v21, v21, v23

    goto :goto_3

    .line 420
    :cond_2
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v9, v1, :cond_4

    const-wide/16 v23, 0xa

    mul-long v21, v21, v23

    goto :goto_3

    .line 417
    :cond_3
    const-wide/16 v21, 0x0

    .line 422
    :cond_4
    :goto_3
    const-wide/32 v23, 0xea60

    mul-long v17, v17, v23

    const-wide/16 v23, 0x3e8

    mul-long v19, v19, v23

    add-long v17, v17, v19

    add-long v17, v17, v21

    move/from16 v19, v7

    add-long v6, v17, v13

    move-object/from16 v17, v2

    const-wide/16 v1, 0x0

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 423
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 424
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v9

    .line 425
    move-object/from16 v2, v17

    move/from16 v7, v19

    const/4 v1, 0x2

    const/4 v6, 0x1

    const/4 v12, 0x1

    goto :goto_2

    .line 426
    :cond_5
    move-object/from16 v17, v2

    move/from16 v19, v7

    const-wide/16 v1, 0x0

    invoke-virtual {v10, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 427
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 428
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->META:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OFFSET:Ljava/util/regex/Pattern;

    .line 429
    invoke-virtual {v0, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v17

    goto :goto_6

    .line 430
    :cond_6
    if-nez v12, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    const-string v0, ""

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    move-object/from16 v8, v17

    goto :goto_6

    .line 433
    :cond_8
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    .line 434
    move-object/from16 v8, v17

    invoke-virtual {v8, v7}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;

    .line 435
    if-nez v9, :cond_9

    .line 436
    new-instance v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {v9, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;-><init>(J)V

    .line 437
    invoke-virtual {v8, v7, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    :cond_9
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a

    const/4 v1, 0x1

    iput-boolean v1, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->interlude:Z

    goto :goto_5

    .line 440
    :cond_a
    const/4 v1, 0x1

    iget-object v2, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->contains(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 441
    iget-object v2, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    const-string v7, " / "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    :cond_b
    iget-object v2, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    const/4 v2, 0x0

    iput-boolean v2, v9, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->interlude:Z

    .line 445
    :cond_c
    :goto_5
    move-object/from16 v17, v8

    const-wide/16 v1, 0x0

    goto :goto_4

    .line 433
    :cond_d
    move-object/from16 v8, v17

    .line 401
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-object v2, v8

    move/from16 v7, v19

    const/4 v1, 0x0

    const/16 v6, 0x1000

    goto/16 :goto_0

    .line 447
    :cond_e
    move-object v8, v2

    move v1, v6

    move/from16 v20, v1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 448
    if-eqz v12, :cond_14

    .line 449
    invoke-virtual {v8}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 450
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;

    .line 451
    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    iget-wide v5, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->timeMs:J

    iget-object v7, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-boolean v8, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->interlude:Z

    if-eqz v8, :cond_f

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$MutableEntry;->text:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_f

    move/from16 v2, v20

    goto :goto_8

    :cond_f
    const/4 v2, 0x0

    :goto_8
    invoke-direct {v3, v5, v6, v7, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;-><init>(JLjava/lang/String;Z)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 452
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x1000

    if-lt v2, v3, :cond_10

    goto :goto_9

    .line 453
    :cond_10
    goto :goto_7

    .line 454
    :cond_11
    :goto_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    goto :goto_b

    :cond_12
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 455
    if-eqz p1, :cond_13

    move v5, v15

    goto :goto_a

    :cond_13
    move/from16 v5, v20

    :goto_a
    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;-><init>(Ljava/util/ArrayList;ZZLjava/lang/String;I)V

    move-object v1, v0

    .line 454
    :goto_b
    return-object v1

    .line 457
    :cond_14
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 458
    new-instance v3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    const-wide/16 v5, -0x1

    const/4 v7, 0x0

    invoke-direct {v3, v5, v6, v2, v7}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;-><init>(JLjava/lang/String;Z)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 459
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/16 v3, 0x1000

    if-lt v2, v3, :cond_15

    goto :goto_d

    .line 460
    :cond_15
    goto :goto_c

    .line 461
    :cond_16
    :goto_d
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v1, 0x0

    goto :goto_f

    :cond_17
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 462
    if-eqz p1, :cond_18

    const/4 v2, 0x4

    move v5, v2

    goto :goto_e

    :cond_18
    const/4 v5, 0x2

    :goto_e
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;-><init>(Ljava/util/ArrayList;ZZLjava/lang/String;I)V

    move-object v1, v0

    .line 461
    :goto_f
    return-object v1
.end method

.method private static parseDigits(Ljava/lang/String;)J
    .locals 2

    .line 466
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 467
    :catch_0
    move-exception p0

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static positionBucket(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;J)J
    .locals 1

    .line 339
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-nez v0, :cond_0

    const-wide/16 p0, -0x1

    return-wide p0

    .line 340
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result p1

    .line 341
    if-gez p1, :cond_1

    const-wide/16 p0, 0x0

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    iget-wide p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;->timeMs:J

    :goto_0
    return-wide p0
.end method

.method private static readBoolean(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 1

    .line 822
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static readList(Ljava/lang/Object;Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 826
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 827
    instance-of p1, p0, Ljava/util/List;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static readLong(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 817
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 818
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    return-wide p0
.end method

.method private static readString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 812
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->invoke(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 813
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method private renderCurrent()V
    .locals 7

    .line 316
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 317
    :cond_0
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeDocument()Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v0

    .line 318
    if-eqz v0, :cond_a

    iget-object v1, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    .line 326
    :cond_1
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    iget-wide v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_0

    :cond_2
    iget-wide v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->frozenPosition:J

    .line 327
    :goto_0
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v3, :cond_3

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result v3

    goto :goto_1

    :cond_3
    iget-boolean v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->scrolling:Z

    if-eqz v3, :cond_4

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_4
    const/4 v3, -0x1

    .line 328
    :goto_1
    iget v4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->render(JII)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;

    move-result-object v4

    .line 329
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->identity:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v0, v1, v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->positionBucket(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;J)J

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 330
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    return-void

    .line 331
    :cond_5
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    .line 332
    iget-boolean v1, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->visible:Z

    if-eqz v1, :cond_6

    iget v1, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->result:I

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->drawnResult:I

    if-eq v1, v2, :cond_6

    iget v1, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->result:I

    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    .line 333
    :cond_6
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    invoke-interface {v1, v4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;->changed(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;)V

    .line 334
    iget-boolean v1, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->interlude:Z

    if-eqz v1, :cond_7

    const/16 v0, 0x15

    goto :goto_2

    :cond_7
    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v0, :cond_8

    const/16 v0, 0x14

    goto :goto_2

    :cond_8
    const/16 v0, 0x16

    .line 335
    :goto_2
    iget v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    iget v2, v4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;->result:I

    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    const/4 v4, 0x5

    if-ne v3, v4, :cond_9

    goto :goto_3

    :cond_9
    const/4 v4, 0x3

    :goto_3
    invoke-static {v1, v0, v2, v4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 336
    return-void

    .line 319
    :cond_a
    :goto_4
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 320
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastRenderKey:Ljava/lang/String;

    .line 321
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    .line 322
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;

    iget v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    const/4 v6, 0x0

    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;-><init>(Ljava/lang/CharSequence;ZZII)V

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;->changed(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;)V

    .line 324
    :cond_b
    return-void

    .line 316
    :cond_c
    :goto_5
    return-void
.end method

.method private static renderOem(Landroid/view/View;Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)V
    .locals 10

    .line 764
    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 765
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/16 v1, 0x50

    if-lt v0, v1, :cond_1

    const/4 v0, 0x5

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    move v9, v0

    .line 766
    invoke-static {p1, p2, p3, p4, v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->visibleRows(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)Ljava/util/List;

    move-result-object v6

    .line 767
    div-int/lit8 v5, v9, 0x2

    .line 768
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "/"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget-object p5, p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->identity:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "/"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, "/"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 770
    sget-object p5, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_LOCK:Ljava/lang/Object;

    monitor-enter p5

    .line 771
    :try_start_0
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    monitor-exit p5

    return-void

    .line 772
    :cond_2
    sput-object p4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    .line 773
    sget v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRequest:I

    .line 774
    monitor-exit p5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 775
    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;

    move-object v4, p0

    move-object v3, p1

    move-wide v7, p2

    invoke-direct/range {v1 .. v9}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$5;-><init>(ILcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;Landroid/view/View;ILjava/util/List;JI)V

    .line 791
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    if-ne p0, p1, :cond_3

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 792
    :cond_3
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_MAIN:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 793
    :goto_1
    return-void

    .line 774
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit p5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 764
    :cond_4
    :goto_2
    return-void
.end method

.method private static resetOemLocked()V
    .locals 3

    .line 796
    const/4 v0, -0x1

    sput v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemSource:I

    .line 797
    const/4 v0, 0x0

    sput v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemIndex:I

    .line 798
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPosition:J

    .line 799
    sput-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlaying:Z

    .line 800
    const-string v1, ""

    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemTrack:Ljava/lang/String;

    .line 801
    const/4 v2, 0x0

    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemInfo:Ljava/lang/Object;

    .line 802
    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRaw:Ljava/lang/String;

    .line 803
    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    .line 804
    sput-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    .line 805
    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 806
    sput-object v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemPlayerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 807
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 808
    sput-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemRenderKey:Ljava/lang/String;

    .line 809
    return-void
.end method

.method private startSearch(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 13

    .line 244
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    if-gez v0, :cond_7

    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-eqz v0, :cond_0

    move-object v3, p0

    goto/16 :goto_7

    .line 245
    :cond_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_1

    move-object v4, v1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 246
    :goto_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    if-nez v0, :cond_2

    move-object v5, v1

    goto :goto_1

    :cond_2
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 247
    :goto_1
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_2
    move-object v6, v1

    .line 248
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    move-object v3, p0

    goto :goto_6

    .line 249
    :cond_4
    iget v9, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    .line 250
    iget-object v12, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    .line 251
    const-wide/16 v0, 0x0

    iget-wide v2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 252
    iget-boolean v10, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishui:Z

    .line 253
    iget-object v11, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    .line 254
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    const/4 v0, 0x0

    if-nez p1, :cond_5

    move p1, v0

    goto :goto_3

    :cond_5
    const/4 p1, 0x1

    :goto_3
    const/4 v1, 0x2

    invoke-static {v9, v1, v0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 256
    :try_start_0
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->SEARCHER:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v3, p0

    :try_start_1
    invoke-direct/range {v2 .. v12}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$3;-><init>(Lcom/hozonauto/multiwindow/fresh/MusicLyrics;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, v3, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->search:Ljava/util/concurrent/Future;
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    .line 302
    goto :goto_5

    .line 300
    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v3, p0

    .line 301
    :goto_4
    const/16 p1, 0x8

    const/4 v0, 0x3

    const/4 v1, 0x4

    invoke-static {v9, v1, p1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 303
    :goto_5
    return-void

    .line 248
    :cond_6
    move-object v3, p0

    :goto_6
    return-void

    .line 244
    :cond_7
    move-object v3, p0

    :goto_7
    return-void
.end method

.method private static trackKey(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;I)Ljava/lang/String;
    .locals 7

    .line 361
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->mediaId:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 362
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->artist:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 363
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->album:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 364
    const-wide/16 v3, 0x0

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->duration:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    .line 365
    const/4 v5, 0x1

    const-string v6, "|"

    if-ne p1, v5, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|id|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 366
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "|bt|"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 365
    :goto_0
    return-object p0

    .line 367
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishuiTrack:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    .line 368
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 367
    return-object p0
.end method

.method private static updateOemTitleScrollLocked(Ljava/lang/String;Z)V
    .locals 2

    .line 719
    if-eqz p1, :cond_5

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 720
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 721
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_4

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 722
    sget-boolean p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 723
    sput-boolean v0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemScrolling:Z

    .line 724
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 725
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 727
    :cond_1
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 728
    :cond_2
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v0, 0x40

    if-lt p1, v0, :cond_3

    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 729
    :cond_3
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->OEM_SCROLL_LINES:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 732
    :cond_4
    sput-object p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->oemLastTitle:Ljava/lang/String;

    .line 733
    return-void

    .line 719
    :cond_5
    :goto_0
    return-void
.end method

.method private updateTitleScroll(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V
    .locals 4

    .line 210
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    const/4 v1, 0x0

    const-string v2, ""

    const/4 v3, 0x1

    if-ne v0, v3, :cond_7

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeSynced()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 216
    :cond_0
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 217
    :goto_0
    iget-boolean p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz p1, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_1

    .line 218
    :cond_2
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 219
    iget-boolean p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollMode:Z

    if-nez p1, :cond_3

    .line 220
    iput-boolean v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollMode:Z

    .line 221
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->plain(Ljava/util/ArrayList;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 222
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->append(Ljava/lang/String;Z)V

    .line 224
    :cond_3
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    invoke-virtual {p1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->append(Ljava/lang/String;Z)V

    .line 225
    :cond_4
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    const/4 v0, 0x5

    const/4 v1, 0x2

    const/4 v3, 0x3

    invoke-static {p1, v3, v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 227
    :cond_5
    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    .line 228
    return-void

    .line 217
    :cond_6
    :goto_1
    return-void

    .line 211
    :cond_7
    :goto_2
    iget-object v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    iget-object p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :goto_3
    iput-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastTitle:Ljava/lang/String;

    .line 212
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollMode:Z

    .line 213
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 214
    return-void
.end method

.method private static visibleRows(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;JII)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;",
            "JII)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 580
    const/4 v0, 0x5

    if-lt p4, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    .line 581
    :goto_0
    iget-boolean p4, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz p4, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->indexAt(J)I

    move-result p3

    .line 582
    :cond_1
    const/4 p1, 0x0

    if-gez p3, :cond_2

    move p3, p1

    goto :goto_1

    :cond_2
    div-int/lit8 p2, v0, 0x2

    sub-int/2addr p3, p2

    .line 583
    :goto_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 584
    nop

    :goto_2
    if-ge p1, v0, :cond_5

    .line 585
    add-int p4, p3, p1

    .line 586
    if-ltz p4, :cond_4

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt p4, v1, :cond_3

    goto :goto_3

    :cond_3
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->entries:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;

    invoke-static {p4}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->display(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Entry;)Ljava/lang/String;

    move-result-object p4

    goto :goto_4

    :cond_4
    :goto_3
    const-string p4, " "

    :goto_4
    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 584
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 588
    :cond_5
    return-object p2
.end method


# virtual methods
.method public close()V
    .locals 7

    .line 177
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 178
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    .line 179
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->cancelSearch(I)V

    .line 180
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    .line 181
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 182
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 183
    iput-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->scrollingDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 184
    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->listener:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;

    iget v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    const/4 v6, 0x7

    const-string v2, ""

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;-><init>(Ljava/lang/CharSequence;ZZII)V

    invoke-interface {v0, v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Listener;->changed(Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Rendered;)V

    .line 185
    :cond_1
    return-void
.end method

.method observeDraw(III)V
    .locals 3

    .line 347
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-nez v0, :cond_3

    if-gtz p1, :cond_0

    goto :goto_1

    .line 348
    :cond_0
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    if-eqz v0, :cond_1

    .line 349
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->drawnResult:I

    .line 350
    const/4 v0, 0x0

    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->pendingDrawResult:I

    .line 351
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    const/16 v1, 0x17

    iget v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->drawnResult:I

    invoke-static {v0, v1, v2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    goto :goto_0

    .line 352
    :cond_1
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastLyricGap:I

    if-ne p2, p1, :cond_2

    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastControlGap:I

    if-ne p3, p1, :cond_2

    .line 353
    return-void

    .line 355
    :cond_2
    :goto_0
    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastLyricGap:I

    .line 356
    iput p3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lastControlGap:I

    .line 357
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    const/16 v0, 0x18

    invoke-static {p1, v0, p2, p3}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 358
    return-void

    .line 347
    :cond_3
    :goto_1
    return-void
.end method

.method public resize(I)V
    .locals 1

    .line 169
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-eqz v0, :cond_0

    return-void

    .line 170
    :cond_0
    const/4 v0, 0x5

    if-lt p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    .line 171
    :goto_0
    iget p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    if-ne p1, v0, :cond_2

    return-void

    .line 172
    :cond_2
    iput v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    .line 173
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderCurrent()V

    .line 174
    return-void
.end method

.method public update(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;I)V
    .locals 9

    .line 128
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->closed:Z

    if-nez v0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 129
    :cond_0
    const/4 v0, 0x3

    const/4 v1, 0x5

    if-lt p2, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    :goto_0
    iput v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->rows:I

    .line 130
    iput-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->latest:Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;

    .line 131
    iget p2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->oemSource:I

    .line 132
    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->trackKey(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;I)Ljava/lang/String;

    move-result-object v1

    .line 133
    iget-object v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->track:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct {p0, v1, p2, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->beginTrack(Ljava/lang/String;ILcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 134
    :cond_2
    iput p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->source:I

    .line 135
    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->wasPlaying:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->havePosition:Z

    if-nez v1, :cond_4

    .line 136
    :cond_3
    iget-wide v5, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->position:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->frozenPosition:J

    .line 137
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->havePosition:Z

    .line 139
    :cond_4
    iget-boolean v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->wasPlaying:Z

    .line 140
    iget-object v1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->lyrics:Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->bounded(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 141
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_6

    iget-object v5, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerRaw:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 142
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerRaw:Ljava/lang/String;

    .line 143
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isPlaceholder(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_5

    move-object v1, v6

    goto :goto_1

    :cond_5
    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->parse(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    move-result-object v1

    :goto_1
    iput-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 144
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->playerDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;->synced:Z

    if-eqz v1, :cond_6

    .line 145
    iput-object v6, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->localDocument:Lcom/hozonauto/multiwindow/fresh/MusicLyrics$Document;

    .line 146
    invoke-direct {p0, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->cancelSearch(I)V

    .line 149
    :cond_6
    invoke-direct {p0, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->updateTitleScroll(Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;)V

    .line 150
    iget-wide v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retryAt:J

    cmp-long v0, v0, v3

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->playing:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeSynced()Z

    move-result v0

    if-nez v0, :cond_7

    .line 151
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retryAt:J

    cmp-long v0, v5, v7

    if-ltz v0, :cond_7

    .line 152
    iput-wide v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retryAt:J

    .line 153
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->retried:Z

    .line 154
    iput-boolean v1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->searchAttempted:Z

    .line 155
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    .line 156
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->nextRequest()I

    move-result v3

    iput v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    .line 157
    iget v3, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    const/4 v4, 0x7

    invoke-static {v3, v4, v1, v0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 159
    :cond_7
    if-gez p2, :cond_8

    iget-boolean p2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->connected:Z

    if-eqz p2, :cond_8

    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->activeSynced()Z

    move-result p2

    if-nez p2, :cond_8

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->searchAttempted:Z

    if-nez p2, :cond_8

    iget-object p2, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->title:Ljava/lang/String;

    .line 160
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8

    .line 161
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->searchAttempted:Z

    .line 162
    iget p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->request:I

    iget-boolean p1, p1, Lcom/hozonauto/multiwindow/fresh/MusicPlayback$Snapshot;->qishui:Z

    const/4 v0, 0x6

    invoke-static {p2, v0, v1, p1}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->log(IIII)V

    .line 163
    iget-object p1, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->lookup:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2ee

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 165
    :cond_8
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/fresh/MusicLyrics;->renderCurrent()V

    .line 166
    return-void

    .line 128
    :cond_9
    :goto_2
    return-void
.end method
