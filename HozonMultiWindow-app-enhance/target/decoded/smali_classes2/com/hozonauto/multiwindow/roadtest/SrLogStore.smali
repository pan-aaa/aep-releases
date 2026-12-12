.class public final Lcom/hozonauto/multiwindow/roadtest/SrLogStore;
.super Ljava/lang/Object;
.source "SrLogStore.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static append(Ljava/lang/String;)V
    .locals 1

    .line 8
    :try_start_0
    sget-boolean v0, Lcom/hozonauto/multiwindow/roadtest/RoadTestReceiver;->sSrFileLogOn:Z

    if-eqz v0, :cond_d

    if-nez p0, :cond_7

    goto :goto_d

    .line 9
    :cond_7
    const-string v0, "SR"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/RoadTestLog;->ssLog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_e

    goto :goto_f

    .line 8
    :cond_d
    :goto_d
    return-void

    .line 10
    :catchall_e
    move-exception p0

    :goto_f
    nop

    .line 11
    return-void
.end method
