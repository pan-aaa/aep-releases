.class final Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;
.super Ljava/lang/Object;
.source "FaultCallEpoch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Active"
.end annotation


# instance fields
.field depth:I

.field final generation:J


# direct methods
.method constructor <init>(J)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->depth:I

    iput-wide p1, p0, Lcom/hozonauto/multiwindow/roadtest/fault/FaultCallEpoch$Active;->generation:J

    return-void
.end method
