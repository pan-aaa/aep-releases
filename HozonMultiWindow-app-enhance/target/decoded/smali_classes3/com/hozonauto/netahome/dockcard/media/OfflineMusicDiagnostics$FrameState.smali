.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameState"
.end annotation


# instance fields
.field final values:[J


# direct methods
.method constructor <init>([J)V
    .registers 2

    .line 259
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [J->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;->values:[J

    return-void
.end method


# virtual methods
.method fields()Ljava/lang/String;
    .registers 2

    .line 260
    iget-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$FrameState;->values:[J

    invoke-static {v0}, Lcom/hozonauto/netahome/dockcard/media/LyricFrame;->fields([J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
