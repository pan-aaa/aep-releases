.class public final Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;
.super Ljava/lang/Object;
.source "PlaybackFollowDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Lane"
.end annotation


# instance fields
.field final at:[J

.field final attempts:[J

.field final id:J

.field final last:[Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

.field final suppressed:[J


# direct methods
.method constructor <init>(J)V
    .registers 5

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/16 v0, 0xa

    new-array v1, v0, [Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->last:[Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Sample;

    .line 17
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->attempts:[J

    new-array v1, v0, [J

    iput-object v1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->suppressed:[J

    new-array v0, v0, [J

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->at:[J

    .line 18
    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/PlaybackFollowDiagnostics$Lane;->id:J

    return-void
.end method
