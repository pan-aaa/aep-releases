.class public Lcom/hozonauto/commonbase/utils/ZipHelper;
.super Ljava/lang/Object;
.source "ZipHelper.java"


# direct methods
.method public static closeQuietly(Ljava/io/Closeable;)V
    .registers 1

    if-eqz p0, :cond_8

    .line 264
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_5} :catch_6
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_8

    goto :goto_8

    :catch_6
    move-exception p0

    .line 266
    throw p0

    :catch_8
    :cond_8
    :goto_8
    return-void
.end method

.method public static decompressForGzip([BLjava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 239
    array-length v0, p0

    const/4 v1, 0x0

    .line 243
    :try_start_2
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_7} :catch_39
    .catchall {:try_start_2 .. :try_end_7} :catchall_36

    .line 244
    :try_start_7
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v2, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_33
    .catchall {:try_start_7 .. :try_end_c} :catchall_31

    .line 245
    :try_start_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 246
    new-array v0, v0, [B

    .line 248
    :goto_13
    invoke-virtual {p0, v0}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_24

    .line 249
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v6, v4, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_13

    .line 251
    :cond_24
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_28} :catch_2f
    .catchall {:try_start_c .. :try_end_28} :catchall_46

    .line 255
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 256
    invoke-static {v2}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    return-object p1

    :catch_2f
    move-exception p1

    goto :goto_3c

    :catchall_31
    move-exception p1

    goto :goto_48

    :catch_33
    move-exception p1

    move-object p0, v1

    goto :goto_3c

    :catchall_36
    move-exception p1

    move-object v2, v1

    goto :goto_48

    :catch_39
    move-exception p1

    move-object p0, v1

    move-object v2, p0

    .line 253
    :goto_3c
    :try_start_3c
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_46

    .line 255
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 256
    invoke-static {v2}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    return-object v1

    :catchall_46
    move-exception p1

    move-object v1, p0

    .line 255
    :goto_48
    invoke-static {v1}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 256
    invoke-static {v2}, Lcom/hozonauto/commonbase/utils/ZipHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 257
    throw p1
.end method

.method public static decompressForZlib([B)[B
    .registers 9

    .line 91
    new-instance v0, Ljava/util/zip/Inflater;

    invoke-direct {v0}, Ljava/util/zip/Inflater;-><init>()V

    .line 93
    array-length v1, p0

    const/4 v2, 0x0

    .line 96
    invoke-virtual {v0, p0, v2, v1}, Ljava/util/zip/Inflater;->setInput([BII)V

    .line 103
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :cond_f
    const/4 v3, 0x0

    .line 106
    :try_start_10
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v4

    if-nez v4, :cond_2b

    .line 107
    new-array v4, v1, [B

    .line 110
    invoke-virtual {v0, v4}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v5

    move v6, v2

    :goto_1d
    if-ge v6, v5, :cond_f

    .line 117
    aget-byte v7, v4, v6

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    invoke-interface {p0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    .line 121
    :cond_2b
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    new-array v3, v1, [B

    :goto_31
    if-ge v2, v1, :cond_46

    .line 123
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    aput-byte v4, v3, v2
    :try_end_3f
    .catch Ljava/util/zip/DataFormatException; {:try_start_10 .. :try_end_3f} :catch_42

    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :catch_42
    move-exception p0

    .line 127
    invoke-virtual {p0}, Ljava/util/zip/DataFormatException;->printStackTrace()V

    .line 130
    :cond_46
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    return-object v3
.end method

.method public static decompressToStringForZlib([BLjava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 64
    invoke-static {p0}, Lcom/hozonauto/commonbase/utils/ZipHelper;->decompressForZlib([B)[B

    move-result-object p0

    if-eqz p0, :cond_12

    .line 68
    :try_start_6
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    array-length v2, p0

    invoke-direct {v0, p0, v1, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_d
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_6 .. :try_end_d} :catch_e

    goto :goto_13

    :catch_e
    move-exception p0

    .line 74
    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return-object v0
.end method
