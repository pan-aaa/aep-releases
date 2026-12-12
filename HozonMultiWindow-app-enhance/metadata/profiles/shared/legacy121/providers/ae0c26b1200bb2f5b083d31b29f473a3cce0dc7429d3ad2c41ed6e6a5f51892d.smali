.class final Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Link"
.end annotation


# instance fields
.field bound:Z

.field final context:Landroid/content/Context;

.field readyReplay:Ljava/lang/Runnable;

.field remote:Landroid/os/IBinder;

.field timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 290
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    return-void
.end method

.method private lost()V
    .registers 2

    .line 354
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$2;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2300(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 2

    .line 351
    :try_start_0
    const-string v0, "binder_died"

    invoke-static {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2400(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    .line 352
    :goto_7
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    .line 353
    return-void
.end method

.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 2

    .line 343
    :try_start_0
    const-string p1, "binding_died"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2400(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p1

    .line 344
    :goto_7
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    .line 345
    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 2

    .line 347
    :try_start_0
    const-string p1, "null_binding"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2400(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p1

    .line 348
    :goto_7
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    .line 349
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4

    .line 292
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Landroid/os/IBinder;Landroid/content/ComponentName;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2300(Ljava/lang/Runnable;)V

    .line 337
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    .line 339
    :try_start_0
    const-string p1, "service_disconnected"

    invoke-static {p1, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2400(Ljava/lang/String;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p1

    .line 340
    :goto_7
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    .line 341
    return-void
.end method
