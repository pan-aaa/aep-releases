.class Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->lyricIdentity(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 127
    :try_start_0
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "lyrics-build.json"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_94

    .line 128
    :try_start_c
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 129
    const/16 v2, 0x400

    new-array v2, v2, [B

    .line 130
    :goto_15
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_30

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_88

    add-int/2addr v4, v3

    const/16 v5, 0x1000

    if-le v4, v5, :cond_2b

    .line 136
    if-eqz v0, :cond_2a

    :try_start_27
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_94

    .line 130
    :cond_2a
    return-void

    :cond_2b
    const/4 v4, 0x0

    :try_start_2c
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_15

    .line 131
    :cond_30
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 132
    const-string v1, "buildId"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "versionProfile"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "packageProfile"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 133
    const-string v4, "[A-Za-z0-9_.-]{1,128}"

    invoke-virtual {v1, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_82

    const-string v4, "1[.]([23])[.]1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_82

    const-string v4, "full"

    .line 134
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_73

    const-string v4, "music"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_73

    goto :goto_82

    .line 135
    :cond_73
    invoke-static {v3}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$002(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$302(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$102(Ljava/lang/String;)Ljava/lang/String;
    :try_end_7c
    .catchall {:try_start_2c .. :try_end_7c} :catchall_88

    .line 136
    if-eqz v0, :cond_98

    :try_start_7e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_98

    :cond_82
    :goto_82
    if-eqz v0, :cond_87

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_87
    .catchall {:try_start_7e .. :try_end_87} :catchall_94

    .line 134
    :cond_87
    return-void

    .line 127
    :catchall_88
    move-exception v1

    if-eqz v0, :cond_93

    :try_start_8b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_93

    :catchall_8f
    move-exception v0

    :try_start_90
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_93
    :goto_93
    throw v1
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_94

    .line 136
    :catchall_94
    move-exception v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricDiagnosticStore;->captureFailure()V

    .line 137
    :cond_98
    :goto_98
    return-void
.end method
