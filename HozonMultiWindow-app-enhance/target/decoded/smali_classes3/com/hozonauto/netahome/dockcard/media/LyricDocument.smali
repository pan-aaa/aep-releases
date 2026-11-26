.class public final Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
.super Ljava/lang/Object;
.source "LyricDocument.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;
    }
.end annotation


# static fields
.field public static final MAX_CHARS:I = 0x10000

.field public static final MAX_LINES:I = 0x400

.field public static final MAX_LINE_CHARS:I = 0x400

.field private static final OFFSET:Ljava/util/regex/Pattern;

.field private static final PLAIN_HEADER:Ljava/util/regex/Pattern;

.field private static final PLAIN_TIMING:Ljava/util/regex/Pattern;

.field private static final SERIALS:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final STAMP:Ljava/util/regex/Pattern;


# instance fields
.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final plain:Z

.field private final serial:J

.field private final times:[J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    const-string v0, "\\[(\\d{1,3}):([0-5]\\d)(?:[.:](\\d{1,3}))?\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->STAMP:Ljava/util/regex/Pattern;

    .line 16
    const-string v0, "(?im)^\\[offset:([+-]?\\d{1,7})\\]\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->OFFSET:Ljava/util/regex/Pattern;

    .line 17
    const-string v0, "(?:\\[[A-Za-z][A-Za-z0-9_-]{0,31}:[^\\]\\r\\n]*\\]\\s*)+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->PLAIN_HEADER:Ljava/util/regex/Pattern;

    .line 18
    const-string v0, "[\\[(]\\s*[+-]?\\d|\\d\\s*[:\uff1a]\\s*\\d|-->|<\\s*[/!?]?\\s*[A-Za-z]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->PLAIN_TIMING:Ljava/util/regex/Pattern;

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->SERIALS:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;[J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[J)V"
        }
    .end annotation

    .line 41
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;-><init>(Ljava/util/List;[JZ)V

    .line 42
    return-void
.end method

.method private constructor <init>(Ljava/util/List;[JZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[JZ)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->nextSerial()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial:J

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines:Ljava/util/List;

    .line 46
    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    .line 47
    iput-boolean p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain:Z

    .line 48
    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 151
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 152
    :cond_a
    const-string v0, "[\\p{Cntrl}&&[^\\t]]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static nextSerial()J
    .registers 5

    .line 23
    nop

    :cond_1
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->SERIALS:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v2, v0, v2

    if-nez v2, :cond_13

    const-wide/16 v0, 0x0

    return-wide v0

    .line 24
    :cond_13
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->SERIALS:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v3, 0x1

    add-long/2addr v3, v0

    invoke-virtual {v2, v0, v1, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 25
    return-wide v3
.end method

.method public static parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 24

    .line 56
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_11

    move-object/from16 v16, v1

    goto/16 :goto_1cb

    .line 57
    :cond_11
    const-string v2, "\ufeff"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 58
    nop

    .line 59
    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->OFFSET:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    const-wide/16 v3, 0x0

    move-wide v5, v3

    .line 60
    :goto_23
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_33

    invoke-virtual {v2, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    goto :goto_23

    .line 61
    :cond_33
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 62
    nop

    .line 63
    const-string v7, "\\r?\\n"

    const/4 v9, -0x1

    invoke-virtual {v0, v7, v9}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 64
    array-length v7, v0

    const/16 v9, 0x400

    if-le v7, v9, :cond_46

    return-object v1

    .line 65
    :cond_46
    array-length v7, v0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_49
    if-ge v11, v7, :cond_10a

    aget-object v13, v0, v11

    .line 66
    sget-object v14, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->STAMP:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v13}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 67
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 68
    move-object/from16 v16, v1

    const/4 v1, 0x0

    .line 69
    :goto_5b
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->find()Z

    move-result v17

    if-eqz v17, :cond_c4

    .line 71
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->start()I

    move-result v10

    if-eq v10, v1, :cond_68

    goto :goto_c4

    .line 72
    :cond_68
    invoke-virtual {v14, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v17

    const-wide/32 v19, 0xea60

    mul-long v17, v17, v19

    .line 73
    const/4 v1, 0x2

    invoke-virtual {v14, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v19

    const-wide/16 v21, 0x3e8

    mul-long v19, v19, v21

    add-long v17, v17, v19

    .line 74
    const/4 v10, 0x3

    invoke-virtual {v14, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    .line 75
    if-eqz v10, :cond_a7

    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v19

    .line 76
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v9, v8, :cond_98

    const/16 v1, 0x64

    goto :goto_a2

    :cond_98
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v9, v1, :cond_a1

    const/16 v1, 0xa

    goto :goto_a2

    :cond_a1
    move v1, v8

    :goto_a2
    int-to-long v9, v1

    mul-long v19, v19, v9

    add-long v17, v17, v19

    .line 77
    :cond_a7
    add-long v9, v17, v5

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->end()I

    move-result v1

    .line 79
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/16 v10, 0x400

    if-le v9, v10, :cond_c1

    return-object v16

    .line 80
    :cond_c1
    const/16 v9, 0x400

    goto :goto_5b

    .line 81
    :cond_c4
    :goto_c4
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_cb

    goto :goto_102

    .line 82
    :cond_cb
    invoke-virtual {v13, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 83
    if-nez v1, :cond_d6

    return-object v16

    .line 84
    :cond_d6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    xor-int/2addr v9, v8

    or-int/2addr v12, v9

    .line 85
    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_e0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_102

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    .line 86
    new-instance v13, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-direct {v13, v14, v15, v1}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;-><init>(JLjava/lang/String;)V

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 87
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/16 v13, 0x400

    if-le v10, v13, :cond_101

    return-object v16

    .line 88
    :cond_101
    goto :goto_e0

    .line 65
    :cond_102
    :goto_102
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v16

    const/16 v9, 0x400

    goto/16 :goto_49

    .line 90
    :cond_10a
    move-object/from16 v16, v1

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c8

    if-nez v12, :cond_116

    goto/16 :goto_1c8

    .line 91
    :cond_116
    new-instance v0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$1;

    invoke-direct {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$1;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_12c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1aa

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;

    .line 97
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v8

    .line 98
    if-ltz v4, :cond_199

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-wide v9, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->ms:J

    cmp-long v5, v5, v9

    if-nez v5, :cond_199

    .line 100
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_15e

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->text:Ljava/lang/String;

    goto :goto_18c

    .line 101
    :cond_15e
    iget-object v5, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->text:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_16d

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_18c

    :cond_16d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " / "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->text:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 102
    :goto_18c
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v10, 0x400

    if-le v5, v10, :cond_195

    return-object v16

    .line 103
    :cond_195
    invoke-virtual {v0, v4, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 104
    goto :goto_1a9

    .line 98
    :cond_199
    const/16 v10, 0x400

    .line 105
    iget-wide v4, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->ms:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object v3, v3, Lcom/hozonauto/netahome/dockcard/media/LyricDocument$Row;->text:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    :goto_1a9
    goto :goto_12c

    .line 109
    :cond_1aa
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v3, v2, [J

    .line 110
    const/4 v10, 0x0

    :goto_1b1
    if-ge v10, v2, :cond_1c2

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    aput-wide v4, v3, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_1b1

    .line 111
    :cond_1c2
    new-instance v1, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-direct {v1, v0, v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;-><init>(Ljava/util/List;[J)V

    return-object v1

    .line 90
    :cond_1c8
    :goto_1c8
    return-object v16

    .line 56
    :cond_1c9
    move-object/from16 v16, v1

    :goto_1cb
    return-object v16
.end method

.method public static parseHistorical(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 7

    .line 116
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->parse(Ljava/lang/String;)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    move-result-object v0

    .line 117
    if-eqz v0, :cond_7

    return-object v0

    .line 118
    :cond_7
    const/4 v0, 0x0

    if-eqz p0, :cond_6f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_13

    goto :goto_6f

    .line 119
    :cond_13
    const-string v1, "\ufeff"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 120
    const-string v1, "\\r?\\n"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 121
    array-length v1, p0

    const/16 v2, 0x400

    if-le v1, v2, :cond_28

    return-object v0

    .line 122
    :cond_28
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 123
    array-length v2, p0

    const/4 v3, 0x0

    :goto_2f
    if-ge v3, v2, :cond_60

    aget-object v4, p0, v3

    .line 124
    invoke-static {v4}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 125
    if-nez v4, :cond_3a

    return-object v0

    .line 127
    :cond_3a
    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->PLAIN_TIMING:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_47

    return-object v0

    .line 128
    :cond_47
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5d

    sget-object v5, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->PLAIN_HEADER:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_5a

    goto :goto_5d

    .line 129
    :cond_5a
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    :cond_5d
    :goto_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 131
    :cond_60
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_67

    goto :goto_6e

    :cond_67
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    const/4 v2, 0x1

    invoke-direct {p0, v1, v0, v2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;-><init>(Ljava/util/List;[JZ)V

    move-object v0, p0

    :goto_6e
    return-object v0

    .line 118
    :cond_6f
    :goto_6f
    return-object v0
.end method

.method public static window(Ljava/util/List;I)Lcom/hozonauto/netahome/dockcard/media/LyricDocument;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;I)",
            "Lcom/hozonauto/netahome/dockcard/media/LyricDocument;"
        }
    .end annotation

    .line 136
    const/4 v0, 0x0

    if-eqz p0, :cond_65

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_65

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x400

    if-gt v1, v2, :cond_65

    if-ltz p1, :cond_65

    .line 137
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_1a

    goto :goto_65

    .line 138
    :cond_1a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 139
    nop

    .line 140
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_25
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_52

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 141
    if-eqz v3, :cond_36

    instance-of v4, v3, Ljava/lang/String;

    if-nez v4, :cond_36

    return-object v0

    .line 142
    :cond_36
    if-nez v3, :cond_3b

    const-string v3, ""

    goto :goto_3d

    :cond_3b
    check-cast v3, Ljava/lang/String;

    :goto_3d
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 143
    if-eqz v3, :cond_51

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v2, v4

    const/high16 v4, 0x10000

    if-le v2, v4, :cond_4d

    goto :goto_51

    .line 144
    :cond_4d
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    goto :goto_25

    .line 143
    :cond_51
    :goto_51
    return-object v0

    .line 146
    :cond_52
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5f

    return-object v0

    .line 147
    :cond_5f
    new-instance p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;

    invoke-direct {p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;-><init>(Ljava/util/List;[J)V

    return-object p0

    .line 137
    :cond_65
    :goto_65
    return-object v0
.end method


# virtual methods
.method public elapsedInLine(IJ)J
    .registers 9

    .line 167
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_12

    if-gez p1, :cond_9

    goto :goto_12

    :cond_9
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v3, v0, p1

    sub-long/2addr p2, v3

    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    :cond_12
    :goto_12
    return-wide v1
.end method

.method public indexAt(J)I
    .registers 8

    .line 156
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    .line 157
    :cond_6
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    array-length v0, v0

    const/4 v1, 0x0

    .line 158
    :goto_a
    if-ge v1, v0, :cond_1e

    .line 159
    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 160
    iget-object v3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v3, v3, v2

    cmp-long v3, v3, p1

    if-gtz v3, :cond_1c

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_1d

    .line 161
    :cond_1c
    move v0, v2

    .line 162
    :goto_1d
    goto :goto_a

    .line 163
    :cond_1e
    add-int/lit8 v1, v1, -0x1

    return v1
.end method

.method public lineDuration(IJ)J
    .registers 6

    .line 177
    nop

    .line 178
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    if-eqz v0, :cond_2b

    if-ltz p1, :cond_2b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    array-length v0, v0

    if-ge p1, v0, :cond_2b

    .line 179
    add-int/lit8 v0, p1, 0x1

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    array-length v1, v1

    if-ge v0, v1, :cond_1d

    iget-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide p2, p2, v0

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v0, v0, p1

    sub-long/2addr p2, v0

    goto :goto_2d

    .line 180
    :cond_1d
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v0, v0, p1

    cmp-long v0, p2, v0

    if-lez v0, :cond_2b

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v0, v0, p1

    sub-long/2addr p2, v0

    goto :goto_2d

    .line 182
    :cond_2b
    const-wide/16 p2, 0x1f40

    :goto_2d
    const-wide/16 v0, 0x7530

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    const-wide/16 v0, 0x9c4

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public lines()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines:Ljava/util/List;

    return-object v0
.end method

.method neighbor(II)I
    .registers 6

    .line 31
    const/4 v0, -0x1

    if-ltz p1, :cond_35

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_35

    const/4 v1, 0x1

    if-eq p2, v1, :cond_11

    if-eq p2, v0, :cond_11

    goto :goto_35

    .line 32
    :cond_11
    add-int/2addr p1, p2

    const/4 v1, 0x0

    :goto_13
    if-ltz p1, :cond_34

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_34

    const/16 v2, 0x400

    if-ge v1, v2, :cond_34

    .line 33
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->lines:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_30

    return p1

    .line 32
    :cond_30
    add-int/2addr p1, p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 34
    :cond_34
    return v0

    .line 31
    :cond_35
    :goto_35
    return v0
.end method

.method nextChangeDelay(J)J
    .registers 5

    .line 171
    invoke-virtual {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->indexAt(J)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 172
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    array-length v1, v1

    if-lt v0, v1, :cond_10

    goto :goto_1c

    .line 173
    :cond_10
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v0, v1, v0

    sub-long/2addr v0, p1

    const-wide/16 p1, 0x1

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    goto :goto_21

    .line 172
    :cond_1c
    :goto_1c
    const-wide p1, 0x7fffffffffffffffL

    :goto_21
    return-wide p1
.end method

.method public plain()Z
    .registers 2

    .line 52
    iget-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->plain:Z

    return v0
.end method

.method serial()J
    .registers 3

    .line 27
    iget-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->serial:J

    return-wide v0
.end method

.method timeAt(I)J
    .registers 4

    .line 28
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    if-eqz v0, :cond_11

    if-ltz p1, :cond_11

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    array-length v0, v0

    if-lt p1, v0, :cond_c

    goto :goto_11

    :cond_c
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    aget-wide v0, v0, p1

    goto :goto_13

    :cond_11
    :goto_11
    const-wide/16 v0, -0x1

    :goto_13
    return-wide v0
.end method

.method public timed()Z
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricDocument;->times:[J

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
