.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OemQueued"
.end annotation


# instance fields
.field final delivery:Ljava/lang/Runnable;

.field final event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;Ljava/lang/Runnable;)V
    .registers 3

    .line 469
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemQueued;->delivery:Ljava/lang/Runnable;

    return-void
.end method
