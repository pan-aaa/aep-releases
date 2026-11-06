.class public final Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;
.super Ljava/lang/Object;
.source "TransportSomeipBindingSession.java"


# instance fields
.field public header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    invoke-direct {v0}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;-><init>()V

    iput-object v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 15
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    if-eq v2, v3, :cond_2

    return v1

    .line 18
    :cond_2
    check-cast p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;

    .line 19
    iget-object v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    iget-object p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    invoke-static {v2, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 27
    iget-object v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    .line 28
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 27
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .locals 3

    .line 69
    iget-object v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    const-wide/16 v1, 0x0

    add-long/2addr p3, v1

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .locals 3

    const-wide/16 v0, 0x14

    .line 42
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 43
    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{"

    .line 34
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".header = "

    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    iget-object v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .locals 3

    .line 97
    iget-object v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->header:Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    const-wide/16 v1, 0x0

    add-long/2addr p2, v1

    invoke-virtual {v0, p1, p2, p3}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .locals 3

    .line 73
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 74
    invoke-virtual {p0, v0, v1, v2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingSession;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 75
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
