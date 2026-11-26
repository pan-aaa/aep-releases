.class final Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;
.super Ljava/lang/Object;
.source "SteeringProbe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Event"
.end annotation


# instance fields
.field final area:I

.field final connection:J

.field final elapsed:J

.field final id:I

.field final raw:Ljava/lang/Object;

.field final seq:J

.field final source:J

.field final status:I

.field final type:Ljava/lang/String;

.field final wall:J


# direct methods
.method constructor <init>(Landroid/car/hardware/CarPropertyValue;JJ)V
    .registers 8

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->id:I

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->area:I

    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result v0

    iput v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->status:I

    .line 85
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1e

    const-string v1, "null"

    goto :goto_2a

    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$800(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2a
    iput-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->type:Ljava/lang/String;

    .line 86
    instance-of v1, v0, Ljava/lang/Integer;

    if-nez v1, :cond_36

    instance-of v1, v0, Ljava/lang/Float;

    if-eqz v1, :cond_35

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :cond_36
    :goto_36
    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->raw:Ljava/lang/Object;

    .line 87
    invoke-virtual {p1}, Landroid/car/hardware/CarPropertyValue;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->source:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->elapsed:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->wall:J

    iput-wide p2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->seq:J

    iput-wide p4, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Event;->connection:J

    .line 88
    return-void
.end method
