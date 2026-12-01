.class final Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;
.super Ljava/lang/Object;
.source "SourceRuntime.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OemDisplayCommit"
.end annotation


# instance fields
.field final after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

.field final event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

.field final id:I


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;ILcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;)V
    .registers 5

    .line 555
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 556
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->event:Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayEvent;

    iput p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->id:I

    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->before:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    iput-object p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/SourceRuntime$OemDisplayCommit;->after:Lcom/hozonauto/netahome/dockcard/media/sources/SelectionGuard$Stamp;

    .line 557
    return-void
.end method
