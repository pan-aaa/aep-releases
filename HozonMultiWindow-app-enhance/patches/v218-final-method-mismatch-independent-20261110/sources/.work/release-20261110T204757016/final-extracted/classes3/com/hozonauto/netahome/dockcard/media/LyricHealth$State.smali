.class final Lcom/hozonauto/netahome/dockcard/media/LyricHealth$State;
.super Ljava/lang/Object;
.source "LyricHealth.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/LyricHealth;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field cacheEntries:I

.field cacheState:I

.field capabilityState:I

.field connectionState:I

.field document:I

.field drawCount:J

.field factsGeneration:J

.field lastDraw:J

.field lastSubmitted:J

.field metadata:I

.field playback:I

.field playbackGate:I

.field requestState:I

.field route:I

.field rows:I

.field sampleAge:I

.field statusGeneration:J

.field submittedCount:J

.field trace:Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
