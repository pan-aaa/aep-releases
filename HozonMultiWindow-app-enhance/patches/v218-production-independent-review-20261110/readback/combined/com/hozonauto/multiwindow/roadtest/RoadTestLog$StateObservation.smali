.class final Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;
.super Ljava/lang/Object;
.source "RoadTestLog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StateObservation"
.end annotation


# instance fields
.field loggedAtNs:J

.field observedAtMs:J

.field source:Ljava/lang/String;

.field value:Ljava/lang/Integer;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    const-string v0, "unknown"

    iput-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$1;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;-><init>()V

    return-void
.end method


# virtual methods
.method snapshot(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 7

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    const-string v3, "unknown"

    if-nez v2, :cond_1d

    move-object v2, v3

    goto :goto_1f

    :cond_1d
    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    :goto_1f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_source="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 59
    if-eqz p2, :cond_60

    .line 60
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "_observed_at_ms="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->value:Ljava/lang/Integer;

    if-nez p2, :cond_51

    goto :goto_57

    :cond_51
    iget-wide v1, p0, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog$StateObservation;->observedAtMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    :goto_57
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_62

    :cond_60
    const-string p1, ""

    :goto_62
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 57
    return-object p1
.end method
