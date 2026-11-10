.class public Lcom/hozonauto/multiwindow/ListenDiedService;
.super Landroid/app/Service;
.source "ListenDiedService.java"


# instance fields
.field binder:Landroid/os/Binder;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 14
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/hozonauto/multiwindow/ListenDiedService;->binder:Landroid/os/Binder;

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 33
    iget-object p1, p0, Lcom/hozonauto/multiwindow/ListenDiedService;->binder:Landroid/os/Binder;

    return-object p1
.end method

.method public onCreate()V
    .registers 5

    .line 19
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 20
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.hozonauto.multiwindow"

    const-string v3, "com.hozonauto.multiwindow.MainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 21
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 23
    :try_start_16
    invoke-virtual {p0, v0}, Landroid/app/Service;->startActivity(Landroid/content/Intent;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_19} :catch_1a

    goto :goto_25

    :catch_1a
    move-exception v0

    const-string v1, "zzy"

    const-string v2, "startActivity split ac failed"

    .line 25
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_25
    return-void
.end method
