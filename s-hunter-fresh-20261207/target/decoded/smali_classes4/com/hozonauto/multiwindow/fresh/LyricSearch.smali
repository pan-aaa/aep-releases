.class final Lcom/hozonauto/multiwindow/fresh/LyricSearch;
.super Ljava/lang/Object;
.source "LyricSearch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;,
        Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;
    }
.end annotation


# static fields
.field private static final ARTIST_SPLIT:Ljava/util/regex/Pattern;

.field private static final CACHE:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static final CACHE_LOCK:Ljava/lang/Object;

.field private static final CONNECT_TIMEOUT_MS:I = 0x578

.field private static final DETAIL_BAD_RESPONSE:I = 0xb

.field private static final DETAIL_CACHE_NEGATIVE:I = 0x4

.field private static final DETAIL_CACHE_POSITIVE:I = 0x3

.field private static final DETAIL_DEADLINE:I = 0x9

.field private static final DETAIL_EMPTY_RESPONSE:I = 0x8

.field private static final DETAIL_HTTP:I = 0x7

.field private static final DETAIL_INPUT_READY:I = 0x2

.field private static final DETAIL_INTERRUPTED:I = 0xa

.field private static final DETAIL_INVALID_TITLE:I = 0x1

.field private static final DETAIL_NONE:I = 0x0

.field private static final DETAIL_RATE_LIMIT:I = 0x5

.field private static final DETAIL_TRANSPORT:I = 0x6

.field private static final GATES:[Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

.field private static final MAX_BACKOFF_MS:J = 0x1d4c0L

.field private static final MAX_CACHE_BYTES:I = 0x80000

.field private static final MAX_CACHE_ENTRIES:I = 0x30

.field private static final MAX_DURATION_DELTA_MS:J = 0x1f40L

.field private static final MAX_INPUT_CHARS:I = 0x100

.field private static final MAX_LYRIC_CHARS:I = 0x10000

.field private static final MAX_QUERY_CHARS:I = 0x300

.field private static final MAX_RESPONSE_BYTES:I = 0x60000

.field private static final MAX_RESULTS:I = 0xa

.field private static final NEGATIVE_CACHE_MS:J = 0x7530L

.field private static final POSITIVE_CACHE_MS:J = 0x1499700L

.field private static final READ_TIMEOUT_MS:I = 0x708

.field private static final RESULT_CACHE_HIT:I = 0x6

.field private static final RESULT_CACHE_MISS:I = 0x7

.field private static final RESULT_CANCELLED:I = 0x5

.field private static final RESULT_EMPTY_LYRICS:I = 0xd

.field private static final RESULT_FAILED:I = 0x4

.field private static final RESULT_NO_RESULT:I = 0x3

.field private static final RESULT_OK:I = 0x2

.field private static final RESULT_PLAIN:I = 0xc

.field private static final RESULT_REJECTED:I = 0xa

.field private static final RESULT_SKIPPED:I = 0x8

.field private static final RESULT_STARTED:I = 0x1

.field private static final RESULT_SYNCED:I = 0xb

.field private static final RESULT_THROTTLED:I = 0x9

.field private static final SHARE_URI:Ljava/util/regex/Pattern;

.field private static final SOURCE_CACHE:I = 0x1

.field private static final SOURCE_KUGOU:I = 0x6

.field private static final SOURCE_LRCLIB:I = 0x3

.field private static final SOURCE_NETEASE:I = 0x2

.field private static final SOURCE_NONE:I = 0x0

.field private static final SOURCE_QISHUI:I = 0x4

.field private static final SOURCE_QQ:I = 0x5

.field private static final SPACE:Ljava/util/regex/Pattern;

.field private static final TIMESTAMP:Ljava/util/regex/Pattern;

.field private static final TIMESTAMP_REPLACE:Ljava/util/regex/Pattern;

.field private static final TITLE_NOTE:Ljava/util/regex/Pattern;

.field private static final TOTAL_BUDGET_MS:J = 0x3a98L

.field private static final VERSION_GROUPS:[[Ljava/lang/String;

.field private static final VERSION_NOTE:Ljava/util/regex/Pattern;

.field private static final VERSION_TERMS:[Ljava/lang/String;

.field private static cacheBytes:I


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 61
    const-string v0, "https://www\\.qishui\\.com/share/track\\?track_id=([0-9]{6,24})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->SHARE_URI:Ljava/util/regex/Pattern;

    .line 62
    const-string v0, "^(.{2,100}?)[\\s]*[\uff08(\u3010]([^()\uff08\uff09\u3010\u3011]{2,120})[)\uff09\u3011]$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TITLE_NOTE:Ljava/util/regex/Pattern;

    .line 63
    const-string v0, "(?i)live|remix|mix|cover|instrumental|demo|remaster|acoustic|dj|feat|\u7248|\u5531|\u4f34\u594f|\u5347\u8c03|\u964d\u8c03|\u52a0\u901f|\u6162\u901f|\u7eaf\u97f3\u4e50|\u73b0\u573a|\u539f\u58f0|\u4e32\u70e7|\u5408\u8f91|\u6292\u60c5|\u7ec4\u66f2"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_NOTE:Ljava/util/regex/Pattern;

    .line 80
    const-string v0, "\\[(\\d{1,3}:\\d{2}(?:[.:]\\d{1,3})?)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP:Ljava/util/regex/Pattern;

    .line 81
    const-string v0, "\\[\\d{1,3}:\\d{2}(?:[.:]\\d{1,3})?\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP_REPLACE:Ljava/util/regex/Pattern;

    .line 82
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->SPACE:Ljava/util/regex/Pattern;

    .line 83
    const-string v0, "(?i)\\s*(?:,|\u3001|/|&|\\+|;|\\bfeat(?:uring)?\\b|\\bwith\\b)\\s*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->ARTIST_SPLIT:Ljava/util/regex/Pattern;

    .line 84
    const-string v23, "\u5347\u8c03\u7248"

    const-string v24, "\u964d\u8c03\u7248"

    const-string v1, "liveversion"

    const-string v2, "live"

    const-string v3, "\u73b0\u573a\u7248"

    const-string v4, "\u73b0\u573a"

    const-string v5, "\u6f14\u5531\u4f1a"

    const-string v6, "coverversion"

    const-string v7, "cover"

    const-string v8, "\u7ffb\u5531\u7248"

    const-string v9, "\u7ffb\u5531"

    const-string v10, "dj"

    const-string v11, "remix"

    const-string v12, "mix"

    const-string v13, "karaoke"

    const-string v14, "instrumental"

    const-string v15, "\u4f34\u594f"

    const-string v16, "\u7eaf\u97f3\u4e50"

    const-string v17, "demo"

    const-string v18, "\u8bd5\u542c\u7248"

    const-string v19, "remastered"

    const-string v20, "remaster"

    const-string v21, "\u91cd\u5236\u7248"

    const-string v22, "\u91cd\u5f55\u7248"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_TERMS:[Ljava/lang/String;

    .line 89
    const-string v0, "\u73b0\u573a\u7248"

    const-string v1, "\u6f14\u5531\u4f1a"

    const-string v2, "live"

    const-string v3, "liveversion"

    const-string v4, "\u73b0\u573a"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "\u7ffb\u5531"

    const-string v1, "\u7ffb\u5531\u7248"

    const-string v2, "cover"

    const-string v3, "coverversion"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "dj"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "remix"

    const-string v1, "mix"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "\u4f34\u594f"

    const-string v1, "\u7eaf\u97f3\u4e50"

    const-string v2, "karaoke"

    const-string v3, "instrumental"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "demo"

    const-string v1, "\u8bd5\u542c\u7248"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "\u91cd\u5236\u7248"

    const-string v1, "\u91cd\u5f55\u7248"

    const-string v2, "remaster"

    const-string v3, "remastered"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "\u5347\u8c03"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "\u964d\u8c03"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "\u52a0\u901f"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "\u6162\u901f"

    const-string v1, "\u964d\u901f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "\u5973\u751f\u7248"

    const-string v1, "\u5973\u58f0\u7248"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "\u7537\u751f\u7248"

    const-string v1, "\u7537\u58f0\u7248"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    filled-new-array/range {v5 .. v17}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_GROUPS:[[Ljava/lang/String;

    .line 100
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE_LOCK:Ljava/lang/Object;

    .line 101
    new-instance v0, Ljava/util/LinkedHashMap;

    const/16 v1, 0x10

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    .line 103
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    const/4 v1, 0x0

    const/4 v2, 0x0

    aput-object v2, v0, v1

    aput-object v2, v0, v3

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    const-wide/16 v2, 0xfa

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;-><init>(J)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    const-wide/16 v2, 0x1f4

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;-><init>(J)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    const-wide/16 v2, 0x190

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;-><init>(J)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    const-wide/16 v2, 0x15e

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;-><init>(J)V

    const/4 v4, 0x5

    aput-object v1, v0, v4

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    invoke-direct {v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;-><init>(J)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sput-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->GATES:[Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static absoluteDifference(JJ)J
    .locals 5

    .line 782
    cmp-long v0, p0, p2

    const-wide v1, 0x7fffffffffffffffL

    const-wide/16 v3, 0x0

    if-ltz v0, :cond_1

    sub-long/2addr p0, p2

    cmp-long p2, p0, v3

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    move-wide v1, p0

    :goto_0
    return-wide v1

    .line 783
    :cond_1
    sub-long/2addr p2, p0

    cmp-long p0, p2, v3

    if-gez p0, :cond_2

    goto :goto_1

    :cond_2
    move-wide v1, p2

    :goto_1
    return-wide v1
.end method

.method static synthetic access$000()[Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;
    .locals 1

    .line 26
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->GATES:[Lcom/hozonauto/multiwindow/fresh/LyricSearch$ProviderGate;

    return-object v0
.end method

.method static synthetic access$100()Z
    .locals 1

    .line 26
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->queryUrl(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 0

    .line 26
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->parseNetease(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 0

    .line 26
    invoke-static/range {p0 .. p5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->parseLrclib(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 26
    invoke-static/range {p0 .. p6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->parseCatalog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(II[I)V
    .locals 0

    .line 26
    invoke-static {p0, p1, p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->emitRejections(II[I)V

    return-void
.end method

.method static synthetic access$1500(Ljava/util/List;)Z
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->ambiguous(Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Ljava/util/List;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->bestLrclibChoice(Ljava/util/List;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->parseNeteaseLyric(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Ljava/lang/String;I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 26
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->decodeLyrics(Ljava/lang/String;I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->better(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(IIII)V
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/String;JI)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 0

    .line 26
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->get(Ljava/lang/String;JI)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(J)I
    .locals 0

    .line 26
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->bounded(J)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;)I
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->statusDetail(Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;
    .locals 0

    .line 26
    invoke-static/range {p0 .. p6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->qishuiCandidate(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->sentences(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->canonicalArtist(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ambiguous(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;",
            ">;)Z"
        }
    .end annotation

    .line 787
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 788
    :cond_0
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    .line 789
    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    .line 790
    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->id:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    iget v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    iget v4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    if-ne v3, v4, :cond_2

    iget-wide v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    iget-wide v5, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->durationDifferenceMs:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_2

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->artist:Ljava/lang/String;

    .line 792
    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->artist:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->title:Ljava/lang/String;

    .line 793
    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->title:Ljava/lang/String;

    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->album:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->album:Ljava/lang/String;

    .line 794
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->album:Ljava/lang/String;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    move v2, v1

    goto :goto_0

    :cond_2
    nop

    .line 790
    :goto_0
    return v2
.end method

.method private static artistSimilarity(Ljava/lang/String;Ljava/lang/String;)I
    .locals 9

    .line 710
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 711
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 712
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 713
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 p0, 0x1e

    return p0

    .line 714
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x3

    if-lt v2, v4, :cond_2

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 715
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v2, v4, :cond_4

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const/16 p0, 0x17

    return p0

    .line 716
    :cond_4
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->ARTIST_SPLIT:Ljava/util/regex/Pattern;

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 717
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->ARTIST_SPLIT:Ljava/util/regex/Pattern;

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p1

    .line 718
    array-length v0, p0

    move v1, v3

    :goto_0
    if-ge v1, v0, :cond_9

    aget-object v2, p0, v1

    .line 719
    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 720
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_5

    goto :goto_2

    .line 721
    :cond_5
    array-length v5, p1

    move v6, v3

    :goto_1
    if-ge v6, v5, :cond_8

    aget-object v7, p1, v6

    .line 722
    invoke-static {v7}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 723
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 p0, 0x14

    return p0

    .line 724
    :cond_6
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v8, v4, :cond_7

    invoke-virtual {v7, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 p0, 0x10

    return p0

    .line 721
    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 718
    :cond_8
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 727
    :cond_9
    return v3

    .line 712
    :cond_a
    :goto_3
    return v3
.end method

.method private static bestLrclibChoice(Ljava/util/List;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;",
            ">;)",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;"
        }
    .end annotation

    .line 896
    nop

    .line 897
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    .line 898
    iget-object v2, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    if-nez v2, :cond_0

    goto :goto_0

    .line 899
    :cond_0
    new-instance v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    iget-object v3, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    const/4 v4, 0x3

    invoke-direct {v2, v1, v3, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;I)V

    .line 900
    invoke-static {v2, v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->better(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, v2

    .line 901
    :cond_1
    goto :goto_0

    .line 902
    :cond_2
    return-object v0
.end method

.method private static better(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z
    .locals 3

    .line 906
    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 907
    :cond_0
    iget-object v1, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean v1, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    iget-object v2, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean v2, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eq v1, v2, :cond_1

    .line 908
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    return p0

    .line 909
    :cond_1
    iget-object p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->candidate:Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    iget-object p1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->candidate:Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    iget p1, p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->score:I

    if-le p0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static bounded(J)I
    .locals 2

    .line 941
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 942
    :cond_0
    const-wide/32 v0, 0xffff

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method

.method private static cacheGet(Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;
    .locals 5

    .line 235
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 236
    :try_start_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;

    .line 237
    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return-object v2

    .line 238
    :cond_0
    iget-wide v3, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->expiresAt:J

    cmp-long p1, v3, p1

    if-gtz p1, :cond_1

    .line 239
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    sget p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    iget p1, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->bytes:I

    sub-int/2addr p0, p1

    sput p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    .line 241
    monitor-exit v0

    return-object v2

    .line 243
    :cond_1
    monitor-exit v0

    return-object v1

    .line 244
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static cacheKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 3

    .line 229
    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-lez v2, :cond_0

    long-to-double p3, p3

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p3, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 230
    :cond_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cachePut(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 8

    .line 248
    if-nez p1, :cond_0

    const-wide/16 v0, 0x7530

    goto :goto_0

    :cond_0
    const-wide/32 v0, 0x1499700

    .line 249
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    if-nez p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    :goto_1
    add-int/2addr v2, v3

    .line 250
    const/high16 v3, 0x80000

    if-le v2, v3, :cond_2

    return-void

    .line 251
    :cond_2
    sget-object v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE_LOCK:Ljava/lang/Object;

    monitor-enter v4

    .line 252
    :try_start_0
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, p0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;

    .line 253
    if-eqz v5, :cond_3

    sget v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    iget v5, v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->bytes:I

    sub-int/2addr v6, v5

    sput v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    .line 254
    :cond_3
    :goto_2
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->size()I

    move-result v5

    const/16 v6, 0x30

    if-ge v5, v6, :cond_4

    sget v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    add-int/2addr v5, v2

    if-le v5, v3, :cond_5

    .line 255
    :cond_4
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 256
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_6

    .line 261
    :cond_5
    new-instance v3, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;

    add-long/2addr p2, v0

    invoke-direct {v3, p1, p2, p3, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;-><init>(Ljava/lang/String;JI)V

    .line 262
    sget-object p1, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->CACHE:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, p0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    sget p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    add-int/2addr p0, v2

    sput p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    .line 264
    monitor-exit v4

    .line 265
    return-void

    .line 257
    :cond_6
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;

    .line 258
    sget v7, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    iget v6, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->bytes:I

    sub-int/2addr v7, v6

    sput v7, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheBytes:I

    .line 259
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 260
    goto :goto_2

    .line 264
    :catchall_0
    move-exception p0

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static canonicalArtist(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 731
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 732
    const-string v0, "\u6469\u767b\u5144\u5f1f\u5218\u5b87\u5b81"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u5218\u5b87\u5b81"

    :cond_0
    return-object p0
.end method

.method private static cleanField(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 219
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 220
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x100

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 221
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ge v3, v2, :cond_2

    .line 222
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 223
    const/16 v4, 0x20

    if-lt v3, v4, :cond_1

    const/16 v4, 0x7f

    if-eq v3, v4, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 221
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 225
    :cond_2
    sget-object p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->SPACE:Ljava/util/regex/Pattern;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static decodeLyrics(Ljava/lang/String;I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 550
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 551
    const/4 p0, 0x5

    const/4 v1, 0x0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, v1

    .line 552
    :goto_0
    const/4 p1, -0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    const-string v3, "code"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "retcode"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_1
    const-string v3, "status"

    invoke-virtual {v0, v3, p1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const/16 v3, 0xc8

    if-eq p1, v3, :cond_3

    .line 553
    :cond_2
    :goto_1
    return-object v2

    .line 554
    :cond_3
    if-eqz p0, :cond_4

    const-string p0, "lyric"

    goto :goto_2

    :cond_4
    const-string p0, "content"

    :goto_2
    const-string p1, ""

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 555
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    return-object v2

    .line 556
    :cond_5
    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 557
    array-length p1, p0

    const/high16 v0, 0x40000

    if-le p1, v0, :cond_6

    return-object v2

    .line 558
    :cond_6
    new-instance p1, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 559
    const p0, 0xfffd

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_7

    return-object v2

    .line 560
    :cond_7
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method private static diagnostic(IIII)V
    .locals 0

    .line 210
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/Diagnostic;->lyric(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 212
    :goto_1
    return-void
.end method

.method private static emitRejections(II[I)V
    .locals 3

    .line 913
    const/4 v0, 0x1

    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 914
    aget v1, p2, v0

    if-lez v1, :cond_0

    mul-int/lit8 v1, v0, 0x64

    aget v2, p2, v0

    add-int/2addr v1, v2

    const/16 v2, 0xa

    invoke-static {p0, p1, v2, v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 913
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 916
    :cond_1
    return-void
.end method

.method private static encode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 282
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "+"

    const-string v1, "%20"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static find(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;
    .locals 29

    .line 134
    move/from16 v1, p5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 135
    const-wide/16 v4, 0x3a98

    add-long/2addr v2, v4

    .line 136
    const/16 v0, 0xa

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v1, v0, v4, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 138
    invoke-static/range {p0 .. p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cleanField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 139
    invoke-static/range {p1 .. p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cleanField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 140
    invoke-static/range {p2 .. p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cleanField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 141
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v6

    const/16 v14, 0xb

    const/4 v15, 0x0

    const/4 v8, 0x5

    if-eqz v6, :cond_0

    .line 142
    invoke-static {v1, v14, v8, v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 143
    invoke-static {v1, v8, v5, v5, v15}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 145
    :cond_0
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v11, 0x3

    if-nez v6, :cond_1

    .line 146
    invoke-static {v1, v14, v0, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 147
    invoke-static {v1, v11, v5, v5, v15}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 149
    :cond_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v6, 0x2

    if-nez v0, :cond_2

    move v0, v11

    goto :goto_0

    :cond_2
    move v0, v6

    :goto_0
    invoke-static {v1, v14, v6, v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p6, :cond_3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "q:"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-object/from16 v13, p7

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_1

    :cond_3
    move-object/from16 v13, p7

    const-string v12, "other"

    :goto_1
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v12, "|"

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v11, p3

    invoke-static {v7, v9, v10, v11, v12}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 152
    move-object/from16 v16, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    invoke-static {v14, v6, v7}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cacheGet(Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;

    move-result-object v0

    .line 153
    const/4 v6, 0x6

    const/16 v7, 0xc

    const/4 v4, 0x4

    if-eqz v0, :cond_6

    .line 154
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v1, v8, v5, v5, v15}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 155
    :cond_4
    nop

    .line 156
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->lyric:Ljava/lang/String;

    if-nez v2, :cond_5

    move v11, v4

    goto :goto_2

    :cond_5
    const/4 v11, 0x3

    .line 155
    :goto_2
    invoke-static {v1, v7, v6, v11}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 157
    iget-object v2, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->lyric:Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isSynchronized(Ljava/lang/String;)Z

    move-result v2

    iget-object v0, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$CacheEntry;->lyric:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v1, v6, v3, v2, v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 159
    :cond_6
    const/4 v0, 0x7

    invoke-static {v1, v7, v0, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 161
    invoke-static/range {v16 .. v16}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->mainTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 162
    const/4 v0, 0x2

    const/4 v7, 0x3

    filled-new-array {v4, v0, v8, v6, v7}, [I

    move-result-object v19

    .line 163
    nop

    .line 164
    nop

    .line 165
    nop

    .line 166
    const/16 v17, 0x1

    xor-int/lit8 v0, p6, 0x1

    move v6, v0

    move/from16 v21, v5

    move-object v4, v15

    const/16 v20, 0x1

    :goto_3
    if-ge v6, v8, :cond_f

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_f

    .line 167
    aget v5, v19, v6

    .line 168
    rsub-int/lit8 v0, v6, 0x5

    const/16 v17, 0x1

    add-int/lit8 v0, v0, -0x1

    int-to-long v7, v0

    const-wide/16 v23, 0x6a4

    mul-long v7, v7, v23

    .line 169
    sub-long v7, v2, v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v23

    const-wide/16 v25, 0x11f8

    move-wide/from16 v27, v2

    add-long v2, v23, v25

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    .line 170
    move v7, v6

    new-instance v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;

    invoke-direct {v6, v5, v1, v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;-><init>(IIJ)V

    .line 171
    const/16 v0, 0x1e

    const/4 v3, 0x1

    invoke-static {v1, v0, v3, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 172
    nop

    .line 174
    move-object/from16 v2, v16

    move/from16 v16, v7

    move-object v7, v2

    move-object/from16 v8, v18

    const/4 v2, 0x5

    const/16 v17, 0xc

    const/16 v22, 0x3

    :try_start_0
    invoke-virtual/range {v6 .. v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->search(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    const/16 v11, 0xb

    goto :goto_4

    .line 175
    :catch_0
    move-exception v0

    .line 176
    const/16 v11, 0xb

    iput v11, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    move-object v0, v15

    .line 178
    :goto_4
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v12

    if-eqz v12, :cond_7

    move v12, v2

    goto :goto_5

    :cond_7
    if-eqz v0, :cond_9

    .line 179
    iget-object v12, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean v12, v12, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eqz v12, :cond_8

    move v12, v11

    goto :goto_5

    :cond_8
    move/from16 v12, v17

    goto :goto_5

    .line 180
    :cond_9
    iget v12, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    if-ne v12, v2, :cond_a

    const/16 v12, 0x9

    goto :goto_5

    .line 181
    :cond_a
    iget v12, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    if-eqz v12, :cond_b

    const/4 v12, 0x4

    goto :goto_5

    :cond_b
    move/from16 v12, v22

    .line 182
    :goto_5
    mul-int/lit8 v5, v5, 0x64

    iget v13, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    add-int/2addr v5, v13

    const/16 v13, 0x27

    invoke-static {v1, v13, v12, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 183
    iget v5, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->failure:I

    if-nez v5, :cond_c

    move v5, v3

    goto :goto_6

    :cond_c
    const/4 v5, 0x0

    :goto_6
    and-int v20, v20, v5

    .line 184
    iget-boolean v5, v6, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Attempt;->retryable:Z

    or-int v21, v21, v5

    .line 185
    if-eqz v0, :cond_d

    invoke-static {v0, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->better(Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;)Z

    move-result v5

    if-eqz v5, :cond_d

    move-object v4, v0

    .line 186
    :cond_d
    if-eqz v4, :cond_e

    iget-object v0, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eqz v0, :cond_e

    move/from16 v6, v21

    goto :goto_7

    .line 166
    :cond_e
    add-int/lit8 v6, v16, 0x1

    move-wide/from16 v11, p3

    move-object/from16 v13, p7

    move-object/from16 v16, v7

    move-object/from16 v18, v8

    move/from16 v7, v22

    const/4 v5, 0x0

    move v8, v2

    move-wide/from16 v2, v27

    goto/16 :goto_3

    :cond_f
    move/from16 v22, v7

    move v2, v8

    const/4 v3, 0x1

    const/16 v11, 0xb

    const/16 v17, 0xc

    .line 188
    move/from16 v6, v21

    :goto_7
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v5, 0x0

    invoke-static {v1, v2, v5, v5, v15}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 189
    :cond_10
    const/4 v5, 0x0

    if-eqz v4, :cond_15

    .line 190
    iget-object v0, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-boolean v0, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    .line 191
    if-nez v0, :cond_11

    if-nez v6, :cond_12

    :cond_11
    iget-object v2, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-object v2, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->text:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-static {v14, v2, v7, v8}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cachePut(Ljava/lang/String;Ljava/lang/String;J)V

    .line 192
    :cond_12
    if-eqz v0, :cond_13

    move v2, v11

    goto :goto_8

    :cond_13
    move/from16 v2, v17

    :goto_8
    move/from16 v17, v3

    iget v3, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->source:I

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricChoice;->payload:Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    iget-object v4, v4, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->text:Ljava/lang/String;

    if-nez v0, :cond_14

    if-eqz v6, :cond_14

    move/from16 v6, v17

    goto :goto_9

    :cond_14
    move v6, v5

    :goto_9
    move-object v5, v4

    move v4, v0

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0

    .line 194
    :cond_15
    if-eqz v20, :cond_16

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v14, v15, v0, v1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->cachePut(Ljava/lang/String;Ljava/lang/String;J)V

    .line 195
    :cond_16
    if-eqz v20, :cond_17

    move/from16 v2, v22

    goto :goto_a

    :cond_17
    const/4 v2, 0x4

    :goto_a
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move/from16 v1, p5

    invoke-static/range {v1 .. v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object v0

    return-object v0
.end method

.method private static finish(IIIZLjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;
    .locals 6

    .line 199
    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->finish(IIIZLjava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    move-result-object p0

    return-object p0
.end method

.method private static finish(IIIZLjava/lang/String;Z)Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;
    .locals 0

    .line 203
    mul-int/lit8 p2, p2, 0xa

    if-eqz p3, :cond_0

    const/4 p3, 0x2

    goto :goto_0

    :cond_0
    if-nez p4, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    const/4 p3, 0x1

    :goto_0
    add-int/2addr p2, p3

    .line 204
    const/16 p3, 0x13

    invoke-static {p0, p3, p1, p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->diagnostic(IIII)V

    .line 205
    new-instance p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;

    invoke-direct {p0, p4, p5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$Outcome;-><init>(Ljava/lang/String;Z)V

    return-object p0
.end method

.method private static get(Ljava/lang/String;JI)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;
    .locals 12

    .line 427
    nop

    .line 429
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0

    .line 478
    nop

    .line 429
    return-object p0

    .line 430
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v2, p1, v2

    .line 431
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const/4 v5, 0x4

    if-gtz v4, :cond_1

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0

    .line 478
    nop

    .line 431
    return-object p0

    .line 432
    :cond_1
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 433
    const-string p0, "https"

    invoke-virtual {v4}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const/4 v6, 0x5

    if-nez p0, :cond_2

    invoke-static {v0, v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0

    .line 478
    nop

    .line 433
    return-object p0

    .line 434
    :cond_2
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 435
    :try_start_1
    const-string v1, "GET"

    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 436
    const-wide/16 v7, 0x578

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v1, v7

    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 437
    const-wide/16 v7, 0x708

    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-virtual {p0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 438
    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    .line 439
    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 440
    if-ne p3, v5, :cond_3

    const/high16 v1, 0x100000

    goto :goto_0

    :cond_3
    const/high16 v1, 0x60000

    .line 441
    :goto_0
    const-string v2, "Accept"

    const-string v3, "application/json"

    invoke-virtual {p0, v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    const-string v2, "Accept-Charset"

    const-string v3, "utf-8"

    invoke-virtual {p0, v2, v3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 443
    const-string v2, "User-Agent"

    const/4 v3, 0x2

    const/4 v4, 0x3

    if-eq p3, v4, :cond_7

    .line 444
    const-string v7, "Referer"

    if-ne p3, v3, :cond_4

    :try_start_2
    const-string v8, "https://music.163.com/"

    invoke-virtual {p0, v7, v8}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    :cond_4
    if-ne p3, v6, :cond_5

    const-string v6, "https://y.qq.com/"

    invoke-virtual {p0, v7, v6}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    :cond_5
    if-ne p3, v5, :cond_6

    const-string p3, "https://www.qishui.com/"

    invoke-virtual {p0, v7, p3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    :cond_6
    const-string p3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 Chrome/120.0 Mobile Safari/537.36"

    invoke-virtual {p0, v2, p3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 450
    :cond_7
    const-string p3, "HozonLyricSearch/1.0 (Android)"

    invoke-virtual {p0, v2, p3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    :goto_1
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result p3

    .line 453
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 478
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 453
    :cond_8
    return-object p1

    .line 454
    :cond_9
    const/16 v2, 0xc8

    if-eq p3, v2, :cond_b

    :try_start_3
    invoke-static {p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status(I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 478
    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 454
    :cond_a
    return-object p1

    .line 455
    :cond_b
    :try_start_4
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getContentLengthLong()J

    move-result-wide v6

    .line 456
    int-to-long v8, v1

    cmp-long v2, v6, v8

    if-lez v2, :cond_d

    invoke-static {p3, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 478
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 456
    :cond_c
    return-object p1

    .line 457
    :cond_d
    :try_start_5
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 458
    if-nez v2, :cond_f

    invoke-static {p3, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 478
    if-eqz p0, :cond_e

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 458
    :cond_e
    return-object p1

    .line 460
    :cond_f
    :try_start_6
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 461
    const/16 v7, 0x1000

    :try_start_7
    new-array v7, v7, [B

    .line 462
    move v8, v0

    .line 464
    :goto_2
    invoke-virtual {v2, v7}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_19

    .line 465
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v10

    if-eqz v10, :cond_12

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 472
    :try_start_8
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v2, :cond_10

    :try_start_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 478
    :cond_10
    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 465
    :cond_11
    return-object p1

    .line 466
    :cond_12
    :try_start_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    cmp-long v10, v10, p1

    if-ltz v10, :cond_15

    invoke-static {v0, v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 472
    :try_start_b
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    if-eqz v2, :cond_13

    :try_start_c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 478
    :cond_13
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 466
    :cond_14
    return-object p1

    .line 467
    :cond_15
    add-int/2addr v8, v9

    .line 468
    if-le v8, v1, :cond_18

    :try_start_d
    invoke-static {p3, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 472
    :try_start_e
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    if-eqz v2, :cond_16

    :try_start_f
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 478
    :cond_16
    if-eqz p0, :cond_17

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 468
    :cond_17
    return-object p1

    .line 469
    :cond_18
    :try_start_10
    invoke-virtual {v6, v7, v0, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    .line 471
    :cond_19
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 472
    :try_start_11
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    if-eqz v2, :cond_1a

    :try_start_12
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 473
    :cond_1a
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result p2

    if-eqz p2, :cond_1c

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 478
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 473
    :cond_1b
    return-object p1

    .line 474
    :cond_1c
    :try_start_13
    array-length p2, p1

    if-nez p2, :cond_1d

    invoke-static {p3, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1

    goto :goto_3

    :cond_1d
    new-instance p2, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p2, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {p3, p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->body(ILjava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_0
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    .line 478
    :goto_3
    if-eqz p0, :cond_1e

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 474
    :cond_1e
    return-object p1

    .line 460
    :catchall_0
    move-exception p1

    :try_start_14
    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p2

    :try_start_15
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v2, :cond_1f

    :try_start_16
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p2

    :try_start_17
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1f
    :goto_5
    throw p1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_0
    .catchall {:try_start_17 .. :try_end_17} :catchall_4

    .line 478
    :catchall_4
    move-exception p1

    move-object v1, p0

    move-object p0, p1

    goto :goto_8

    .line 475
    :catch_0
    move-exception p1

    move-object v1, p0

    goto :goto_6

    .line 478
    :catchall_5
    move-exception p0

    goto :goto_8

    .line 475
    :catch_1
    move-exception p0

    .line 476
    :goto_6
    :try_start_18
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->cancelled()Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0

    goto :goto_7

    :cond_20
    const/4 p0, 0x1

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failure(II)Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;

    move-result-object p0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    .line 478
    :goto_7
    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 476
    :cond_21
    return-object p0

    .line 478
    :goto_8
    if-eqz v1, :cond_22

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 479
    :cond_22
    throw p0
.end method

.method private static hasAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 4

    .line 766
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 767
    :cond_1
    return v1
.end method

.method private static isInterrupted()Z
    .locals 1

    .line 215
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    return v0
.end method

.method private static isMetadataLine(Ljava/lang/String;)Z
    .locals 1

    .line 878
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 879
    const-string v0, "[ti:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[ar:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[al:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 880
    const-string v0, "[by:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[offset:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 881
    const-string v0, "[re:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "[ve:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 879
    :goto_1
    return p0
.end method

.method static isPlaceholder(Ljava/lang/String;)Z
    .locals 19

    .line 857
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x800

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    .line 858
    :cond_0
    const-string v17, "\u6ca1\u6709\u6b4c\u8bcd"

    const-string v18, "\u67e5\u65e0\u6b4c\u8bcd"

    const-string v3, "zanwugeci"

    const-string v4, "meiyougeci"

    const-string v5, "gecijiazai"

    const-string v6, "gecisousuozhong"

    const-string v7, "lyricsnotavailable"

    const-string v8, "nolyric"

    const-string v9, "undefined"

    const-string v10, "null"

    const-string v11, "instrumental"

    const-string v12, "\u6b4c\u8bcd\u52a0\u8f7d\u4e2d"

    const-string v13, "\u6b63\u5728\u52a0\u8f7d\u6b4c\u8bcd"

    const-string v14, "\u7eaf\u97f3\u4e50"

    const-string v15, "\u7eaf\u97f3\u4e50\u8bf7\u6b23\u8d4f"

    const-string v16, "\u6682\u65e0\u6b4c\u8bcd"

    filled-new-array/range {v3 .. v18}, [Ljava/lang/String;

    move-result-object v0

    .line 861
    const-string v1, "\n"

    move-object/from16 v3, p0

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_0
    const/4 v5, 0x1

    if-ge v4, v3, :cond_7

    aget-object v6, v1, v4

    .line 862
    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isMetadataLine(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_4

    .line 863
    :cond_1
    sget-object v7, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP_REPLACE:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 864
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_4

    .line 865
    :cond_2
    nop

    .line 866
    move v7, v2

    :goto_1
    const/16 v8, 0x10

    if-ge v7, v8, :cond_5

    aget-object v8, v0, v7

    .line 867
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    const-string v8, "\u7eaf\u97f3\u4e50\u8bf7\u6b23\u8d4f"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_4

    const-string v8, "\u6682\u65e0\u6b4c\u8bcd"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_2

    .line 866
    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 868
    :cond_4
    :goto_2
    nop

    .line 869
    goto :goto_3

    .line 866
    :cond_5
    move v5, v2

    .line 872
    :goto_3
    if-nez v5, :cond_6

    return v2

    .line 861
    :cond_6
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 874
    :cond_7
    return v5
.end method

.method private static isSynchronized(Ljava/lang/String;)Z
    .locals 6

    .line 885
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 886
    :cond_0
    nop

    .line 887
    const-string v1, "\\r?\\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 888
    array-length v1, p0

    move v2, v0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, p0, v2

    .line 889
    sget-object v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_1

    sget-object v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP_REPLACE:Ljava/util/regex/Pattern;

    .line 890
    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    .line 888
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 892
    :cond_2
    const/4 p0, 0x2

    if-lt v3, p0, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static joinArtists(Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 6

    .line 919
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 920
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 921
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x5

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 922
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    .line 923
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 924
    if-nez v4, :cond_1

    goto :goto_1

    .line 925
    :cond_1
    const-string v5, "name"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 926
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 927
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-eqz v5, :cond_3

    const-string v5, " / "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 928
    :cond_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 930
    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static lrclibSearchUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x20

    if-eqz p0, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/16 p1, 0x300

    if-le p0, p1, :cond_2

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 278
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "https://lrclib.net/api/search?q="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mainTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 115
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TITLE_NOTE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_NOTE:Ljava/util/regex/Pattern;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 118
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    const-string v2, "\u4e3b\u9898\u66f2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\u63d2\u66f2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    return-object p0

    .line 119
    :cond_1
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :cond_2
    :goto_0
    return-object p0
.end method

.method private static neteaseSearchUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 269
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://music.163.com/api/search/get/web?csrf_token=&s="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&type=1&offset=0&total=true&limit=10"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 771
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 772
    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-static {p0, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p0

    .line 773
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 774
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 775
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 776
    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 774
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 778
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 771
    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static parseCatalog(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 484
    move/from16 v0, p0

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;)V

    .line 485
    new-instance v3, Lorg/json/JSONObject;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 486
    const/4 v4, 0x4

    const-string v5, "data"

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v0, v4, :cond_7

    .line 487
    const-string v0, "status_code"

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    iput-boolean v7, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    return-object v1

    .line 488
    :cond_0
    const-string v0, "result_groups"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 489
    nop

    .line 490
    move v3, v6

    move v4, v3

    :goto_0
    const/16 v7, 0x10

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v3, v7, :cond_6

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v7

    if-nez v7, :cond_6

    .line 491
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 492
    if-nez v7, :cond_1

    goto :goto_4

    .line 493
    :cond_1
    move v8, v6

    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_5

    const/16 v9, 0x14

    if-ge v4, v9, :cond_5

    .line 494
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "entity"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 495
    if-nez v9, :cond_2

    move-object v10, v2

    goto :goto_2

    :cond_2
    const-string v10, "track"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    move-object v10, v9

    .line 496
    :goto_2
    if-nez v10, :cond_3

    goto :goto_3

    .line 497
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 498
    iget-object v9, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-wide/from16 v14, p5

    move-object/from16 v16, v9

    invoke-static/range {v10 .. v16}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->qishuiCandidate(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v9

    .line 499
    if-eqz v9, :cond_4

    iget-object v10, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    :cond_4
    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 490
    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 502
    :cond_6
    goto/16 :goto_f

    .line 503
    :cond_7
    const/4 v2, 0x5

    if-ne v0, v2, :cond_8

    move v0, v7

    goto :goto_5

    :cond_8
    move v0, v6

    .line 504
    :goto_5
    const/4 v2, -0x1

    if-eqz v0, :cond_9

    const-string v4, "code"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_6

    :cond_9
    const-string v4, "status"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const/16 v4, 0xc8

    if-eq v2, v4, :cond_a

    .line 505
    :goto_6
    iput-boolean v7, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    .line 506
    return-object v1

    .line 508
    :cond_a
    const-string v2, "song"

    if-eqz v0, :cond_b

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "list"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_7

    .line 509
    :cond_b
    const-string v4, "candidates"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 510
    :goto_7
    nop

    :goto_8
    const/16 v4, 0xa

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v6, v4, :cond_16

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v4

    if-nez v4, :cond_16

    .line 511
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 512
    if-nez v4, :cond_c

    goto/16 :goto_e

    .line 513
    :cond_c
    if-eqz v0, :cond_d

    const-string v5, "songname"

    goto :goto_9

    :cond_d
    move-object v5, v2

    :goto_9
    const-string v7, ""

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 514
    const-string v5, "singer"

    if-eqz v0, :cond_e

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->joinArtists(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v5

    goto :goto_a

    :cond_e
    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_a
    move-object v13, v5

    .line 515
    if-eqz v0, :cond_f

    const-string v5, "interval"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    mul-long/2addr v8, v10

    goto :goto_b

    :cond_f
    const-string v5, "duration"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    :goto_b
    move-wide v15, v8

    .line 516
    if-eqz v0, :cond_10

    const-string v5, "songid"

    goto :goto_c

    :cond_10
    const-string v5, "id"

    :goto_c
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 517
    const-string v5, "albumname"

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v17, 0x0

    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    move-object/from16 v18, p2

    move-object/from16 v19, p3

    move-object/from16 v20, p4

    move-wide/from16 v21, p5

    move-object/from16 v23, v5

    invoke-static/range {v10 .. v23}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->rank(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v5

    .line 519
    if-eqz v5, :cond_15

    const-wide/16 v8, 0x0

    cmp-long v8, v10, v8

    if-gtz v8, :cond_11

    goto :goto_e

    .line 520
    :cond_11
    if-eqz v0, :cond_13

    .line 521
    const-string v8, "songmid"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 522
    const-string v7, "[a-zA-Z0-9]{5,40}"

    invoke-virtual {v4, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_12

    goto :goto_e

    .line 523
    :cond_12
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https://c.y.qq.com/lyric/fcgi-bin/fcg_query_lyric_new.fcg?format=json&nobase64=0&songmid="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    .line 524
    goto :goto_d

    .line 525
    :cond_13
    const-string v8, "accesskey"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 526
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_15

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x100

    if-le v7, v8, :cond_14

    goto :goto_e

    .line 527
    :cond_14
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "https://lyrics.kugou.com/download?ver=1&client=pc&fmt=lrc&charset=utf8&id="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "&accesskey="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 528
    invoke-static {v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    .line 530
    :goto_d
    iget-object v4, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 510
    :cond_15
    :goto_e
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_8

    .line 533
    :cond_16
    :goto_f
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->sortCandidates(Ljava/util/List;)V

    .line 534
    return-object v1
.end method

.method private static parseLrclib(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 21

    .line 630
    const-string v0, ""

    new-instance v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;)V

    .line 632
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 633
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 634
    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_2

    .line 635
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 636
    if-nez v5, :cond_0

    goto :goto_1

    .line 637
    :cond_0
    const-string v6, "trackName"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 638
    const-string v6, "artistName"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 639
    const-string v6, "albumName"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 640
    const-string v6, "duration"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v6

    const-wide v12, 0x408f400000000000L    # 1000.0

    mul-double/2addr v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    .line 641
    const-string v6, "id"

    int-to-long v7, v4

    const-wide/16 v14, 0x1

    add-long/2addr v7, v14

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 642
    invoke-static {v5}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->parseLrclibLyrics(Lorg/json/JSONObject;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v14

    .line 643
    iget-object v5, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    move-object/from16 v15, p1

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move-wide/from16 v18, p4

    move-object/from16 v20, v5

    invoke-static/range {v7 .. v20}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->rank(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v5

    .line 645
    if-eqz v5, :cond_1

    iget-object v6, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 634
    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 647
    :cond_2
    iget-object v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->sortCandidates(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 650
    goto :goto_2

    .line 648
    :catch_0
    move-exception v0

    .line 649
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    .line 651
    :goto_2
    return-object v1
.end method

.method private static parseLrclibLyrics(Lorg/json/JSONObject;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 3

    .line 822
    const-string v0, "syncedLyrics"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 823
    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v0

    .line 824
    if-eqz v0, :cond_0

    iget-boolean v2, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;->synchronizedLyrics:Z

    if-eqz v2, :cond_0

    return-object v0

    .line 825
    :cond_0
    const-string v0, "plainLyrics"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0

    return-object p0
.end method

.method private static parseNetease(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;
    .locals 25

    .line 597
    const-string v0, "name"

    const-string v1, ""

    new-instance v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;-><init>(Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;)V

    .line 599
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    move-object/from16 v6, p0

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 600
    const-string v6, "code"

    const/4 v7, -0x1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/16 v7, 0xc8

    if-eq v6, v7, :cond_0

    iput-boolean v4, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    return-object v2

    .line 601
    :cond_0
    const-string v6, "result"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 602
    if-nez v5, :cond_1

    :goto_0
    goto :goto_1

    :cond_1
    const-string v3, "songs"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_0

    .line 603
    :goto_1
    if-nez v3, :cond_2

    return-object v2

    .line 604
    :cond_2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0xa

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 605
    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_6

    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v7

    if-nez v7, :cond_6

    .line 606
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 607
    if-nez v7, :cond_3

    goto :goto_4

    .line 608
    :cond_3
    const-string v8, "id"

    const-wide/16 v9, 0x0

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 609
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 610
    const-string v8, "album"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 611
    if-nez v8, :cond_4

    move-object v15, v1

    goto :goto_3

    :cond_4
    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v15, v8

    .line 612
    :goto_3
    const-string v8, "artists"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 613
    invoke-static {v8}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->joinArtists(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v14

    .line 614
    const-string v8, "duration"

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    .line 615
    iget-object v7, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->rejections:[I

    const/16 v18, 0x0

    move-object/from16 v19, p1

    move-object/from16 v20, p2

    move-object/from16 v21, p3

    move-wide/from16 v22, p4

    move-object/from16 v24, v7

    invoke-static/range {v11 .. v24}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->rank(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v7

    .line 617
    if-eqz v7, :cond_5

    cmp-long v8, v11, v9

    if-lez v8, :cond_5

    .line 618
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "https://music.163.com/api/song/lyric?id="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "&lv=1&kv=1&tv=-1"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    .line 619
    iget-object v8, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 605
    :cond_5
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 622
    :cond_6
    iget-object v0, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->candidates:Ljava/util/List;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->sortCandidates(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 625
    goto :goto_5

    .line 623
    :catch_0
    move-exception v0

    .line 624
    iput-boolean v4, v2, Lcom/hozonauto/multiwindow/fresh/LyricSearch$SearchBatch;->badResponse:Z

    .line 626
    :goto_5
    return-object v2
.end method

.method private static parseNeteaseLyric(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 3

    .line 809
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 811
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 812
    const-string p0, "nolyric"

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "uncollected"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 813
    :cond_1
    const-string p0, "lrc"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 814
    if-nez p0, :cond_2

    move-object p0, v0

    goto :goto_0

    :cond_2
    const-string v1, "lyric"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 815
    :goto_0
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 812
    :cond_3
    :goto_1
    return-object v0

    .line 816
    :catch_0
    move-exception p0

    .line 817
    return-object v0
.end method

.method private static qishuiCandidate(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;
    .locals 19

    .line 539
    move-object/from16 v0, p0

    const-string v1, "id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 540
    const-string v4, "[0-9]{6,24}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 541
    :cond_0
    const-string v4, "album"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 542
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v1, "name"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 543
    const-string v8, "artists"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-static {v8}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->joinArtists(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v8

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    move-object v9, v2

    .line 544
    const-string v1, "duration"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 542
    const/4 v12, 0x0

    move-object/from16 v13, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-wide/from16 v16, p4

    move-object/from16 v18, p6

    invoke-static/range {v5 .. v18}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->rank(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-result-object v0

    .line 545
    if-eqz v0, :cond_2

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->qishuiUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;->url:Ljava/lang/String;

    .line 546
    :cond_2
    return-object v0
.end method

.method private static qishuiUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.qishui.com/share/track?track_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static queryUrl(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    invoke-static {p1, p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->neteaseSearchUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 413
    :cond_0
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    invoke-static {p1, p2, p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->lrclibSearchUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 414
    :cond_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 415
    const/4 v0, 0x4

    if-ne p0, v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "https://api.qishui.com/luna/pc/search/track?q="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&cursor=0&search_method=input&aid=386088&device_platform=web&channel=pc_web"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 417
    :cond_2
    const/4 v0, 0x5

    if-ne p0, v0, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "https://c.y.qq.com/soso/fcgi-bin/client_search_cp?format=json&p=1&n=10&w="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 418
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "https://lyrics.kugou.com/search?ver=1&man=yes&client=pc&keyword="

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 419
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_0

    :cond_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " - "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&duration="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&hash="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 418
    return-object p0
.end method

.method private static rank(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J[I)Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;
    .locals 15

    .line 657
    move-wide/from16 v6, p5

    move-wide/from16 v0, p11

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->mainTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->titleCore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 658
    invoke-static/range {p8 .. p8}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->mainTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->titleCore(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 659
    const/16 v4, 0x20

    const/16 v5, 0x2d

    invoke-static {v3, v2, v5, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->similarity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v2

    .line 660
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_b

    const-wide/16 v8, 0x0

    if-ge v2, v5, :cond_0

    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b

    cmp-long v10, v0, v8

    if-lez v10, :cond_b

    cmp-long v10, v6, v8

    if-gtz v10, :cond_0

    goto/16 :goto_4

    .line 664
    :cond_0
    move-object/from16 v10, p2

    move-object/from16 v11, p8

    invoke-static {v11, v10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->versionMismatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 665
    const/4 v0, 0x2

    aget v1, p13, v0

    add-int/2addr v1, v4

    aput v1, p13, v0

    .line 666
    return-object v3

    .line 668
    :cond_1
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x0

    if-nez v11, :cond_2

    move v11, v12

    goto :goto_0

    :cond_2
    invoke-static/range {p9 .. p9}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->canonicalArtist(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static/range {p3 .. p3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->canonicalArtist(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->artistSimilarity(Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 669
    :goto_0
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v14, 0x3

    if-eqz v13, :cond_3

    if-nez v11, :cond_3

    .line 670
    aget v0, p13, v14

    add-int/2addr v0, v4

    aput v0, p13, v14

    .line 671
    return-object v3

    .line 673
    :cond_3
    nop

    .line 674
    nop

    .line 675
    cmp-long v13, v0, v8

    if-lez v13, :cond_7

    cmp-long v13, v6, v8

    if-lez v13, :cond_7

    .line 676
    invoke-static {v0, v1, v6, v7}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->absoluteDifference(JJ)J

    move-result-wide v8

    .line 677
    const-wide/16 v0, 0x1f40

    cmp-long v0, v8, v0

    if-lez v0, :cond_4

    .line 678
    const/4 v0, 0x4

    aget v1, p13, v0

    add-int/2addr v1, v4

    aput v1, p13, v0

    .line 679
    return-object v3

    .line 681
    :cond_4
    const-wide/16 v0, 0x3e8

    cmp-long v0, v8, v0

    if-gtz v0, :cond_5

    const/16 v14, 0x14

    goto :goto_1

    .line 682
    :cond_5
    const-wide/16 v0, 0xbb8

    cmp-long v0, v8, v0

    if-gtz v0, :cond_6

    const/16 v14, 0xd

    goto :goto_1

    .line 683
    :cond_6
    goto :goto_1

    .line 685
    :cond_7
    move v14, v12

    :goto_1
    invoke-virtual/range {p10 .. p10}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_8

    goto :goto_2

    :cond_8
    invoke-static/range {p10 .. p10}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {p4 .. p4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v12, 0xa

    const/4 v13, 0x6

    invoke-static {v0, v1, v12, v13}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->similarity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v12

    .line 686
    :goto_2
    add-int/2addr v2, v11

    add-int/2addr v2, v12

    add-int/2addr v2, v14

    .line 687
    invoke-virtual/range {p9 .. p9}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3

    :cond_9
    const/16 v5, 0x38

    .line 688
    :goto_3
    if-ge v2, v5, :cond_a

    .line 689
    const/4 v0, 0x5

    aget v1, p13, v0

    add-int/2addr v1, v4

    aput v1, p13, v0

    .line 690
    return-object v3

    .line 692
    :cond_a
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v11, p7

    move-object v3, v10

    move-wide v9, v8

    move v8, v2

    move-wide v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JIJLcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;)V

    return-object v0

    .line 661
    :cond_b
    :goto_4
    aget v0, p13, v4

    add-int/2addr v0, v4

    aput v0, p13, v4

    .line 662
    return-object v3
.end method

.method private static sentences(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 564
    move-object/from16 v0, p0

    const-string v1, "_ROUTER_DATA"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 565
    if-gez v1, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x3d

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 566
    :goto_0
    const/4 v3, 0x0

    if-ltz v2, :cond_a

    sub-int v1, v2, v1

    const/16 v4, 0x1e

    if-le v1, v4, :cond_1

    goto/16 :goto_5

    .line 567
    :cond_1
    new-instance v1, Lorg/json/JSONTokener;

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0

    .line 568
    instance-of v1, v0, Lorg/json/JSONObject;

    if-nez v1, :cond_2

    return-object v3

    .line 569
    :cond_2
    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "loaderData"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "track_page"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 570
    const-string v1, "audioWithLyricsOption"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 571
    const-string v1, "lyrics"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "sentences"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 572
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 573
    nop

    .line 574
    const/4 v2, 0x0

    const-wide/16 v4, -0x1

    move v6, v2

    move-wide v7, v4

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    const/16 v10, 0x1000

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    if-ge v6, v9, :cond_9

    .line 575
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v9

    if-nez v9, :cond_8

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    const/high16 v10, 0x10000

    if-le v9, v10, :cond_3

    goto/16 :goto_4

    .line 576
    :cond_3
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 577
    const-string v10, "startMs"

    invoke-virtual {v9, v10, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 578
    const-wide/16 v12, 0x0

    cmp-long v12, v10, v12

    if-ltz v12, :cond_7

    cmp-long v7, v10, v7

    if-ltz v7, :cond_7

    const-wide/32 v7, 0x3938700

    cmp-long v7, v10, v7

    if-ltz v7, :cond_4

    goto/16 :goto_3

    .line 579
    :cond_4
    nop

    .line 580
    const-string v7, "text"

    const-string v8, ""

    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 581
    const-string v13, "words"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    .line 582
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_6

    if-eqz v9, :cond_6

    .line 583
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 584
    move v13, v2

    :goto_2
    const/16 v14, 0x400

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v15

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-ge v13, v14, :cond_5

    .line 585
    invoke-virtual {v9, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 586
    const-string v15, "word"

    invoke-virtual {v14, v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v7, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    .line 588
    :cond_5
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 590
    :cond_6
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/32 v8, 0xea60

    div-long v8, v10, v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-wide/16 v13, 0x3e8

    div-long v15, v10, v13

    const-wide/16 v17, 0x3c

    rem-long v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    rem-long v13, v10, v13

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    filled-new-array {v8, v9, v13}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "[%02d:%02d.%03d]"

    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 591
    const/16 v8, 0xa

    const/16 v9, 0x20

    invoke-virtual {v12, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0xd

    invoke-virtual {v12, v13, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 574
    add-int/lit8 v6, v6, 0x1

    move-wide v7, v10

    goto/16 :goto_1

    .line 578
    :cond_7
    :goto_3
    return-object v3

    .line 575
    :cond_8
    :goto_4
    return-object v3

    .line 593
    :cond_9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    move-result-object v0

    return-object v0

    .line 566
    :cond_a
    :goto_5
    return-object v3
.end method

.method static shareId(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 109
    const-string v0, ""

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x78

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    sget-object v1, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->SHARE_URI:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 111
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0

    .line 109
    :cond_2
    :goto_0
    return-object v0
.end method

.method private static similarity(Ljava/lang/String;Ljava/lang/String;II)I
    .locals 5

    .line 697
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 698
    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p2

    .line 699
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 700
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 701
    const/4 v2, 0x2

    if-lt p2, v2, :cond_5

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 702
    :cond_2
    int-to-long p0, p2

    const-wide/16 v3, 0x64

    mul-long/2addr p0, v3

    int-to-long v3, v0

    div-long/2addr p0, v3

    .line 703
    const-wide/16 v3, 0x41

    cmp-long p0, p0, v3

    if-ltz p0, :cond_3

    return p3

    .line 704
    :cond_3
    const/4 p0, 0x3

    if-lt p2, p0, :cond_4

    const/16 p0, 0xa

    div-int/2addr p3, v2

    invoke-static {p0, p3}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_4
    return v1

    .line 706
    :cond_5
    return v1

    .line 697
    :cond_6
    :goto_0
    return v1
.end method

.method private static sortCandidates(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/hozonauto/multiwindow/fresh/LyricSearch$RankedCandidate;",
            ">;)V"
        }
    .end annotation

    .line 798
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;

    invoke-direct {v0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 806
    return-void
.end method

.method private static statusDetail(Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;)I
    .locals 2

    .line 934
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    if-nez v0, :cond_1

    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failureKind:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_0

    const/16 p0, 0x9

    goto :goto_0

    :cond_0
    const/4 p0, 0x6

    :goto_0
    return p0

    .line 935
    :cond_1
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->failureKind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const/16 p0, 0xb

    return p0

    .line 936
    :cond_2
    iget v0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_3

    iget p0, p0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$HttpResponse;->status:I

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_3

    const/16 p0, 0x8

    return p0

    .line 937
    :cond_3
    const/4 p0, 0x7

    return p0
.end method

.method private static stripArtistPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    .line 736
    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 737
    :goto_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 738
    const-string v9, "\u6f14\u5531:"

    const-string v10, "\u6f14\u5531\uff1a"

    const-string v1, "\u6b4c\u624b:"

    const-string v2, "\u6b4c\u624b\uff1a"

    const-string v3, "\u827a\u4eba:"

    const-string v4, "\u827a\u4eba\uff1a"

    const-string v5, "artist:"

    const-string v6, "artist\uff1a"

    const-string v7, "\u539f\u5531:"

    const-string v8, "\u539f\u5531\uff1a"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    .line 739
    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0xa

    if-ge v2, v3, :cond_2

    aget-object v3, v1, v2

    .line 740
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 741
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 742
    goto :goto_2

    .line 739
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 745
    :cond_2
    :goto_2
    return-object p0
.end method

.method private static titleCore(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 749
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 750
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_TERMS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 751
    :cond_0
    return-object p0
.end method

.method private static usablePayload(Ljava/lang/String;)Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;
    .locals 13

    .line 829
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 830
    :cond_0
    const-string v1, "\ufeff"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 831
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v3, 0x10000

    if-gt v1, v3, :cond_c

    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isPlaceholder(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    .line 832
    :cond_1
    nop

    .line 833
    nop

    .line 834
    nop

    .line 835
    const-string v1, "\\r?\\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 836
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v5, v3, :cond_8

    aget-object v9, v1, v5

    .line 837
    invoke-static {}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isInterrupted()Z

    move-result v10

    if-eqz v10, :cond_2

    return-object v0

    .line 838
    :cond_2
    sget-object v10, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 839
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    .line 840
    sget-object v11, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->TIMESTAMP_REPLACE:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 841
    if-eqz v10, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_3

    add-int/lit8 v8, v8, 0x1

    .line 842
    :cond_3
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-eqz v10, :cond_7

    invoke-static {v9}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->isMetadataLine(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    goto :goto_2

    .line 843
    :cond_4
    nop

    .line 844
    move v10, v4

    move v11, v10

    :goto_1
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v10, v12, :cond_6

    .line 845
    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v12

    if-eqz v12, :cond_5

    add-int/lit8 v11, v11, 0x1

    .line 844
    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 847
    :cond_6
    if-eqz v11, :cond_7

    .line 848
    add-int/lit8 v7, v7, 0x1

    .line 849
    add-int/2addr v6, v11

    .line 836
    :cond_7
    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 852
    :cond_8
    const/4 v1, 0x4

    if-lt v6, v1, :cond_b

    if-nez v7, :cond_9

    goto :goto_3

    .line 853
    :cond_9
    new-instance v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;

    const/4 v1, 0x2

    if-lt v8, v1, :cond_a

    const/4 v4, 0x1

    :cond_a
    invoke-direct {v0, p0, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch$LyricPayload;-><init>(Ljava/lang/String;Z)V

    return-object v0

    .line 852
    :cond_b
    :goto_3
    return-object v0

    .line 831
    :cond_c
    :goto_4
    return-object v0
.end method

.method private static versionMismatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 755
    invoke-static {p0}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 756
    invoke-static {p1}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 757
    sget-object v0, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->VERSION_GROUPS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 758
    invoke-static {p0, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v5

    .line 759
    invoke-static {p1, v4}, Lcom/hozonauto/multiwindow/fresh/LyricSearch;->hasAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v4

    .line 760
    if-eq v5, v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 757
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 762
    :cond_1
    return v2
.end method
