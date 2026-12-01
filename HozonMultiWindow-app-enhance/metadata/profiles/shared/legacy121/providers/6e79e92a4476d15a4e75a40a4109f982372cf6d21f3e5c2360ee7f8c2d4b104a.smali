.class final Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;
.super Ljava/lang/Object;
.source "OemConnectionRecovery.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Connection"
.end annotation


# instance fields
.field final binder:Landroid/os/IBinder;

.field final common:Ljava/lang/Object;

.field fresh:Z

.field final generation:J

.field globalStarted:Z

.field final manager:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field volatile revoked:Z


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Landroid/os/IBinder;J)V
    .registers 7

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->fresh:Z

    .line 48
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->manager:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->common:Ljava/lang/Object;

    .line 49
    iput-object p3, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->binder:Landroid/os/IBinder;

    iput-wide p4, p0, Lcom/hozonauto/netahome/dockcard/media/sources/OemConnectionRecovery$Connection;->generation:J

    .line 50
    return-void
.end method
