.class public final Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;
.super Ljava/lang/Object;
.source "LyricProtocol.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# instance fields
.field closed:Z

.field final ingress:J

.field lastReceivedMs:J

.field lastSequence:J

.field public final provider:Ljava/lang/String;

.field final track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;J)V
    .registers 7

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastSequence:J

    .line 48
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->provider:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->ingress:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastReceivedMs:J

    .line 49
    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 67
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 68
    invoke-static {p0}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->disconnect(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;)V

    .line 69
    return-void
.end method

.method public submit(ILcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;JJLjava/lang/String;IIJLjava/lang/String;)Z
    .registers 21

    .line 55
    move/from16 v3, p8

    move/from16 v4, p9

    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    .line 56
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p5

    .line 57
    iget-boolean v2, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->closed:Z

    const/4 v5, 0x0

    if-nez v2, :cond_77

    const/4 v2, 0x1

    if-ne p1, v2, :cond_77

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    if-ne p2, p1, :cond_77

    const-wide/16 p1, 0x0

    cmp-long v6, p3, p1

    if-ltz v6, :cond_77

    iget-wide v6, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->lastSequence:J

    cmp-long v6, p3, v6

    if-lez v6, :cond_77

    .line 58
    const-string v6, "ms"

    invoke-virtual {v6, p7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_77

    cmp-long v6, v0, p1

    if-ltz v6, :cond_77

    const-wide/16 v6, 0x1388

    cmp-long v0, v0, v6

    if-gtz v0, :cond_77

    if-lt v4, v2, :cond_77

    const/4 v0, 0x3

    if-gt v4, v0, :cond_77

    if-lt v3, v2, :cond_77

    const/4 v0, 0x4

    if-gt v3, v0, :cond_77

    cmp-long v0, p10, p1

    if-ltz v0, :cond_77

    const-wide/32 v0, 0x7fffffff

    cmp-long v0, p10, v0

    if-gtz v0, :cond_77

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide v0, v0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long p1, v0, p1

    if-lez p1, :cond_5c

    iget-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    iget-wide p1, p1, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;->durationMs:J

    cmp-long p1, p10, p1

    if-lez p1, :cond_5c

    goto :goto_77

    .line 62
    :cond_5c
    if-eqz p12, :cond_67

    invoke-virtual/range {p12 .. p12}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 p2, 0x10000

    if-le p1, p2, :cond_67

    return v5

    .line 63
    :cond_67
    if-eq v3, v2, :cond_6c

    if-eqz p12, :cond_6c

    return v5

    .line 64
    :cond_6c
    move-object v0, p0

    move-wide v1, p3

    move-wide/from16 v5, p10

    move-object/from16 v7, p12

    invoke-static/range {v0 .. v7}, Lcom/hozonauto/netahome/dockcard/media/McLyricEngine;->submit(Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;JIIJLjava/lang/String;)Z

    move-result p1

    return p1

    .line 61
    :cond_77
    :goto_77
    return v5
.end method

.method public track()Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;
    .registers 2

    .line 50
    invoke-static {}, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol;->requireLocalMain()V

    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Session;->track:Lcom/hozonauto/netahome/dockcard/media/LyricProtocol$Track;

    return-object v0
.end method
