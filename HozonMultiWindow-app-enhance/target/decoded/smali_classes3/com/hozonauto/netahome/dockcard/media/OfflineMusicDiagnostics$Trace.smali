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
.field final connection:J

.field final flow:J

.field final request:J

.field final selection:J

.field final slot:I


# direct methods
.method private constructor <init>(IJJJJ)V
    .registers 10

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->slot:I

    iput-wide p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->selection:J

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->connection:J

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->flow:J

    iput-wide p8, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;->request:J

    .line 76
    return-void
.end method

.method synthetic constructor <init>(IJJJJLcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$1;)V
    .registers 11

    .line 71
    invoke-direct/range {p0 .. p9}, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$Trace;-><init>(IJJJJ)V

    return-void
.end method
