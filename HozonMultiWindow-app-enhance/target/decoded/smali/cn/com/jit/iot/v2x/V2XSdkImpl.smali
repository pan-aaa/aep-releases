.class public Lcn/com/jit/iot/v2x/V2XSdkImpl;
.super Ljava/lang/Object;
.source "V2XSdkImpl.java"

# interfaces
.implements Lcn/com/jit/iot/v2x/V2XSdkInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/com/jit/iot/v2x/V2XSdkImpl$V2XSdkImplHolder;
    }
.end annotation


# static fields
.field public static carApi:Lcn/com/jit/iot/v2x/JitCarJNI;


# instance fields
.field TAG:Ljava/lang/String;

.field alg:Ljava/lang/String;

.field pin:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "cn.com.jit.iot.v2x.V2XSdkImpl"

    .line 30
    iput-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->TAG:Ljava/lang/String;

    const-string v0, "123456"

    .line 54
    iput-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    const-string v0, "rsa"

    .line 1123
    iput-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->alg:Ljava/lang/String;

    .line 33
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-direct {v0}, Lcn/com/jit/iot/v2x/JitCarJNI;-><init>()V

    sput-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    :cond_0
    return-void
.end method

.method synthetic constructor <init>(Lcn/com/jit/iot/v2x/V2XSdkImpl$1;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;-><init>()V

    return-void
.end method

.method private concatArray([B[B)[B
    .locals 3

    .line 850
    array-length v0, p1

    array-length v1, p2

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 851
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 852
    array-length p1, p1

    array-length v1, p2

    invoke-static {p2, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private getCipherType(Ljava/lang/String;)I
    .locals 6

    .line 1093
    const-class v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary$jitiot_cipher_type;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1094
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, -0x1

    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 1096
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 p1, 0x0

    .line 1099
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

.method public static getInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/com/jit/iot/v2x/V2XSdkInterface;
    .locals 1

    .line 46
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl$V2XSdkImplHolder;->INSTANCE:Lcn/com/jit/iot/v2x/V2XSdkImpl;

    invoke-direct {v0, p0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->setPin(Ljava/lang/String;)V

    .line 48
    sget-object p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {p0, p1, p2}, Lcn/com/jit/iot/v2x/JitCarJNI;->jitiot_set_path(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    sget-object p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {p0, p3}, Lcn/com/jit/iot/v2x/JitCarJNI;->jitiot_set_caname(Ljava/lang/String;)I

    .line 51
    sget-object p0, Lcn/com/jit/iot/v2x/V2XSdkImpl$V2XSdkImplHolder;->INSTANCE:Lcn/com/jit/iot/v2x/V2XSdkImpl;

    return-object p0
.end method

.method private jitiot_set_caname(Ljava/lang/String;)I
    .locals 1

    .line 587
    sget-object v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->INSTANCE:Lcn/com/jit/iot/v2x/JitcarapiLibrary;

    invoke-interface {v0, p1}, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->jitiot_set_caname(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private jitiot_set_path(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    .line 583
    sget-object v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->INSTANCE:Lcn/com/jit/iot/v2x/JitcarapiLibrary;

    invoke-interface {v0, p1, p2}, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->jitiot_set_path(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private numToHex16(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 367
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "%04x"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setPin(Ljava/lang/String;)V
    .locals 0

    .line 591
    iput-object p1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public base64Decode(Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 392
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    const/4 p1, 0x0

    return-object p1
.end method

.method public base64Encode([B)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 371
    array-length p1, p1

    mul-int/lit8 p1, p1, 0x3

    .line 372
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const-string p1, ""

    return-object p1
.end method

.method public caExport()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x1000

    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v1, v1, [J

    .line 1426
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {v2, v0, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->caExport([B[J)I

    move-result v2

    if-nez v2, :cond_0

    .line 1428
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    long-to-int v1, v4

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    .line 1430
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public certExport()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x1000

    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v1, v1, [J

    .line 259
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->certExport([B[JLjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    .line 261
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    long-to-int v1, v4

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    .line 263
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public certImport(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 74
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->certImport(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 78
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 72
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public certImport([B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    .line 96
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->certImport([BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 100
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 94
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public certP7bImport(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->base64Decode(Ljava/lang/String;)[B

    .line 84
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->certP7bImport(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 88
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public cert_subject_set(Ljava/lang/String;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public cleanKeyCert()I
    .locals 1

    const/16 v0, 0x2a

    return v0
.end method

.method public decrypt(Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-virtual {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->base64Decode(Ljava/lang/String;)[B

    move-result-object p1

    .line 214
    array-length p1, p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    return-object p1
.end method

.method public digest([BLjava/lang/String;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "sha256"

    .line 775
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "sha1"

    .line 777
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "SM3"

    .line 779
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_0
    const/16 p1, 0x400

    .line 787
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    return-object p1

    .line 783
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not support "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public digestFile(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, "sha256"

    .line 806
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "sha1"

    .line 808
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "SM3"

    .line 810
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    :goto_0
    const/16 p1, 0x400

    .line 818
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    return-object p1

    .line 814
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not support "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public doGetOnTLS(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public doGetOnTLS_ex(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string p1, ""

    return-object p1
.end method

.method public encrypt([B)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 235
    array-length p1, p1

    add-int/lit16 p1, p1, 0x800

    mul-int/lit8 p1, p1, 0x2

    .line 236
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const-string p1, ""

    return-object p1
.end method

.method public encrypt([B[B)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 617
    array-length p1, p1

    add-int/lit16 p1, p1, 0x800

    mul-int/lit8 p1, p1, 0x2

    .line 618
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const-string p1, ""

    return-object p1
.end method

.method public envelopeDecrypt(Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 164
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    new-array v1, v1, [B

    new-array v0, v0, [J

    .line 166
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v1, v0, p1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->envelopeDecrypt([B[JLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 168
    aget-wide v2, v0, p1

    long-to-int v2, v2

    new-array v2, v2, [B

    .line 169
    aget-wide v3, v0, p1

    long-to-int v0, v3

    invoke-static {v1, p1, v2, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2

    .line 172
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 161
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public envelopeDecrypt(Ljava/lang/String;[B[B[B)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    if-eqz p4, :cond_2

    .line 181
    array-length v1, p2

    array-length v2, p3

    if-ne v1, v2, :cond_1

    array-length v1, p3

    array-length v2, p4

    if-ne v1, v2, :cond_1

    array-length v1, p2

    array-length v2, p4

    if-ne v1, v2, :cond_1

    .line 184
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    new-array v1, v1, [B

    new-array v0, v0, [J

    .line 186
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v9, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, v1

    move-object v4, v0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-virtual/range {v2 .. v9}, Lcn/com/jit/iot/v2x/JitCarJNI;->envelopeDecrypt([B[JLjava/lang/String;[B[B[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 188
    aget-wide p2, v0, p1

    long-to-int p2, p2

    new-array p2, p2, [B

    .line 189
    aget-wide p3, v0, p1

    long-to-int p3, p3

    invoke-static {v1, p1, p2, p1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p2

    .line 192
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 182
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 179
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public envelopeDecryptFile(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 661
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, p2, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->envelopeDecryptFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    return p1

    .line 663
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 657
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public envelopeEncrypt([B)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 201
    array-length v1, p1

    const/16 v2, 0x1388

    if-ge v1, v2, :cond_0

    const/16 v1, 0x2710

    goto :goto_0

    :cond_0
    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    .line 202
    :goto_0
    new-array v1, v1, [B

    new-array v0, v0, [J

    .line 204
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v1, v0, p1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->envelopeEncrypt([B[J[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    .line 206
    new-instance p1, Ljava/lang/String;

    const/4 v2, 0x0

    aget-wide v3, v0, v2

    long-to-int v0, v3

    invoke-direct {p1, v1, v2, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    .line 208
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public envelopeEncrypt([B[B)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    .line 604
    array-length v1, p1

    const/16 v2, 0x1388

    if-ge v1, v2, :cond_0

    const/16 v1, 0x2710

    goto :goto_0

    :cond_0
    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    .line 605
    :goto_0
    new-array v1, v1, [B

    new-array v0, v0, [J

    .line 607
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v7, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, v1

    move-object v4, v0

    move-object v5, p1

    move-object v6, p2

    invoke-virtual/range {v2 .. v7}, Lcn/com/jit/iot/v2x/JitCarJNI;->envelopeEncrypt([B[J[B[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    .line 609
    new-instance p1, Ljava/lang/String;

    const/4 p2, 0x0

    aget-wide v2, v0, p2

    long-to-int v0, v2

    invoke-direct {p1, v1, p2, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    .line 611
    :cond_1
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 601
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public envelopeEncryptFile(Ljava/lang/String;[BLjava/lang/String;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, -0x1

    return p1
.end method

.method public genCsr(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    const/16 v1, 0x800

    new-array v1, v1, [B

    new-array v0, v0, [I

    .line 62
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v1, v0, p1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->genCsr([B[ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    .line 64
    new-instance p1, Ljava/lang/String;

    const/4 v2, 0x0

    aget v0, v0, v2

    invoke-direct {p1, v1, v2, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    .line 66
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public genRandomData(ILjava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 837
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    return-object p1
.end method

.method public gen_csr_file(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 0

    const/16 p1, 0x2a

    return p1
.end method

.method public gen_keypair()I
    .locals 2

    .line 416
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->gen_keypair(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getCertSerial()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x40

    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v1, v1, [J

    .line 354
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->getCertSerial([B[JLjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    .line 356
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    long-to-int v1, v4

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    .line 358
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCertSubject()Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x100

    new-array v0, v0, [B

    const/4 v1, 0x1

    new-array v1, v1, [J

    .line 715
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v0, v1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->getCertSubject([B[JLjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    .line 717
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    long-to-int v1, v4

    invoke-direct {v2, v0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    return-object v2

    .line 719
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCertValidityNotAfter()Ljava/util/Date;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [J

    .line 312
    sget-object v1, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v2, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcn/com/jit/iot/v2x/JitCarJNI;->getCertValidityNotAfter([JLjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    .line 314
    aget-wide v2, v0, v1

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    .line 315
    new-instance v2, Ljava/util/Date;

    aget-wide v0, v0, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v0, v3

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object v2

    .line 314
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "-1"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 317
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCertValidityNotBefore()Ljava/util/Date;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [J

    .line 301
    sget-object v1, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v2, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcn/com/jit/iot/v2x/JitCarJNI;->getCertValidityNotBefore([JLjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x0

    .line 303
    aget-wide v2, v0, v1

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    .line 304
    new-instance v2, Ljava/util/Date;

    aget-wide v0, v0, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v0, v3

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    return-object v2

    .line 303
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "-1"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 306
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCertValidityTimestamp()[Ljava/util/Date;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 324
    :try_start_0
    invoke-virtual {p0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCertValidityNotBefore()Ljava/util/Date;

    move-result-object v0

    .line 325
    invoke-virtual {p0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCertValidityNotAfter()Ljava/util/Date;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/util/Date;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v0

    .line 331
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCertValidityTimestamp([B)[Ljava/util/Date;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x2

    new-array v1, v0, [J

    .line 339
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2, v1, p1, v3}, Lcn/com/jit/iot/v2x/JitCarJNI;->getCertValidityTimestamp([J[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 341
    aget-wide v2, v1, p1

    const-wide/16 v4, -0x1

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    aget-wide v6, v1, v2

    cmp-long v3, v6, v4

    if-eqz v3, :cond_0

    new-array v0, v0, [Ljava/util/Date;

    .line 343
    new-instance v3, Ljava/util/Date;

    aget-wide v4, v1, p1

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    aput-object v3, v0, p1

    .line 344
    new-instance p1, Ljava/util/Date;

    aget-wide v3, v1, v2

    mul-long/2addr v3, v6

    invoke-direct {p1, v3, v4}, Ljava/util/Date;-><init>(J)V

    aput-object p1, v0, v2

    return-object v0

    .line 341
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "-1"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 347
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getKeyCertStatus()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 273
    sget-object v1, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v2, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lcn/com/jit/iot/v2x/JitCarJNI;->getKeyCertStatus([ILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 275
    aget v0, v0, v1

    return v0

    .line 277
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getKeyCertStatus([B[B[B[B)I
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    if-eqz p4, :cond_2

    .line 286
    array-length v1, p1

    array-length v2, p2

    if-ne v1, v2, :cond_1

    array-length v1, p2

    array-length v2, p3

    if-ne v1, v2, :cond_1

    array-length v1, p1

    array-length v2, p3

    if-ne v1, v2, :cond_1

    new-array v0, v0, [I

    .line 290
    sget-object v3, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v9, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v4, v0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-virtual/range {v3 .. v9}, Lcn/com/jit/iot/v2x/JitCarJNI;->getKeyCertStatus([I[B[B[B[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 293
    aget p1, v0, p1

    return p1

    .line 295
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 287
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 284
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getLibVersion()Ljava/lang/String;
    .locals 1

    .line 363
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {v0}, Lcn/com/jit/iot/v2x/JitCarJNI;->getLibVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSslSocketFactory([B[B[B[BLjava/util/ArrayList;)Lcn/com/jit/iot/http/HttpsUtil$SSLParams;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B[B",
            "Ljava/util/ArrayList<",
            "[B>;)",
            "Lcn/com/jit/iot/http/HttpsUtil$SSLParams;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v0, p0

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    const/4 v1, 0x1

    if-eqz p4, :cond_7

    if-eqz v4, :cond_7

    if-eqz v5, :cond_7

    if-eqz v6, :cond_7

    .line 1357
    array-length v2, v4

    array-length v3, v5

    if-ne v2, v3, :cond_6

    array-length v2, v5

    array-length v3, v6

    if-ne v2, v3, :cond_6

    array-length v2, v4

    array-length v3, v6

    if-ne v2, v3, :cond_6

    const-string v2, "PKCS12"

    .line 1360
    invoke-static {v2}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v10

    const/16 v2, 0x1000

    new-array v11, v2, [B

    new-array v12, v1, [J

    .line 1376
    sget-object v1, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v9, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v2, v11

    move-object v3, v12

    move-object v4, p1

    move-object v5, p2

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object v8, v9

    invoke-virtual/range {v1 .. v9}, Lcn/com/jit/iot/v2x/JitCarJNI;->exportPfxByData([B[J[B[B[B[BLjava/lang/String;Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_5

    .line 1384
    new-instance v1, Ljava/io/ByteArrayInputStream;

    const/4 v3, 0x0

    aget-wide v4, v12, v3

    long-to-int v4, v4

    invoke-direct {v1, v11, v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1385
    iget-object v4, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    invoke-virtual {v10, v1, v4}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 1386
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1388
    invoke-virtual {v10}, Ljava/security/KeyStore;->size()I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "BKS"

    .line 1389
    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 1390
    iget-object v4, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    move-object v2, v1

    .line 1392
    :cond_0
    invoke-virtual {v10}, Ljava/security/KeyStore;->aliases()Ljava/util/Enumeration;

    move-result-object v1

    .line 1393
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1394
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1395
    invoke-virtual {v10, v4}, Ljava/security/KeyStore;->isKeyEntry(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1396
    iget-object v5, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toCharArray()[C

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v5

    .line 1397
    invoke-virtual {v10, v4}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object v6

    .line 1398
    iget-object v7, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toCharArray()[C

    move-result-object v7

    invoke-virtual {v2, v4, v5, v7, v6}, Ljava/security/KeyStore;->setKeyEntry(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V

    goto :goto_0

    .line 1399
    :cond_2
    invoke-virtual {v10, v4}, Ljava/security/KeyStore;->isCertificateEntry(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1400
    invoke-virtual {v10, v4}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    goto :goto_0

    .line 1406
    :cond_3
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1407
    iget-object v4, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/security/KeyStore;->store(Ljava/io/OutputStream;[C)V

    .line 1409
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Ljava/io/ByteArrayInputStream;

    .line 1410
    :goto_1
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 1411
    new-instance v4, Ljava/io/ByteArrayInputStream;

    move-object/from16 v5, p5

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-direct {v4, v6}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1414
    :cond_4
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1415
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 1416
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    goto :goto_2

    .line 1418
    :cond_5
    iget-object v3, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getSslSocketFactory failed.result="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v2

    .line 1420
    :goto_2
    iget-object v1, v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Lcn/com/jit/iot/http/HttpsUtil;->getSslSocketFactory([Ljava/io/InputStream;Ljava/io/InputStream;Ljava/lang/String;)Lcn/com/jit/iot/http/HttpsUtil$SSLParams;

    move-result-object v1

    return-object v1

    .line 1358
    :cond_6
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1355
    :cond_7
    new-instance v2, Ljava/lang/Exception;

    invoke-direct {p0, v1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getSslSocketFactory([Ljava/lang/String;)Lcn/com/jit/iot/http/HttpsUtil$SSLParams;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "PKCS12"

    .line 1290
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    const/16 v1, 0x1000

    new-array v1, v1, [B

    const/4 v2, 0x1

    new-array v2, v2, [J

    .line 1303
    sget-object v3, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v4, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v3, v1, v2, v4, v4}, Lcn/com/jit/iot/v2x/JitCarJNI;->exportPfx([B[JLjava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_5

    .line 1311
    new-instance v3, Ljava/io/ByteArrayInputStream;

    const/4 v5, 0x0

    aget-wide v6, v2, v5

    long-to-int v2, v6

    invoke-direct {v3, v1, v5, v2}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 1312
    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 1313
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1315
    invoke-virtual {v0}, Ljava/security/KeyStore;->size()I

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "BKS"

    .line 1316
    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    .line 1317
    iget-object v2, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    move-object v4, v1

    .line 1319
    :cond_0
    invoke-virtual {v0}, Ljava/security/KeyStore;->aliases()Ljava/util/Enumeration;

    move-result-object v1

    .line 1320
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1321
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1322
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->isKeyEntry(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1323
    iget-object v3, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v3

    .line 1324
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object v6

    .line 1325
    iget-object v7, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toCharArray()[C

    move-result-object v7

    invoke-virtual {v4, v2, v3, v7, v6}, Ljava/security/KeyStore;->setKeyEntry(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V

    goto :goto_0

    .line 1326
    :cond_2
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->isCertificateEntry(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1327
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Ljava/security/KeyStore;->setCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    goto :goto_0

    .line 1333
    :cond_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1334
    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    invoke-virtual {v4, v0, v1}, Ljava/security/KeyStore;->store(Ljava/io/OutputStream;[C)V

    .line 1336
    array-length v1, p1

    new-array v4, v1, [Ljava/io/FileInputStream;

    .line 1337
    :goto_1
    array-length v1, p1

    if-ge v5, v1, :cond_4

    .line 1338
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    aget-object v3, p1, v5

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    aput-object v1, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1341
    :cond_4
    new-instance p1, Ljava/io/ByteArrayInputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1342
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 1343
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V

    goto :goto_2

    .line 1345
    :cond_5
    iget-object p1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getSslSocketFactory failed.result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p1, v4

    .line 1347
    :goto_2
    iget-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-static {v4, p1, v0}, Lcn/com/jit/iot/http/HttpsUtil;->getSslSocketFactory([Ljava/io/InputStream;Ljava/io/InputStream;Ljava/lang/String;)Lcn/com/jit/iot/http/HttpsUtil$SSLParams;

    move-result-object p1

    return-object p1
.end method

.method public get_csr_file(Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public get_csr_hash(Ljava/lang/String;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public log_clear()I
    .locals 1

    .line 477
    sget-object v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->INSTANCE:Lcn/com/jit/iot/v2x/JitcarapiLibrary;

    invoke-interface {v0}, Lcn/com/jit/iot/v2x/JitcarapiLibrary;->jitiot_log_clear()I

    move-result v0

    return v0
.end method

.method public log_export()[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method public log_set_path(Ljava/lang/String;)I
    .locals 1

    .line 427
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {v0, p1}, Lcn/com/jit/iot/v2x/JitCarJNI;->log_set_path(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public pkcs1Sign([BLjava/lang/String;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "sha256"

    .line 729
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 p2, 0x2

    move v6, p2

    goto :goto_0

    :cond_0
    const-string v0, "sha1"

    .line 731
    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v6, v1

    .line 737
    :goto_0
    array-length p2, p1

    add-int/lit16 p2, p2, 0x800

    new-array p2, p2, [B

    new-array v0, v1, [J

    .line 739
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v7, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, p2

    move-object v4, v0

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs1Sign([B[J[BILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 741
    aget-wide v1, v0, p1

    long-to-int v1, v1

    new-array v1, v1, [B

    .line 742
    aget-wide v2, v0, p1

    long-to-int v0, v2

    invoke-static {p2, p1, v1, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    .line 745
    :cond_1
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 734
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not support "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pkcs1Verify([B[BLjava/lang/String;[B)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-nez p4, :cond_0

    goto :goto_2

    :cond_0
    const-string v1, "sha256"

    .line 757
    invoke-virtual {p3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    :goto_0
    move v5, v0

    goto :goto_1

    :cond_1
    const-string v1, "sha1"

    .line 759
    invoke-virtual {p3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 765
    :goto_1
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v7, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, p1

    move-object v4, p2

    move-object v6, p4

    invoke-virtual/range {v2 .. v7}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs1Verify([B[BI[BLjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    const/4 p1, 0x0

    return p1

    .line 769
    :cond_2
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 762
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "not support "

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_2
    return v0
.end method

.method public pkcs7Sign([BZLjava/lang/String;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "sha256"

    .line 106
    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 p3, 0x2

    move v7, p3

    goto :goto_0

    :cond_0
    const-string v0, "sha1"

    .line 108
    invoke-virtual {p3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v7, v1

    :goto_0
    const/4 p3, 0x0

    if-eqz p2, :cond_1

    move v6, p3

    goto :goto_1

    :cond_1
    const/4 p2, 0x3

    move v6, p2

    .line 123
    :goto_1
    array-length p2, p1

    add-int/lit16 p2, p2, 0x1000

    new-array p2, p2, [B

    new-array v0, v1, [J

    .line 125
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v8, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, p2

    move-object v4, v0

    move-object v5, p1

    invoke-virtual/range {v2 .. v8}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs7Sign([B[J[BIILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    .line 127
    new-instance p1, Ljava/lang/String;

    aget-wide v0, v0, p3

    long-to-int v0, v0

    invoke-direct {p1, p2, p3, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    .line 129
    :cond_2
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 111
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "not support "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pkcs7SignFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    const-string v1, "sha256"

    .line 674
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p2, 0x2

    move v6, p2

    goto :goto_0

    :cond_0
    const-string v1, "sha1"

    .line 676
    invoke-virtual {p2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v6, v0

    :goto_0
    const/16 p2, 0x2000

    new-array p2, p2, [B

    new-array v0, v0, [J

    .line 685
    sget-object v2, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v7, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    move-object v3, p2

    move-object v4, v0

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs7SignFile([B[JLjava/lang/String;ILjava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    .line 687
    new-instance p1, Ljava/lang/String;

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    long-to-int v0, v2

    invoke-direct {p1, p2, v1, v0}, Ljava/lang/String;-><init>([BII)V

    return-object p1

    .line 689
    :cond_1
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 679
    :cond_2
    new-instance p1, Ljava/lang/Exception;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not support "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 671
    :cond_3
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pkcs7Verify([BLjava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 138
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, p2, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs7Verify([BLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    return p1

    .line 142
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 136
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pkcs7Verify([B[BLjava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    .line 151
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs7Verify([B[BLjava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    return p1

    .line 155
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 149
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public pkcs7VerifyFile(Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 701
    invoke-virtual {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->base64Decode(Ljava/lang/String;)[B

    .line 703
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->pin:Ljava/lang/String;

    invoke-virtual {v0, p1, p2, v1}, Lcn/com/jit/iot/v2x/JitCarJNI;->pkcs7VerifyFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 707
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 695
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public request_cert(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 p1, 0x2a

    return p1
.end method

.method public request_cert_ip(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 p1, 0x2a

    return p1
.end method

.method public setAlgorithm(Ljava/lang/String;)I
    .locals 2

    const-string v0, "rsa"

    .line 1128
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    .line 1130
    iput-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->alg:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "ed25519"

    .line 1131
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    .line 1133
    iput-object v0, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->alg:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1138
    :goto_0
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    invoke-virtual {v0, p1}, Lcn/com/jit/iot/v2x/JitCarJNI;->setAlgorithm(I)I

    move-result p1

    return p1
.end method

.method public setTempPath(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public sycDecrypt([BLjava/lang/String;[B[B)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 966
    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCipherType(Ljava/lang/String;)I

    move-result v5

    .line 967
    array-length p2, p1

    add-int/lit16 p2, p2, 0x100

    new-array p2, p2, [B

    new-array v0, v0, [J

    .line 969
    sget-object v1, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    move-object v2, p2

    move-object v3, v0

    move-object v4, p1

    move-object v6, p3

    move-object v7, p4

    invoke-virtual/range {v1 .. v7}, Lcn/com/jit/iot/v2x/JitCarJNI;->sycDecrypt([B[J[BI[B[B)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 971
    aget-wide p3, v0, p1

    long-to-int p3, p3

    new-array p3, p3, [B

    .line 972
    aget-wide v0, v0, p1

    long-to-int p4, v0

    invoke-static {p2, p1, p3, p1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p3

    .line 975
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 963
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sycDecryptFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-eqz p4, :cond_1

    if-eqz p5, :cond_1

    .line 1078
    invoke-direct {p0, p3}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCipherType(Ljava/lang/String;)I

    move-result v3

    .line 1080
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcn/com/jit/iot/v2x/JitCarJNI;->sycDecryptFile(Ljava/lang/String;Ljava/lang/String;I[B[B)I

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 1084
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 1076
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sycEncrypt([BLjava/lang/String;[B[B)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    if-eqz p4, :cond_1

    .line 881
    iget-object v1, p0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cipherAlgName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    invoke-direct {p0, p2}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCipherType(Ljava/lang/String;)I

    move-result v7

    .line 883
    array-length p2, p1

    add-int/lit16 p2, p2, 0x100

    new-array p2, p2, [B

    new-array v0, v0, [J

    .line 885
    sget-object v3, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    move-object v4, p2

    move-object v5, v0

    move-object v6, p1

    move-object v8, p3

    move-object v9, p4

    invoke-virtual/range {v3 .. v9}, Lcn/com/jit/iot/v2x/JitCarJNI;->sycEncrypt([B[J[BI[B[B)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 887
    aget-wide p3, v0, p1

    long-to-int p3, p3

    new-array p3, p3, [B

    .line 888
    aget-wide v0, v0, p1

    long-to-int p4, v0

    invoke-static {p2, p1, p3, p1, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p3

    .line 891
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2

    .line 879
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public sycEncryptFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B[B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1039
    invoke-direct {p0, p3}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCipherType(Ljava/lang/String;)I

    move-result v3

    .line 1041
    sget-object v0, Lcn/com/jit/iot/v2x/V2XSdkImpl;->carApi:Lcn/com/jit/iot/v2x/JitCarJNI;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcn/com/jit/iot/v2x/JitCarJNI;->sycEncryptFile(Ljava/lang/String;Ljava/lang/String;I[B[B)I

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 1045
    :cond_0
    new-instance p2, Ljava/lang/Exception;

    invoke-direct {p0, p1}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->numToHex16(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public testFun()V
    .locals 6

    const-string v0, "AES_128_CTR"

    .line 1110
    invoke-direct {p0, v0}, Lcn/com/jit/iot/v2x/V2XSdkImpl;->getCipherType(Ljava/lang/String;)I

    move-result v0

    .line 1111
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ctv="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1113
    const-class v0, Lcn/com/jit/iot/v2x/JitcarapiLibrary$jitiot_cipher_type;

    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    .line 1114
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 1115
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
