.class public final Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;
.super Ljava/lang/Object;
.source "FaultCallEpoch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Lease"
.end annotation


# instance fields
.field final entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

.field final generation:J

.field left:Z

.field final owner:Ljava/lang/Thread;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;Ljava/lang/Thread;J)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->entry:Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Entry;

    iput-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->owner:Ljava/lang/Thread;

    iput-wide p3, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Lease;->generation:J

    return-void
.end method
