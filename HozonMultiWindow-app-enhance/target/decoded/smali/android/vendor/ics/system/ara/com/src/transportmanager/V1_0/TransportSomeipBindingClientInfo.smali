.class public final Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;
.super Ljava/lang/Object;
.source "TransportSomeipBindingClientInfo.java"


# instance fields
.field public family:S

.field public ipv4:I

.field public ipv6:I

.field public port:S

.field public protocol:S


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    .line 6
    iput v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    .line 7
    iput v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    .line 8
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    .line 9
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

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

    .line 19
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;

    if-eq v2, v3, :cond_2

    return v1

    .line 22
    :cond_2
    check-cast p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;

    .line 23
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    if-eq v2, v3, :cond_3

    return v1

    .line 26
    :cond_3
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    iget v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    if-eq v2, v3, :cond_4

    return v1

    .line 29
    :cond_4
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    iget v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    if-eq v2, v3, :cond_5

    return v1

    .line 32
    :cond_5
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    if-eq v2, v3, :cond_6

    return v1

    .line 35
    :cond_6
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    iget-short p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    if-eq v2, p1, :cond_7

    return v1

    :cond_7
    return v0
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    .line 43
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    .line 44
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    .line 46
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    .line 47
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    .line 48
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 43
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .locals 2

    const-wide/16 v0, 0x0

    add-long/2addr v0, p3

    .line 97
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 98
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 99
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    const-wide/16 v0, 0xc

    add-long/2addr v0, p3

    .line 100
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    const-wide/16 v0, 0xe

    add-long/2addr p3, v0

    .line 101
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .locals 3

    const-wide/16 v0, 0x10

    .line 70
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 71
    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{"

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".family = "

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .ipv4 = "

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .ipv6 = "

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .port = "

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .protocol = "

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .locals 3

    const-wide/16 v0, 0x0

    add-long/2addr v0, p2

    .line 129
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->family:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 130
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv4:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 131
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->ipv6:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    add-long/2addr v0, p2

    .line 132
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->port:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0xe

    add-long/2addr p2, v0

    .line 133
    iget-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->protocol:S

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt16(JS)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .locals 3

    .line 105
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 106
    invoke-virtual {p0, v0, v1, v2}, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/TransportSomeipBindingClientInfo;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 107
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
