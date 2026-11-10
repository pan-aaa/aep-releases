.class public Lcom/hozonauto/commonbase/http/log/RequestInterceptor;
.super Ljava/lang/Object;
.source "RequestInterceptor.java"

# interfaces
.implements Lokhttp3/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;
    }
.end annotation


# instance fields
.field mHandler:Lcom/hozonauto/commonbase/http/GlobalHttpHandler;
    .annotation build Landroidx/annotation/Nullable;
    .end annotation
.end field

.field mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

.field printLevel:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertCharset(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 3

    .line 156
    invoke-virtual {p0}, Ljava/nio/charset/Charset;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "["

    .line 157
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    return-object p0

    :cond_e
    add-int/lit8 v0, v0, 0x1

    .line 161
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isForm(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 149
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_18

    .line 152
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "x-www-form-urlencoded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public static isHtml(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 142
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_18

    .line 145
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "html"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public static isJson(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 128
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_18

    .line 131
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public static isParseable(Lokhttp3/MediaType;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    .line 105
    invoke-virtual {p0}, Lokhttp3/MediaType;->type()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_2f

    .line 108
    :cond_a
    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isText(Lokhttp3/MediaType;)Z

    move-result v1

    if-nez v1, :cond_2e

    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isPlain(Lokhttp3/MediaType;)Z

    move-result v1

    if-nez v1, :cond_2e

    .line 109
    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isJson(Lokhttp3/MediaType;)Z

    move-result v1

    if-nez v1, :cond_2e

    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isForm(Lokhttp3/MediaType;)Z

    move-result v1

    if-nez v1, :cond_2e

    .line 110
    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isHtml(Lokhttp3/MediaType;)Z

    move-result v1

    if-nez v1, :cond_2e

    invoke-static {p0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isXml(Lokhttp3/MediaType;)Z

    move-result p0

    if-eqz p0, :cond_2f

    :cond_2e
    const/4 v0, 0x1

    :cond_2f
    :goto_2f
    return v0
.end method

.method public static isPlain(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 121
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_18

    .line 124
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "plain"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method public static isText(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_14

    .line 114
    invoke-virtual {p0}, Lokhttp3/MediaType;->type()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_14

    .line 117
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->type()Ljava/lang/String;

    move-result-object p0

    const-string v0, "text"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_14
    :goto_14
    const/4 p0, 0x0

    return p0
.end method

.method public static isXml(Lokhttp3/MediaType;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 135
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_18

    .line 138
    :cond_9
    invoke-virtual {p0}, Lokhttp3/MediaType;->subtype()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x0

    return p0
.end method

.method private parseContent(Lokhttp3/ResponseBody;Ljava/lang/String;Lokio/Buffer;)Ljava/lang/String;
    .registers 5

    const-string v0, "UTF-8"

    .line 267
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    .line 268
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 270
    invoke-virtual {p1, v0}, Lokhttp3/MediaType;->charset(Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object v0

    :cond_10
    const-string p1, "gzip"

    .line 273
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_25

    .line 275
    invoke-virtual {p3}, Lokio/Buffer;->readByteArray()[B

    move-result-object p1

    invoke-static {v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->convertCharset(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/ZipHelper;->decompressForGzip([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_25
    const-string p1, "zlib"

    .line 276
    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 278
    invoke-virtual {p3}, Lokio/Buffer;->readByteArray()[B

    move-result-object p1

    invoke-static {v0}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->convertCharset(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/hozonauto/commonbase/utils/ZipHelper;->decompressToStringForZlib([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 281
    :cond_3a
    invoke-virtual {p3, v0}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static parseParams(Lokhttp3/Request;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 76
    :try_start_0
    invoke-virtual {p0}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    invoke-virtual {p0}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object p0

    if-nez p0, :cond_11

    const-string p0, ""

    return-object p0

    .line 80
    :cond_11
    new-instance v0, Lokio/Buffer;

    invoke-direct {v0}, Lokio/Buffer;-><init>()V

    .line 81
    invoke-virtual {p0, v0}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    const-string v1, "UTF-8"

    .line 82
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    .line 83
    invoke-virtual {p0}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object p0

    if-eqz p0, :cond_29

    .line 85
    invoke-virtual {p0, v1}, Lokhttp3/MediaType;->charset(Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;

    move-result-object v1

    .line 87
    :cond_29
    invoke-virtual {v0, v1}, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    .line 88
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/UrlEncoderUtils;->hasUrlEncoded(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 89
    invoke-static {v1}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->convertCharset(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 91
    :cond_3b
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/CharacterHandler;->jsonFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3f} :catch_40

    return-object p0

    :catch_40
    move-exception p0

    .line 93
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{\"error\": \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\"}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private printResult(Lokhttp3/Request;Lokhttp3/Response;Z)Ljava/lang/String;
    .registers 6
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    :try_start_0
    invoke-virtual {p2}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    .line 239
    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object p3

    const-wide v0, 0x7fffffffffffffffL

    .line 240
    invoke-interface {p3, v0, v1}, Lokio/BufferedSource;->request(J)Z

    .line 241
    invoke-interface {p3}, Lokio/BufferedSource;->buffer()Lokio/Buffer;

    move-result-object p3

    .line 245
    invoke-virtual {p2}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object p2

    const-string v0, "Content-Encoding"

    .line 246
    invoke-virtual {p2, v0}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 248
    invoke-virtual {p3}, Lokio/Buffer;->clone()Lokio/Buffer;

    move-result-object p3

    .line 251
    invoke-direct {p0, p1, p2, p3}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->parseContent(Lokhttp3/ResponseBody;Ljava/lang/String;Lokio/Buffer;)Ljava/lang/String;

    move-result-object p1
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_2e} :catch_2f

    return-object p1

    :catch_2f
    move-exception p1

    .line 253
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 254
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "{\"error\": \""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    .registers 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 166
    invoke-interface/range {p1 .. p1}, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;

    move-result-object v2

    .line 168
    iget-object v3, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->printLevel:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->ALL:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v3, v4, :cond_1b

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->NONE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    if-eq v3, v4, :cond_19

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->REQUEST:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    if-ne v3, v4, :cond_19

    goto :goto_1b

    :cond_19
    move v3, v5

    goto :goto_1c

    :cond_1b
    :goto_1b
    move v3, v6

    :goto_1c
    if-eqz v3, :cond_41

    .line 172
    invoke-virtual {v2}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object v3

    if-eqz v3, :cond_3c

    invoke-virtual {v2}, Lokhttp3/Request;->body()Lokhttp3/RequestBody;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v3

    invoke-static {v3}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isParseable(Lokhttp3/MediaType;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 173
    iget-object v3, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    invoke-static {v2}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->parseParams(Lokhttp3/Request;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Lcom/hozonauto/commonbase/http/log/FormatPrinter;->printJsonRequest(Lokhttp3/Request;Ljava/lang/String;)V

    goto :goto_41

    .line 175
    :cond_3c
    iget-object v3, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    invoke-interface {v3, v2}, Lcom/hozonauto/commonbase/http/log/FormatPrinter;->printFileRequest(Lokhttp3/Request;)V

    .line 179
    :cond_41
    :goto_41
    iget-object v3, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->printLevel:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->ALL:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    if-eq v3, v4, :cond_4f

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->NONE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    if-eq v3, v4, :cond_50

    sget-object v4, Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;->RESPONSE:Lcom/hozonauto/commonbase/http/log/RequestInterceptor$Level;

    if-ne v3, v4, :cond_50

    :cond_4f
    move v5, v6

    :cond_50
    const-wide/16 v3, 0x0

    if-eqz v5, :cond_59

    .line 181
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    goto :goto_5a

    :cond_59
    move-wide v6, v3

    .line 184
    :goto_5a
    :try_start_5a
    invoke-interface {v0, v2}, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;

    move-result-object v8
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5e} :catch_e2

    if-eqz v5, :cond_64

    .line 189
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 191
    :cond_64
    invoke-virtual {v8}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v9

    const/4 v10, 0x0

    if-eqz v9, :cond_79

    .line 195
    invoke-virtual {v9}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v11

    invoke-static {v11}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isParseable(Lokhttp3/MediaType;)Z

    move-result v11

    if-eqz v11, :cond_79

    .line 196
    invoke-direct {v1, v2, v8, v5}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->printResult(Lokhttp3/Request;Lokhttp3/Response;Z)Ljava/lang/String;

    move-result-object v10

    :cond_79
    if-eqz v5, :cond_d8

    .line 200
    invoke-virtual {v2}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/HttpUrl;->encodedPathSegments()Ljava/util/List;

    move-result-object v2

    .line 201
    invoke-virtual {v8}, Lokhttp3/Response;->headers()Lokhttp3/Headers;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Headers;->toString()Ljava/lang/String;

    move-result-object v16

    .line 202
    invoke-virtual {v8}, Lokhttp3/Response;->code()I

    move-result v15

    .line 203
    invoke-virtual {v8}, Lokhttp3/Response;->isSuccessful()Z

    move-result v14

    .line 204
    invoke-virtual {v8}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v5

    .line 205
    invoke-virtual {v8}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v11

    invoke-virtual {v11}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v11

    invoke-virtual {v11}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v21

    if-eqz v9, :cond_c6

    .line 207
    invoke-virtual {v9}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v11

    invoke-static {v11}, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->isParseable(Lokhttp3/MediaType;)Z

    move-result v11

    if-eqz v11, :cond_c6

    .line 208
    iget-object v11, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    sget-object v12, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    sub-long/2addr v3, v6

    invoke-virtual {v12, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    .line 209
    invoke-virtual {v9}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v17

    move-object/from16 v18, v10

    move-object/from16 v19, v2

    move-object/from16 v20, v5

    .line 208
    invoke-interface/range {v11 .. v21}, Lcom/hozonauto/commonbase/http/log/FormatPrinter;->printJsonResponse(JZILjava/lang/String;Lokhttp3/MediaType;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d8

    .line 211
    :cond_c6
    iget-object v11, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mPrinter:Lcom/hozonauto/commonbase/http/log/FormatPrinter;

    sget-object v9, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    sub-long/2addr v3, v6

    invoke-virtual {v9, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v12

    move-object/from16 v17, v2

    move-object/from16 v18, v5

    move-object/from16 v19, v21

    invoke-interface/range {v11 .. v19}, Lcom/hozonauto/commonbase/http/log/FormatPrinter;->printFileResponse(JZILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    :cond_d8
    :goto_d8
    iget-object v2, v1, Lcom/hozonauto/commonbase/http/log/RequestInterceptor;->mHandler:Lcom/hozonauto/commonbase/http/GlobalHttpHandler;

    if-eqz v2, :cond_e1

    .line 219
    invoke-interface {v2, v10, v0, v8}, Lcom/hozonauto/commonbase/http/GlobalHttpHandler;->onHttpResultResponse(Ljava/lang/String;Lokhttp3/Interceptor$Chain;Lokhttp3/Response;)Lokhttp3/Response;

    move-result-object v0

    return-object v0

    :cond_e1
    return-object v8

    :catch_e2
    move-exception v0

    move-object v2, v0

    const-string v0, "Http Error"

    .line 186
    invoke-static {v0, v2}, Lcom/hozonauto/commonbase/utils/LogUtils;->w(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 187
    throw v2
.end method
