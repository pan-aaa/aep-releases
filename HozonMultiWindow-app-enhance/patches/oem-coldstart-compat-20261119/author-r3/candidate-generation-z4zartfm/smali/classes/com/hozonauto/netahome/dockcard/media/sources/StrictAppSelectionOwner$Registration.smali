.class final Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;
.super Ljava/lang/Object;
.source "StrictAppSelectionOwner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Registration"
.end annotation


# instance fields
.field active:Z

.field final listener:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;


# direct methods
.method constructor <init>(Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;)V
    .registers 3

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->active:Z

    .line 61
    iput-object p1, p0, Lcom/hozonauto/netahome/dockcard/media/sources/StrictAppSelectionOwner$Registration;->listener:Lcom/hozonauto/netahome/dockcard/media/QqSelectionGuard$InvalidationListener;

    return-void
.end method
