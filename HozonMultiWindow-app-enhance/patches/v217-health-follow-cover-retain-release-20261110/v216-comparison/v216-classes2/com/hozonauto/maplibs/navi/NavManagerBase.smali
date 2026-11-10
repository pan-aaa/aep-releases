.class public abstract Lcom/hozonauto/maplibs/navi/NavManagerBase;
.super Ljava/lang/Object;
.source "NavManagerBase.java"


# instance fields
.field protected final mServiceName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/os/Handler;)V
    .registers 4

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/NavManagerBase;->mServiceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getServiceName()Ljava/lang/String;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavManagerBase;->mServiceName:Ljava/lang/String;

    return-object v0
.end method

.method public init(Landroid/os/IBinder;)V
    .registers 2

    .line 28
    invoke-virtual {p0, p1}, Lcom/hozonauto/maplibs/navi/NavManagerBase;->onInit(Landroid/os/IBinder;)V

    return-void
.end method

.method public onCarDisconnected()V
    .registers 1

    return-void
.end method

.method protected abstract onInit(Landroid/os/IBinder;)V
.end method
