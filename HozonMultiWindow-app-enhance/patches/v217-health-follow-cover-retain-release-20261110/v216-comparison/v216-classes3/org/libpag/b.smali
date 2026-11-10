.class abstract Lorg/libpag/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static a(Ljava/lang/String;)[B
    .registers 9

    const-string v0, "NetworkFetcher"

    .line 1
    invoke-static {p0}, Lorg/libpag/PAGDiskCache;->ReadFile(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_c

    .line 2
    array-length v2, v1

    if-lez v2, :cond_c

    return-object v1

    .line 6
    :cond_c
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    .line 9
    :try_start_12
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 10
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1d} :catch_87
    .catchall {:try_start_12 .. :try_end_1d} :catchall_84

    :try_start_1d
    const-string v4, "GET"

    .line 11
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 12
    invoke-virtual {v3}, Ljava/net/URLConnection;->connect()V

    .line 13
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 14
    div-int/lit8 v5, v4, 0x64

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4e

    .line 15
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error: HTTP response code "

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_42} :catch_81
    .catchall {:try_start_1d .. :try_end_42} :catchall_7f

    .line 44
    :try_start_42
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_46

    goto :goto_4a

    :catch_46
    move-exception p0

    .line 46
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 50
    :goto_4a
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    .line 51
    :cond_4e
    :try_start_4e
    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_52} :catch_81
    .catchall {:try_start_4e .. :try_end_52} :catchall_7f

    const/16 v5, 0x400

    :try_start_54
    new-array v5, v5, [B

    .line 55
    :goto_56
    invoke-virtual {v4, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_62

    const/4 v7, 0x0

    .line 56
    invoke-virtual {v1, v5, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_56

    .line 59
    :cond_62
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .line 60
    invoke-static {p0, v5}, Lorg/libpag/PAGDiskCache;->WriteFile(Ljava/lang/String;[B)Z
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_69} :catch_7d
    .catchall {:try_start_54 .. :try_end_69} :catchall_bd

    .line 69
    :try_start_69
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_6c} :catch_6d

    goto :goto_71

    :catch_6d
    move-exception p0

    .line 71
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 76
    :goto_71
    :try_start_71
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_74} :catch_75

    goto :goto_79

    :catch_75
    move-exception p0

    .line 78
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 82
    :goto_79
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v5

    :catch_7d
    move-exception p0

    goto :goto_8a

    :catchall_7f
    move-exception p0

    goto :goto_bf

    :catch_81
    move-exception p0

    move-object v4, v2

    goto :goto_8a

    :catchall_84
    move-exception p0

    move-object v3, v2

    goto :goto_bf

    :catch_87
    move-exception p0

    move-object v3, v2

    move-object v4, v3

    .line 83
    :goto_8a
    :try_start_8a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_a5
    .catchall {:try_start_8a .. :try_end_a5} :catchall_bd

    if-eqz v4, :cond_af

    .line 89
    :try_start_a7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_aa} :catch_ab

    goto :goto_af

    :catch_ab
    move-exception p0

    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 96
    :cond_af
    :goto_af
    :try_start_af
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b2
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b2} :catch_b3

    goto :goto_b7

    :catch_b3
    move-exception p0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_b7
    if-eqz v3, :cond_bc

    .line 102
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_bc
    return-object v2

    :catchall_bd
    move-exception p0

    move-object v2, v4

    :goto_bf
    if-eqz v2, :cond_c9

    .line 103
    :try_start_c1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c4} :catch_c5

    goto :goto_c9

    :catch_c5
    move-exception v0

    .line 105
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 110
    :cond_c9
    :goto_c9
    :try_start_c9
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_cc
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_cc} :catch_cd

    goto :goto_d1

    :catch_cd
    move-exception v0

    .line 112
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_d1
    if-eqz v3, :cond_d6

    .line 116
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 118
    :cond_d6
    throw p0
.end method
