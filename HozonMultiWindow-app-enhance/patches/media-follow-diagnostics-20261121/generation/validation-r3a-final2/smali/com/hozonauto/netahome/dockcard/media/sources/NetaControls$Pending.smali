.class final Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;
.super Ljava/lang/Object;
.source "NetaControls.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pending"
.end annotation


# instance fields
.field final code:I

.field final command:Ljava/lang/String;

.field final deadline:J

.field final favorite:I

.field final generation:J

.field final id:Ljava/lang/String;

.field final mode:Ljava/lang/String;

.field final sequence:J

.field final track:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;JJILjava/lang/String;I)V
    .registers 11

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->command:Ljava/lang/String;

    iget-object p1, p3, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControlState;->track:Ljava/lang/String;

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->track:Ljava/lang/String;

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->generation:J

    iput-wide p6, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->sequence:J

    .line 47
    iput p8, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->code:I

    iput-object p9, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->mode:Ljava/lang/String;

    iput p10, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->favorite:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    const-wide/16 p3, 0xbb8

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/NetaControls$Pending;->deadline:J

    .line 48
    return-void
.end method
