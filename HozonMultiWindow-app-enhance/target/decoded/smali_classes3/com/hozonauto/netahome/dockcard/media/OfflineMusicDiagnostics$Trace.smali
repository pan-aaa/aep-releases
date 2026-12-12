.class public final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Trace"
.end annotation


# instance fields
.field final card:J

.field final connection:J

.field final desktop:J

.field final flow:J

.field volatile lyricAttempt:I

.field volatile lyricProvider:I

.field final observation:J

.field final observedTrack:J

.field final origin:I

.field final request:J

.field final selection:J

.field final slot:I


# direct methods
.method private constructor <init>(IJJJJ)V
    .registers 29

    .line 191
    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide/16 v14, 0x0

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    invoke-direct/range {v0 .. v18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJI)V

    .line 192
    return-void
.end method

.method private constructor <init>(IJJJJJJJJI)V
    .registers 19

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    .line 196
    iput-wide p10, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->desktop:J

    iput-wide p12, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->card:J

    iput-wide p14, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observation:J

    move-wide/from16 p1, p16

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->observedTrack:J

    move/from16 p1, p18

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->origin:I

    .line 197
    return-void
.end method

.method synthetic constructor <init>(IJJJJJJJJILcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    .registers 20

    .line 184
    invoke-direct/range {p0 .. p18}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJJJJJI)V

    return-void
.end method

.method synthetic constructor <init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    .registers 11

    .line 184
    invoke-direct/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJ)V

    return-void
.end method
