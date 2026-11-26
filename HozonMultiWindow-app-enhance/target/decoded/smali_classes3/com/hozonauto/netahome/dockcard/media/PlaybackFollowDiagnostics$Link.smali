.class public final Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;
.super Ljava/lang/Object;
.source "PlaybackFollowDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Link"
.end annotation


# instance fields
.field public final browserLane:J

.field public final inputSeq:J

.field public final inputSource:I

.field public final publicationSeq:J

.field public final route:I

.field public final trackEpoch:J


# direct methods
.method constructor <init>(JJJIIJ)V
    .registers 11

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->browserLane:J

    iput-wide p3, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->inputSeq:J

    iput-wide p5, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->publicationSeq:J

    iput p7, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->route:I

    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->inputSource:I

    iput-wide p9, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Link;->trackEpoch:J

    .line 26
    return-void
.end method
