.class public Lcn/com/jit/iot/v2x/JitCipher;
.super Ljava/lang/Object;
.source "JitCipher.java"


# static fields
.field public static carApi:Lcn/com/jit/iot/v2x/JitCarJNI;


# instance fields
.field m_ctx:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    sget-object v0, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    if-nez v0, :cond_0

    .line 17
    new-instance v0, Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-direct {v0}, Lcn/com/jit/iot/v2x/JitCarJNI;-><init>()V

    sput-object v0, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    :cond_0
    return-void
.end method

.method private getCipherType(Ljava/lang/String;)I
    .locals 6

    .line 40
    const-class v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary$jitiot_cipher_type;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 41
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 43
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p1, 0x0

    .line 46
    :try_start_0
    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method


# virtual methods
.method public cipherFinish()[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x400

    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v2, v1, [J

    .line 98
    sget-object v3, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-wide v4, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    invoke-virtual {v3, v0, v2, v4, v5}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherFinish([B[JJ)I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    .line 100
    aget-wide v5, v2, v4

    long-to-int v1, v5

    new-array v1, v1, [B

    .line 101
    aget-wide v2, v2, v4

    long-to-int v2, v2

    invoke-static {v0, v4, v1, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 102
    sget-object v0, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-wide v2, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    invoke-virtual {v0, v2, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherFree(J)I

    return-object v1

    .line 106
    :cond_0
    sget-object v0, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-wide v5, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    invoke-virtual {v0, v5, v6}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherFree(J)I

    .line 107
    new-instance v0, Ljava/lang/Exception;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v4

    const-string v2, "%04x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public cipherInit(Ljava/lang/String;[B[B)I
    .locals 2

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_0

    .line 26
    :cond_0
    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/JitCipher;->getCipherType(Ljava/lang/String;)I

    move-result p1

    new-array v0, v0, [J

    .line 30
    sget-object v1, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {v1, v0, p1, p2, p3}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherInit([JI[B[B)I

    move-result p1

    if-nez p1, :cond_1

    const/4 p2, 0x0

    .line 33
    aget-wide p2, v0, p2

    iput-wide p2, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    :cond_1
    return p1

    :cond_2
    :goto_0
    return v0
.end method

.method public cipherUpdate([B)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    array-length v0, p1

    add-int/lit16 v0, v0, 0x200

    .line 71
    new-array v0, v0, [B

    const/4 v7, 0x1

    new-array v8, v7, [J

    .line 78
    sget-object v1, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-wide v4, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    move-object v2, v0

    move-object v3, v8

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherUpdate([B[JJ[B)I

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 80
    aget-wide v2, v8, v1

    long-to-int p1, v2

    new-array p1, p1, [B

    .line 81
    aget-wide v2, v8, v1

    long-to-int v2, v2

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    .line 85
    :cond_0
    sget-object v0, Lcn/com/jit/iot/v2x/JitCipher;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-wide v2, p0, Lcn/com/jit/iot/v2x/JitCipher;->m_ctx:J

    invoke-virtual {v0, v2, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->cipherFree(J)I

    .line 86
    new-instance v0, Ljava/lang/Exception;

    new-array v2, v7, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v2, v1

    const-string p1, "%04x"

    invoke-static {p1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
