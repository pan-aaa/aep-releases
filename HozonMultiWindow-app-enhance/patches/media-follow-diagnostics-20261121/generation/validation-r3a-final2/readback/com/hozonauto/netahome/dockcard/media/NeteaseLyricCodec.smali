.class public final Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;
.super Ljava/lang/Object;
.source "NeteaseLyricCodec.java"


# static fields
.field private static final ALPHABET:Ljava/lang/String; = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

.field private static final EXPONENT:Ljava/math/BigInteger;

.field private static final IV:Ljava/lang/String; = "0102030405060708"

.field private static final MAX_CHARS:I = 0x10000

.field private static final MAX_LINES:I = 0x400

.field private static final MAX_LINE_CHARS:I = 0x400

.field private static final MAX_LRC_TIME_MS:J = 0x39386ffL

.field private static final MODULUS:Ljava/math/BigInteger;

.field private static final NONCE:Ljava/lang/String; = "0CoJUm6Qyw8W8jud"

.field private static final RANDOM:Ljava/security/SecureRandom;

.field private static final YRC_LINE:Ljava/util/regex/Pattern;

.field private static final YRC_WORD:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 21
    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "010001"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->EXPONENT:Ljava/math/BigInteger;

    .line 22
    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "00e0b509f6259df8642dbc35662901477df22677ec152b5ff68ace615bb7b725152b3ab17a876aea8a5aa76d2e417629ec4ee341f56135fccf695280104e0312ecbda92557c93870114af6c9d05c4f7f0c3685b7a46bee255932575cce10b424d813cfe4875d3e82047b97ddef52741d546b8e289dc6935b3ece0462db0a22b8e7"

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->MODULUS:Ljava/math/BigInteger;

    .line 24
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->RANDOM:Ljava/security/SecureRandom;

    .line 27
    const-string v0, "^\\[(\\d{1,10}),(\\d{1,10})\\](.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->YRC_LINE:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "(?:\\[(\\d{1,10}),(\\d{1,10})\\])?\\((\\d{1,10}),(\\d{1,10})(?:,(\\d{1,10}))?\\)([^\\(\\[]*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->YRC_WORD:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static aes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 54
    const-string v0, "AES/CBC/PKCS5Padding"

    invoke-static {v0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v0

    .line 55
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v2, "AES"

    invoke-direct {v1, p1, v2}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance p1, Ljavax/crypto/spec/IvParameterSpec;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 56
    const-string v3, "0102030405060708"

    invoke-virtual {v3, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-direct {p1, v2}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 55
    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 57
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static form(J)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_b7

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"csrf_token\":\"\",\"id\":\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\",\"lv\":-1,\"tv\":-1,\"rv\":-1,\"yv\":-1}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 38
    new-instance p1, Ljava/lang/StringBuilder;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 39
    const/4 v1, 0x0

    :goto_27
    if-ge v1, v0, :cond_3f

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->RANDOM:Ljava/security/SecureRandom;

    const-string v3, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    .line 40
    :cond_3f
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 42
    :try_start_43
    const-string v1, "0CoJUm6Qyw8W8jud"

    invoke-static {p0, v1}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->aes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 43
    invoke-static {p0, p1}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->aes(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->reverse()Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 45
    new-instance v1, Ljava/math/BigInteger;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Ljava/math/BigInteger;-><init>(I[B)V

    sget-object p1, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->EXPONENT:Ljava/math/BigInteger;

    sget-object v2, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->MODULUS:Ljava/math/BigInteger;

    invoke-virtual {v1, p1, v2}, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    move-result-object p1

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 47
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    :goto_7d
    if-ge v2, v1, :cond_87

    const/16 v3, 0x30

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7d

    .line 48
    :cond_87
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "params="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "&encSecKey="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_ad
    .catch Ljava/security/GeneralSecurityException; {:try_start_43 .. :try_end_ad} :catch_ae

    return-object p0

    .line 50
    :catch_ae
    move-exception p0

    new-instance p0, Ljava/io/IOException;

    const-string p1, "lyric_codec"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 35
    :cond_b7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "lyric_id"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static number(Ljava/lang/String;)J
    .registers 7

    .line 98
    const-wide/16 v0, -0x1

    :try_start_2
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6} :catch_f

    const-wide/32 v4, 0x7fffffff

    cmp-long p0, v2, v4

    if-gtz p0, :cond_e

    move-wide v0, v2

    :cond_e
    return-wide v0

    .line 99
    :catch_f
    move-exception p0

    return-wide v0
.end method

.method public static yrcToLrc(Ljava/lang/String;)Ljava/lang/String;
    .registers 23

    .line 62
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_141

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_141

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_17

    move-object/from16 v18, v1

    goto/16 :goto_143

    .line 63
    :cond_17
    const-string v2, "\\r?\\n"

    const/4 v4, -0x1

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 64
    array-length v2, v0

    const/16 v4, 0x400

    if-le v2, v4, :cond_24

    return-object v1

    .line 65
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    nop

    .line 67
    array-length v5, v0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2d
    if-ge v7, v5, :cond_135

    aget-object v9, v0, v7

    .line 68
    sget-object v10, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->YRC_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 69
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_45

    move-object/from16 v18, v1

    goto/16 :goto_12c

    .line 70
    :cond_45
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->number(Ljava/lang/String;)J

    move-result-wide v11

    const/4 v13, 0x2

    invoke-virtual {v9, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->number(Ljava/lang/String;)J

    move-result-wide v13

    .line 71
    const-wide/16 v15, 0x0

    cmp-long v17, v11, v15

    if-ltz v17, :cond_132

    const-wide/32 v17, 0x39386ff

    cmp-long v17, v11, v17

    if-gtz v17, :cond_132

    cmp-long v13, v13, v15

    if-gez v13, :cond_6c

    move-object/from16 v18, v1

    goto/16 :goto_134

    .line 72
    :cond_6c
    const/4 v13, 0x3

    invoke-virtual {v9, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 73
    sget-object v13, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->YRC_WORD:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 74
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 75
    move-object/from16 v18, v1

    const/4 v1, 0x0

    const/16 v17, 0x0

    .line 76
    :goto_81
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v19

    if-eqz v19, :cond_c6

    .line 77
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->start()I

    move-result v6

    if-ne v6, v1, :cond_c5

    add-int/lit8 v1, v17, 0x1

    if-le v1, v4, :cond_92

    goto :goto_c5

    .line 78
    :cond_92
    move v6, v10

    :goto_93
    const/4 v10, 0x5

    if-gt v6, v10, :cond_ad

    .line 79
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_a9

    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/hozonauto/netahome/dockcard/media/NeteaseLyricCodec;->number(Ljava/lang/String;)J

    move-result-wide v20

    cmp-long v10, v20, v15

    if-gez v10, :cond_a9

    return-object v18

    .line 78
    :cond_a9
    add-int/lit8 v6, v6, 0x1

    const/4 v10, 0x1

    goto :goto_93

    .line 80
    :cond_ad
    const/4 v6, 0x6

    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-le v6, v4, :cond_bc

    return-object v18

    .line 82
    :cond_bc
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->end()I

    move-result v6

    move/from16 v17, v1

    move v1, v6

    const/4 v10, 0x1

    goto :goto_81

    .line 77
    :cond_c5
    :goto_c5
    return-object v18

    .line 84
    :cond_c6
    if-nez v17, :cond_e4

    .line 85
    const/16 v1, 0x28

    invoke-virtual {v9, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_e3

    const/16 v1, 0x5b

    invoke-virtual {v9, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_e3

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v4, :cond_df

    goto :goto_e3

    .line 86
    :cond_df
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_eb

    .line 85
    :cond_e3
    :goto_e3
    return-object v18

    .line 87
    :cond_e4
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v6

    if-eq v1, v6, :cond_eb

    return-object v18

    .line 88
    :cond_eb
    :goto_eb
    add-int/lit8 v8, v8, 0x1

    if-le v8, v4, :cond_f0

    return-object v18

    .line 89
    :cond_f0
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_fb

    const/16 v1, 0xa

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 90
    :cond_fb
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/32 v9, 0xea60

    div-long v15, v11, v9

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    rem-long v9, v11, v9

    const-wide/16 v15, 0x3e8

    div-long/2addr v9, v15

    .line 91
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    rem-long/2addr v11, v15

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v6, v9, v10}, [Ljava/lang/Object;

    move-result-object v6

    .line 90
    const-string v9, "[%02d:%02d.%03d]"

    invoke-static {v1, v9, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 91
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-le v1, v3, :cond_12c

    return-object v18

    .line 67
    :cond_12c
    :goto_12c
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v1, v18

    goto/16 :goto_2d

    .line 71
    :cond_132
    move-object/from16 v18, v1

    :goto_134
    return-object v18

    .line 94
    :cond_135
    move-object/from16 v18, v1

    if-nez v8, :cond_13c

    move-object/from16 v1, v18

    goto :goto_140

    :cond_13c
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_140
    return-object v1

    .line 62
    :cond_141
    move-object/from16 v18, v1

    :goto_143
    return-object v18
.end method
