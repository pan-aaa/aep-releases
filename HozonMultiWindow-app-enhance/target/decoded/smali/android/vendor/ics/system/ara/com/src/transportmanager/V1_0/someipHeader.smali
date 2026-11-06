.class public final Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;
.super Ljava/lang/Object;
.source "someipHeader.java"


# instance fields
.field public client_id:S

.field public interface_version:B

.field public message_length:I

.field public message_type:S

.field public method_id:S

.field public protocol_version:B

.field public return_code:B

.field public service_id:S

.field public session_id:S


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    .line 6
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    .line 7
    iput v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    .line 8
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    .line 9
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    .line 10
    iput-byte v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    .line 11
    iput-byte v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    .line 12
    iput-short v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    .line 13
    iput-byte v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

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

    .line 23
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    if-eq v2, v3, :cond_2

    return v1

    .line 26
    :cond_2
    check-cast p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;

    .line 27
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    if-eq v2, v3, :cond_3

    return v1

    .line 30
    :cond_3
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    if-eq v2, v3, :cond_4

    return v1

    .line 33
    :cond_4
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    iget v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    if-eq v2, v3, :cond_5

    return v1

    .line 36
    :cond_5
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    if-eq v2, v3, :cond_6

    return v1

    .line 39
    :cond_6
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    if-eq v2, v3, :cond_7

    return v1

    .line 42
    :cond_7
    iget-byte v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    iget-byte v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    if-eq v2, v3, :cond_8

    return v1

    .line 45
    :cond_8
    iget-byte v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    iget-byte v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    if-eq v2, v3, :cond_9

    return v1

    .line 48
    :cond_9
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    iget-short v3, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    if-eq v2, v3, :cond_a

    return v1

    .line 51
    :cond_a
    iget-byte v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    iget-byte p1, p1, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    if-eq v2, p1, :cond_b

    return v1

    :cond_b
    return v0
.end method

.method public final hashCode()I
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 59
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    .line 60
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    .line 61
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    .line 62
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    .line 63
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    .line 64
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    .line 65
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    .line 66
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    .line 67
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    .line 68
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 59
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .locals 2

    const-wide/16 v0, 0x0

    add-long/2addr v0, p3

    .line 125
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    const-wide/16 v0, 0x2

    add-long/2addr v0, p3

    .line 126
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 127
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 128
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    const-wide/16 v0, 0xa

    add-long/2addr v0, p3

    .line 129
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    const-wide/16 v0, 0xc

    add-long/2addr v0, p3

    .line 130
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    const-wide/16 v0, 0xd

    add-long/2addr v0, p3

    .line 131
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    const-wide/16 v0, 0xe

    add-long/2addr v0, p3

    .line 132
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result p1

    iput-short p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 133
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p1

    iput-byte p1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "{"

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".service_id = "

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .method_id = "

    .line 77
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .message_length = "

    .line 79
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    iget v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .client_id = "

    .line 81
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .session_id = "

    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .protocol_version = "

    .line 85
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .interface_version = "

    .line 87
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .message_type = "

    .line 89
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    iget-short v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", .return_code = "

    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget-byte v1, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "}"

    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .locals 3

    const-wide/16 v0, 0x0

    add-long/2addr v0, p2

    .line 161
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->service_id:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 162
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->method_id:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 163
    iget v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_length:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 164
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->client_id:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0xa

    add-long/2addr v0, p2

    .line 165
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->session_id:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0xc

    add-long/2addr v0, p2

    .line 166
    iget-byte v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->protocol_version:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0xd

    add-long/2addr v0, p2

    .line 167
    iget-byte v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->interface_version:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0xe

    add-long/2addr v0, p2

    .line 168
    iget-short v2, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->message_type:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x10

    add-long/2addr p2, v0

    .line 169
    iget-byte v0, p0, Landroid/vendor/ics/system/ara/com/src/transportmanager/V1_0/someipHeader;->return_code:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    return-void
.end method
