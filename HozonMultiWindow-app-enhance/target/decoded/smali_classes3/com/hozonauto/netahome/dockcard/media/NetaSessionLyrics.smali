.class final Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;
.super Ljava/lang/Object;
.source "NetaSessionLyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    }
.end annotation


# static fields
.field private static final ARTIST_SEPARATOR:Ljava/util/regex/Pattern;

.field private static final LENGTH:Ljava/util/regex/Pattern;

.field private static final LYRIC:Ljava/lang/String; = "android.media.metadata.LYRIC"

.field static final PACKAGE:Ljava/lang/String; = "io.neta.music"

.field private static final PREFIX:Ljava/lang/String; = "io.neta.music.lyrics."

.field private static final VERSIONS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 14
    const-string v0, "(\\d{1,3}):([0-5]?\\d)(?:[.:](\\d{1,3}))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->LENGTH:Ljava/util/regex/Pattern;

    .line 15
    const-string v0, "(?i)\\s+(?:feat\\.?|ft\\.?|featuring|with)\\s+|[/\\\\&\u3001,\uff0c;\uff1b+\u00d7]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->ARTIST_SEPARATOR:Ljava/util/regex/Pattern;

    .line 16
    const-string v10, "ktv"

    const-string v11, "remaster"

    const-string v1, "live"

    const-string v2, "\u4f34\u594f"

    const-string v3, "\u7ffb\u5531"

    const-string v4, "\u5347\u8c03"

    const-string v5, "\u964d\u8c03"

    const-string v6, "remix"

    const-string v7, "dj"

    const-string v8, "sped"

    const-string v9, "slowed"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->VERSIONS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Landroid/media/MediaMetadata;Ljava/lang/String;)Z
    .registers 3

    .line 10
    invoke-static {p0, p1, p2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->agrees(Ljava/lang/String;Landroid/media/MediaMetadata;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static agrees(Ljava/lang/String;Landroid/media/MediaMetadata;Ljava/lang/String;)Z
    .registers 25

    .line 78
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {v1, v2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 79
    if-eqz v2, :cond_1a

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0x200

    if-le v3, v4, :cond_15

    goto :goto_1a

    :cond_15
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1c

    :cond_1a
    :goto_1a
    const-string v2, ""

    .line 80
    :goto_1c
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 81
    nop

    .line 82
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versions(Ljava/lang/String;)I

    move-result v2

    .line 83
    const-string v5, "android.media.metadata.DURATION"

    invoke-virtual {v1, v5}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 84
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_31
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x1

    if-ge v8, v9, :cond_174

    .line 85
    const/16 v9, 0xa

    invoke-virtual {v0, v9, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v9

    .line 86
    if-gez v9, :cond_44

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    .line 87
    :cond_44
    invoke-virtual {v0, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 88
    add-int/2addr v9, v10

    .line 89
    const-string v11, "\ufeff"

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5d

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 90
    :cond_5d
    const-string v11, "["

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_16f

    const-string v11, "]"

    invoke-virtual {v8, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_71

    const/16 p1, 0x0

    goto/16 :goto_171

    .line 91
    :cond_71
    const/16 v11, 0x3a

    invoke-virtual {v8, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    .line 92
    if-gt v11, v10, :cond_7d

    const/16 p1, 0x0

    goto/16 :goto_171

    .line 93
    :cond_7d
    invoke-virtual {v8, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    .line 94
    const-string v13, "ti"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const-string v15, "length"

    const/16 p1, 0x0

    const-string v1, "ar"

    if-nez v14, :cond_a7

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a7

    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a7

    goto/16 :goto_171

    .line 95
    :cond_a7
    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v14

    sub-int/2addr v14, v10

    invoke-virtual {v8, v11, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 96
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_be

    goto/16 :goto_171

    .line 97
    :cond_be
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_c5

    return p1

    .line 98
    :cond_c5
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_df

    .line 99
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v3, v11}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatibleNormalized(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_d6

    return p1

    .line 100
    :cond_d6
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versions(Ljava/lang/String;)I

    move-result v11

    .line 101
    if-eqz v11, :cond_df

    if-eq v11, v2, :cond_df

    return p1

    .line 103
    :cond_df
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_100

    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatibleNormalized(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_100

    .line 104
    if-nez v7, :cond_f5

    invoke-static/range {p2 .. p2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalizedArtistParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 105
    :cond_f5
    invoke-static {v8}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalizedArtistParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatibleArtistParts([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_100

    return p1

    .line 107
    :cond_100
    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16c

    const-wide/16 v11, 0x0

    cmp-long v1, v5, v11

    if-lez v1, :cond_16c

    .line 108
    sget-object v1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->LENGTH:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 109
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_16c

    .line 110
    const/4 v8, 0x3

    invoke-virtual {v1, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    .line 111
    const/4 v15, 0x2

    if-nez v8, :cond_123

    const-wide/16 v16, 0xa

    goto :goto_13e

    :cond_123
    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    const-wide/16 v16, 0xa

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v13

    if-ne v13, v10, :cond_132

    const-wide/16 v13, 0x64

    goto :goto_13d

    :cond_132
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v15, :cond_13b

    move-wide/from16 v13, v16

    goto :goto_13d

    :cond_13b
    const-wide/16 v13, 0x1

    :goto_13d
    mul-long/2addr v11, v13

    .line 112
    :goto_13e
    invoke-virtual {v1, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v13

    const-wide/32 v18, 0xea60

    mul-long v13, v13, v18

    invoke-virtual {v1, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v18

    const-wide/16 v20, 0x3e8

    mul-long v18, v18, v20

    add-long v13, v13, v18

    add-long/2addr v13, v11

    .line 113
    sub-long/2addr v13, v5

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    const-wide/16 v12, 0x3a98

    div-long v14, v5, v16

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    cmp-long v1, v10, v12

    if-lez v1, :cond_16c

    return p1

    .line 116
    :cond_16c
    move v8, v9

    goto/16 :goto_31

    .line 90
    :cond_16f
    const/16 p1, 0x0

    .line 84
    :goto_171
    move v8, v9

    goto/16 :goto_31

    .line 117
    :cond_174
    return v10
.end method

.method private static bounded(Ljava/lang/String;)Z
    .registers 4

    .line 170
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x200

    if-gt v0, v2, :cond_31

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_31

    .line 171
    :cond_1a
    move v0, v1

    :goto_1b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v2

    if-eqz v2, :cond_2c

    return v1

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 172
    :cond_2f
    const/4 p0, 0x1

    return p0

    .line 170
    :cond_31
    :goto_31
    return v1
.end method

.method private static compatibleArtistParts([Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 10

    .line 131
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_2e

    aget-object v3, p0, v2

    .line 132
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e

    goto :goto_2b

    .line 133
    :cond_e
    array-length v4, p1

    move v5, v1

    :goto_10
    if-ge v5, v4, :cond_2b

    aget-object v6, p1, v5

    .line 134
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_28

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_26

    invoke-virtual {v6, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_28

    :cond_26
    const/4 p0, 0x1

    return p0

    .line 133
    :cond_28
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    .line 131
    :cond_2b
    :goto_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 137
    :cond_2e
    return v1
.end method

.method private static compatibleNormalized(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 121
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method static fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 5

    .line 62
    const/4 v0, 0x0

    if-eqz p0, :cond_3b

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->sameHeader(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3b

    .line 63
    :cond_a
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object p0

    .line 64
    :cond_11
    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    goto :goto_20

    :cond_1e
    const-string v1, ""

    .line 65
    :goto_20
    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    if-eqz v2, :cond_31

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    iget-object p1, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2f

    goto :goto_31

    :cond_2f
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->lrc:Ljava/lang/String;

    .line 66
    :cond_31
    :goto_31
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-direct {p1, v2, p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 62
    :cond_3b
    :goto_3b
    return-object v0
.end method

.method private static normalized(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 141
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 143
    const/4 v1, 0x0

    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2a

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 144
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static normalizedArtistParts(Ljava/lang/String;)[Ljava/lang/String;
    .registers 3

    .line 125
    sget-object v0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->ARTIST_SEPARATOR:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object p0

    .line 126
    const/4 v0, 0x0

    :goto_7
    array-length v1, p0

    if-ge v0, v1, :cond_15

    aget-object v1, p0, v0

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 127
    :cond_15
    return-object p0
.end method

.method static read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 11

    .line 41
    const-string v0, "io.neta.music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_ca

    if-eqz p1, :cond_ca

    if-nez p2, :cond_f

    goto/16 :goto_ca

    .line 43
    :cond_f
    :try_start_f
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 44
    const-string p2, "io.neta.music.lyrics.VERSION"

    invoke-virtual {p0, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 45
    const-string v1, "io.neta.music.lyrics.MEDIA_ID"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "io.neta.music.lyrics.STATE"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 46
    const-string v3, "io.neta.music.lyrics.ARTIST"

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 47
    instance-of v4, p2, Ljava/lang/Long;

    if-eqz v4, :cond_c7

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long p2, v4, v6

    if-nez p2, :cond_c7

    instance-of p2, v1, Ljava/lang/String;

    if-eqz p2, :cond_c7

    instance-of p2, v2, Ljava/lang/String;

    if-nez p2, :cond_46

    goto/16 :goto_c7

    .line 49
    :cond_46
    check-cast v1, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    .line 50
    instance-of p2, v3, Ljava/lang/String;

    if-eqz p2, :cond_5a

    move-object p2, v3

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_5a

    check-cast v3, Ljava/lang/String;

    goto :goto_5c

    :cond_5a
    const-string v3, ""

    .line 51
    :goto_5c
    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_c6

    const/16 p2, 0x3a

    invoke-virtual {v1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-lez v4, :cond_c6

    invoke-virtual {v1, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-eq p2, v4, :cond_c6

    const-string p2, "ready"

    .line 52
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8f

    const-string p2, "loading"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8f

    const-string p2, "unavailable"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_8f

    goto :goto_c6

    .line 53
    :cond_8f
    const-string p2, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p1, p2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 54
    if-eqz p1, :cond_c5

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/16 v4, 0x200

    if-gt p2, v4, :cond_c5

    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a6

    goto :goto_c5

    .line 55
    :cond_a6
    const-string p1, "android.media.metadata.LYRIC"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 56
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_be

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 p2, 0x10000

    if-gt p1, p2, :cond_be

    check-cast p0, Ljava/lang/String;

    goto :goto_bf

    :cond_be
    move-object p0, v0

    .line 57
    :goto_bf
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-direct {p1, v1, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c4
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_c4} :catch_c8

    return-object p1

    .line 54
    :cond_c5
    :goto_c5
    return-object v0

    .line 52
    :cond_c6
    :goto_c6
    return-object v0

    .line 48
    :cond_c7
    :goto_c7
    return-object v0

    .line 58
    :catch_c8
    move-exception p0

    return-object v0

    .line 41
    :cond_ca
    :goto_ca
    return-object v0
.end method

.method static restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;
    .registers 5

    .line 70
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->hasArtist()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 71
    :cond_7
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 72
    if-eqz v1, :cond_18

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    return-object p0

    .line 73
    :cond_18
    new-instance v1, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v1, p0}, Landroid/media/MediaMetadata$Builder;-><init>(Landroid/media/MediaMetadata;)V

    iget-object p0, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v1, v0, p0}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p0

    return-object p0
.end method

.method private static versionWord(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    .line 160
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :goto_4
    const/4 v1, 0x0

    if-ltz v0, :cond_43

    .line 161
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    .line 162
    const/16 v3, 0x7a

    const/16 v4, 0x61

    const/4 v5, 0x1

    if-lez v0, :cond_23

    add-int/lit8 v6, v0, -0x1

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v4, :cond_23

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-gt v6, v3, :cond_23

    move v6, v5

    goto :goto_24

    :cond_23
    move v6, v1

    .line 163
    :goto_24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v2, v7, :cond_37

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    if-lt v7, v4, :cond_37

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-gt v2, v3, :cond_37

    move v1, v5

    .line 164
    :cond_37
    if-nez v6, :cond_3c

    if-nez v1, :cond_3c

    return v5

    .line 160
    :cond_3c
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_4

    .line 166
    :cond_43
    return v1
.end method

.method private static versions(Ljava/lang/String;)I
    .registers 7

    .line 148
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 149
    const-string v0, "\u73b0\u573a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 150
    const/4 v1, 0x0

    move v2, v1

    :goto_e
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->VERSIONS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_30

    .line 151
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->VERSIONS:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 152
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x7f

    if-le v4, v5, :cond_24

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    goto :goto_28

    .line 153
    :cond_24
    invoke-static {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versionWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 154
    :goto_28
    if-eqz v3, :cond_2d

    const/4 v3, 0x1

    shl-int/2addr v3, v2

    or-int/2addr v0, v3

    .line 150
    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 156
    :cond_30
    return v0
.end method
