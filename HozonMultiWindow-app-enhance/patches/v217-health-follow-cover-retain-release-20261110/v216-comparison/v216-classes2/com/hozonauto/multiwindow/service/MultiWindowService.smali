.class public Lcom/hozonauto/multiwindow/service/MultiWindowService;
.super Landroid/app/Service;
.source "MultiWindowService.java"


# instance fields
.field private iBinder:Landroid/os/IBinder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 31
    new-instance v0, Lcom/hozonauto/multiwindow/service/MultiWindowService$1;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/service/MultiWindowService$1;-><init>(Lcom/hozonauto/multiwindow/service/MultiWindowService;)V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService;->iBinder:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 28
    iget-object p1, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService;->iBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .registers 4

    const-string v0, "MultiWindowService"

    const-string v1, "MultiWindowService onUnbind:"

    .line 68
    invoke-static {v0, v1}, Lcom/hozonauto/commonbase/utils/LogUtils;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method
