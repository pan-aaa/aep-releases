.class public Lcn/com/jit/iot/v2x/JitCarJNI;
.super Ljava/lang/Object;
.source "JitCarJNI.java"


# static fields
.field public static ED25519:Ljava/lang/String;

.field public static RSA:Ljava/lang/String;

.field public static SHA1:Ljava/lang/String;

.field public static SHA256:Ljava/lang/String;

.field public static SM3:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "jitcarapi.jit"

    .line 12
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const-string v0, "sha1"

    .line 14
    sput-object v0, Lcn/com/jit/iot/v2x/JitCarJNI;->SHA1:Ljava/lang/String;

    const-string v0, "sha256"

    .line 15
    sput-object v0, Lcn/com/jit/iot/v2x/JitCarJNI;->SHA256:Ljava/lang/String;

    const-string v0, "SM3"

    .line 16
    sput-object v0, Lcn/com/jit/iot/v2x/JitCarJNI;->SM3:Ljava/lang/String;

    const-string v0, "rsa"

    .line 18
    sput-object v0, Lcn/com/jit/iot/v2x/JitCarJNI;->RSA:Ljava/lang/String;

    const-string v0, "ed25519"

    .line 19
    sput-object v0, Lcn/com/jit/iot/v2x/JitCarJNI;->ED25519:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public native caExport([B[J)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native certExport([B[JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native certImport(Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native certImport([BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native certP7bImport(Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native cipherFinish([B[JJ)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native cipherFree(J)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native cipherInit([JI[B[B)I
.end method

.method public native cipherUpdate([B[JJ[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native cleanKeyCert(Ljava/lang/String;)I
.end method

.method public native decrypt([BLjava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native encrypt([B[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native encrypt([B[B[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeDecrypt([B[JLjava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeDecrypt([B[JLjava/lang/String;[B[B[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeDecryptFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeEncrypt([B[J[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeEncrypt([B[J[B[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native envelopeEncryptFile(Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native exportPfx([B[JLjava/lang/String;Ljava/lang/String;)I
.end method

.method public native exportPfxByData([B[J[B[B[B[BLjava/lang/String;Ljava/lang/String;)I
.end method

.method public native genCsr([B[ILjava/lang/String;Ljava/lang/String;)I
.end method

.method public native gen_csr_file(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)I
.end method

.method public native gen_keypair(Ljava/lang/String;)I
.end method

.method public native getCertSerial([B[JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getCertSubject([B[JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getCertValidityNotAfter([JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getCertValidityNotBefore([JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getCertValidityTimestamp([JLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getCertValidityTimestamp([J[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getKeyCertStatus([ILjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getKeyCertStatus([I[B[B[B[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native getLibVersion()Ljava/lang/String;
.end method

.method public native jitiot_set_caname(Ljava/lang/String;)I
.end method

.method public native jitiot_set_path(Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public native log_clear(Ljava/lang/String;)I
.end method

.method public native log_set_path(Ljava/lang/String;)I
.end method

.method public native pkcs1Sign([B[J[BILjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs1Verify([B[BI[BLjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs7Sign([B[J[BIILjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs7SignFile([B[JLjava/lang/String;ILjava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs7Verify([BLjava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs7Verify([B[BLjava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native pkcs7VerifyFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native setAlgorithm(I)I
.end method

.method public native sycDecrypt([B[J[BI[B[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native sycDecryptFile(Ljava/lang/String;Ljava/lang/String;I[B[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native sycEncrypt([B[J[BI[B[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public native sycEncryptFile(Ljava/lang/String;Ljava/lang/String;I[B[B)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
