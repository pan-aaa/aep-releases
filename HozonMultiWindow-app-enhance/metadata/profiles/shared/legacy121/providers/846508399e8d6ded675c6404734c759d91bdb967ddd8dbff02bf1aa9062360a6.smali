.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ObserverLease"
.end annotation


# instance fields
.field final card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

.field final epoch:J


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;)V
    .registers 4

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->card:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;

    iget-wide v0, p1, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$CardLease;->observerEpoch:J

    iput-wide v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$ObserverLease;->epoch:J

    return-void
.end method
