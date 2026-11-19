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

    .line 16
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

    .line 77
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "android.media.metadata.TITLE"

    invoke-virtual {v1, v2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 78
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

    .line 79
    :goto_1c
    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versions(Ljava/lang/String;)I

    move-result v3

    .line 80
    const-string v4, "android.media.metadata.DURATION"

    invoke-virtual {v1, v4}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 81
    const/4 v1, 0x0

    move v6, v1

    :goto_28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    if-ge v6, v7, :cond_16f

    .line 82
    const/16 v7, 0xa

    invoke-virtual {v0, v7, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    .line 83
    if-gez v7, :cond_3b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    .line 84
    :cond_3b
    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 85
    add-int/2addr v7, v8

    .line 86
    const-string v9, "\ufeff"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_54

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 87
    :cond_54
    const-string v9, "["

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_164

    const-string v9, "]"

    invoke-virtual {v6, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_6a

    move-object/from16 v9, p2

    move/from16 p1, v1

    goto/16 :goto_168

    .line 88
    :cond_6a
    const/16 v9, 0x3a

    invoke-virtual {v6, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    .line 89
    if-gt v9, v8, :cond_78

    move-object/from16 v9, p2

    move/from16 p1, v1

    goto/16 :goto_168

    .line 90
    :cond_78
    invoke-virtual {v6, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    .line 91
    const-string v11, "ti"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-string v13, "length"

    const-string v14, "ar"

    if-nez v12, :cond_a4

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a4

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a4

    move-object/from16 v9, p2

    move/from16 p1, v1

    goto/16 :goto_168

    .line 92
    :cond_a4
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v12, v8

    invoke-virtual {v6, v9, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 93
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_bf

    move-object/from16 v9, p2

    move/from16 p1, v1

    goto/16 :goto_168

    .line 94
    :cond_bf
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->bounded(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_c6

    return v1

    .line 95
    :cond_c6
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_dc

    .line 96
    invoke-static {v2, v6}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatible(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_d3

    return v1

    .line 97
    :cond_d3
    invoke-static {v6}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versions(Ljava/lang/String;)I

    move-result v9

    .line 98
    if-eqz v9, :cond_dc

    if-eq v9, v3, :cond_dc

    return v1

    .line 100
    :cond_dc
    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_eb

    move-object/from16 v9, p2

    invoke-static {v9, v6}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatibleArtist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_ed

    return v1

    :cond_eb
    move-object/from16 v9, p2

    .line 101
    :cond_ed
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_161

    const-wide/16 v10, 0x0

    cmp-long v12, v4, v10

    if-lez v12, :cond_161

    .line 102
    sget-object v12, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->LENGTH:Ljava/util/regex/Pattern;

    invoke-virtual {v12, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 103
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v12

    if-eqz v12, :cond_15e

    .line 104
    const/4 v12, 0x3

    invoke-virtual {v6, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    .line 105
    const/4 v15, 0x2

    if-nez v12, :cond_110

    move/from16 p1, v1

    goto :goto_12c

    :cond_110
    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    move/from16 p1, v1

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v8, :cond_11f

    const-wide/16 v16, 0x64

    goto :goto_12a

    :cond_11f
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v15, :cond_128

    const-wide/16 v16, 0xa

    goto :goto_12a

    :cond_128
    const-wide/16 v16, 0x1

    :goto_12a
    mul-long v10, v10, v16

    .line 106
    :goto_12c
    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    const-wide/32 v18, 0xea60

    mul-long v16, v16, v18

    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v18

    const-wide/16 v20, 0x3e8

    mul-long v18, v18, v20

    add-long v16, v16, v18

    add-long v16, v16, v10

    .line 107
    sub-long v16, v16, v4

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    const-wide/16 v15, 0xa

    const-wide/16 v13, 0x3a98

    div-long v0, v4, v15

    invoke-static {v13, v14, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    cmp-long v0, v10, v0

    if-lez v0, :cond_163

    return p1

    .line 103
    :cond_15e
    move/from16 p1, v1

    goto :goto_163

    .line 101
    :cond_161
    move/from16 p1, v1

    .line 110
    :cond_163
    :goto_163
    goto :goto_168

    .line 87
    :cond_164
    move-object/from16 v9, p2

    move/from16 p1, v1

    .line 81
    :goto_168
    move-object/from16 v0, p0

    move/from16 v1, p1

    move v6, v7

    goto/16 :goto_28

    .line 111
    :cond_16f
    return v8
.end method

.method private static bounded(Ljava/lang/String;)Z
    .registers 4

    .line 158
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

    .line 159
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

    .line 160
    :cond_2f
    const/4 p0, 0x1

    return p0

    .line 158
    :cond_31
    :goto_31
    return v1
.end method

.method private static compatible(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 115
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 116
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    :goto_24
    return p0
.end method

.method private static compatibleArtist(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 13

    .line 120
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatible(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 121
    :cond_8
    nop

    .line 122
    const-string v0, "(?i)\\s+(?:feat\\.?|ft\\.?|featuring|with)\\s+|[/\\\\&\u3001,\uff0c;\uff1b+\u00d7]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v2, :cond_41

    aget-object v5, p0, v4

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v8, v3

    :goto_1c
    if-ge v8, v7, :cond_3e

    aget-object v9, v6, v8

    .line 123
    invoke-static {v5}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3b

    invoke-static {v9}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3b

    invoke-static {v5, v9}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->compatible(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3b

    return v1

    .line 122
    :cond_3b
    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    :cond_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 125
    :cond_41
    return v3
.end method

.method static fence(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 5

    .line 61
    const/4 v0, 0x0

    if-eqz p0, :cond_3b

    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->sameHeader(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_3b

    .line 62
    :cond_a
    invoke-virtual {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->same(Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object p0

    .line 63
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

    .line 64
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

    .line 65
    :cond_31
    :goto_31
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    iget-object v2, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->id:Ljava/lang/String;

    iget-object p0, p0, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->state:Ljava/lang/String;

    invoke-direct {p1, v2, p0, v1, v0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 61
    :cond_3b
    :goto_3b
    return-object v0
.end method

.method private static normalized(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 129
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 131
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

    .line 132
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static read(Ljava/lang/String;Landroid/media/MediaMetadata;Landroid/os/Bundle;)Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;
    .registers 11

    .line 40
    const-string v0, "io.neta.music"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_ca

    if-eqz p1, :cond_ca

    if-nez p2, :cond_f

    goto/16 :goto_ca

    .line 42
    :cond_f
    :try_start_f
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0, p2}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 43
    const-string p2, "io.neta.music.lyrics.VERSION"

    invoke-virtual {p0, p2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 44
    const-string v1, "io.neta.music.lyrics.MEDIA_ID"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "io.neta.music.lyrics.STATE"

    invoke-virtual {p0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 45
    const-string v3, "io.neta.music.lyrics.ARTIST"

    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 46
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

    .line 48
    :cond_46
    check-cast v1, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    .line 49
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

    .line 50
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

    .line 51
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

    .line 52
    :cond_8f
    const-string p2, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p1, p2}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 53
    if-eqz p1, :cond_c5

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    const/16 v4, 0x200

    if-gt p2, v4, :cond_c5

    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_a6

    goto :goto_c5

    .line 54
    :cond_a6
    const-string p1, "android.media.metadata.LYRIC"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 55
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

    .line 56
    :goto_bf
    new-instance p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;

    invoke-direct {p1, v1, v2, v3, p0}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c4
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_c4} :catch_c8

    return-object p1

    .line 53
    :cond_c5
    :goto_c5
    return-object v0

    .line 51
    :cond_c6
    :goto_c6
    return-object v0

    .line 47
    :cond_c7
    :goto_c7
    return-object v0

    .line 57
    :catch_c8
    move-exception p0

    return-object v0

    .line 40
    :cond_ca
    :goto_ca
    return-object v0
.end method

.method static restoreArtist(Landroid/media/MediaMetadata;Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;)Landroid/media/MediaMetadata;
    .registers 5

    .line 69
    invoke-virtual {p1}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->hasArtist()Z

    move-result v0

    if-nez v0, :cond_7

    return-object p0

    .line 70
    :cond_7
    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p0, v0}, Landroid/media/MediaMetadata;->getText(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    .line 71
    if-eqz v1, :cond_18

    iget-object v2, p1, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics$Input;->artist:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    return-object p0

    .line 72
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

    .line 148
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    :goto_4
    const/4 v1, 0x0

    if-ltz v0, :cond_43

    .line 149
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    .line 150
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

    .line 151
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

    .line 152
    :cond_37
    if-nez v6, :cond_3c

    if-nez v1, :cond_3c

    return v5

    .line 148
    :cond_3c
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    goto :goto_4

    .line 154
    :cond_43
    return v1
.end method

.method private static versions(Ljava/lang/String;)I
    .registers 7

    .line 136
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 137
    const-string v0, "\u73b0\u573a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 138
    const/4 v1, 0x0

    move v2, v1

    :goto_e
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->VERSIONS:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_30

    .line 139
    sget-object v3, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->VERSIONS:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 140
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x7f

    if-le v4, v5, :cond_24

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    goto :goto_28

    .line 141
    :cond_24
    invoke-static {p0, v3}, Lcom/hozonauto/netahome/dockcard/media/NetaSessionLyrics;->versionWord(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    .line 142
    :goto_28
    if-eqz v3, :cond_2d

    const/4 v3, 0x1

    shl-int/2addr v3, v2

    or-int/2addr v0, v3

    .line 138
    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 144
    :cond_30
    return v0
.end method
