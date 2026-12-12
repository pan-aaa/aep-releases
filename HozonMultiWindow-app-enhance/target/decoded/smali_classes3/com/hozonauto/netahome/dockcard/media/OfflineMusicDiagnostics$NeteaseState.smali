.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NeteaseState"
.end annotation


# instance fields
.field final eventSequence:J

.field final flag:I

.field final helperAfter:I

.field final helperBefore:I

.field final readSequence:J

.field final sourceAfter:I

.field final sourceBefore:I

.field final user:I


# direct methods
.method constructor <init>(IIII)V
    .registers 6

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1500()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->flag:I

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperBefore:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperAfter:I

    .line 245
    iput p3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceBefore:I

    iput p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceAfter:I

    .line 246
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p1

    const p2, 0x186a0

    div-int/2addr p1, p2

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->user:I

    .line 247
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1600()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->readSequence:J

    .line 248
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1700()J

    move-result-wide p1

    const-wide p3, 0x7fffffffffffffffL

    cmp-long p1, p1, p3

    if-gez p1, :cond_31

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1708()J

    .line 249
    :cond_31
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1700()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->eventSequence:J

    .line 250
    return-void
.end method


# virtual methods
.method fields()Ljava/lang/String;
    .registers 4

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " android_user="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->user:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " availability_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->eventSequence:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " flag_read_seq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->readSequence:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " flag_value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 254
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1800()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->flag:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " helper_before="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1900()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperBefore:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " helper_after="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 255
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1900()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperAfter:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " source8_before="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1900()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceBefore:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " source8_after="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 256
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;->access$1900()[Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceAfter:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 253
    return-object v0
.end method

.method fingerprint()I
    .registers 6

    .line 251
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->flag:I

    add-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperBefore:I

    iget v2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->helperAfter:I

    iget v3, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceBefore:I

    iget v4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$NeteaseState;->sourceAfter:I

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x5

    add-int/2addr v0, v1

    return v0
.end method
