.class final Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;
.super Ljava/lang/Object;
.source "SteeringProbe.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Landroid/car/hardware/property/CarPropertyManager$CarPropertyEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/collection/SteeringProbe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Attempt"
.end annotation


# instance fields
.field binder:Landroid/os/IBinder;

.field car:Landroid/car/Car;

.field configured:Z

.field final gen:J

.field final life:Ljava/lang/Runnable;

.field lifeQueued:Z

.field manager:Landroid/car/hardware/property/CarPropertyManager;

.field final number:J

.field readyReceived:Z

.field final registered:[Z

.field retired:Z

.field final revision:J

.field final timeout:Ljava/lang/Runnable;

.field final touched:[Z


# direct methods
.method constructor <init>(JJJ)V
    .registers 9

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const/4 v0, 0x3

    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->touched:[Z

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->registered:[Z

    .line 58
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$1;-><init>(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->life:Ljava/lang/Runnable;

    .line 59
    new-instance v0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt$2;-><init>(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->timeout:Ljava/lang/Runnable;

    .line 60
    iput-wide p1, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->revision:J

    iput-wide p3, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->gen:J

    iput-wide p5, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->number:J

    return-void
.end method


# virtual methods
.method public onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .registers 2

    .line 73
    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$600(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method public onErrorEvent(II)V
    .registers 4

    .line 74
    const/4 v0, -0x1

    invoke-static {p0, p1, p2, v0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$700(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;III)V

    return-void
.end method

.method public onErrorEvent(III)V
    .registers 4

    .line 75
    invoke-static {p0, p1, p2, p3}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$700(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;III)V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 7

    .line 62
    if-nez p2, :cond_8

    const-string p1, "service_binder_changed_or_null"

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$100(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void

    .line 63
    :cond_8
    nop

    .line 64
    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$200()Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 65
    :try_start_e
    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$300(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$408()J

    monitor-exit p1

    return-void

    .line 66
    :cond_19
    iget-boolean v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->readyReceived:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->binder:Landroid/os/IBinder;

    if-eq v0, p2, :cond_24

    goto :goto_25

    :cond_24
    move v2, v1

    :goto_25
    move v3, v2

    move v2, v1

    move v1, v3

    goto :goto_35

    .line 67
    :cond_29
    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->readyReceived:Z

    iput-object p2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->binder:Landroid/os/IBinder;

    iget-boolean p2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->lifeQueued:Z

    if-nez p2, :cond_34

    iput-boolean v2, p0, Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;->lifeQueued:Z

    goto :goto_35

    :cond_34
    move v2, v1

    .line 68
    :goto_35
    monitor-exit p1
    :try_end_36
    .catchall {:try_start_e .. :try_end_36} :catchall_44

    .line 69
    if-eqz v1, :cond_3e

    const-string p1, "service_binder_changed_or_null"

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$100(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void

    .line 70
    :cond_3e
    if-eqz v2, :cond_43

    invoke-static {p0}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$500(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;)V

    .line 71
    :cond_43
    return-void

    .line 68
    :catchall_44
    move-exception p2

    :try_start_45
    monitor-exit p1
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw p2
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    .line 72
    const-string p1, "service_disconnected"

    invoke-static {p0, p1}, Lcom/hozonauto/multiwindow/collection/SteeringProbe;->access$100(Lcom/hozonauto/multiwindow/collection/SteeringProbe$Attempt;Ljava/lang/String;)V

    return-void
.end method
