.class final Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;
.super Ljava/lang/Object;
.source "OfflineMusicDiagnostics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PauseState"
.end annotation


# instance fields
.field final cause:I

.field final phase:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;->phase:I

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;->cause:I

    return-void
.end method


# virtual methods
.method fields()Ljava/lang/String;
    .registers 3

    .line 367
    iget v0, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;->phase:I

    iget v1, p0, Lcom/hozonauto/netahome/dockcard/media/OfflineMusicDiagnostics$PauseState;->cause:I

    invoke-static {v0, v1}, Lcom/hozonauto/netahome/dockcard/media/PauseBoundaryDiagnostics;->fields(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
