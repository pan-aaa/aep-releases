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

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->context:Landroid/content/Context;

    return-void
.end method

.method private lost()V
    .registers 2

    .line 210
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$2;

    invoke-direct {v0, p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$2;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 209
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    return-void
.end method

.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 2

    .line 207
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 2

    .line 208
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 4

    .line 178
    new-instance v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;-><init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Landroid/os/IBinder;Landroid/content/ComponentName;)V

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100(Ljava/lang/Runnable;)V

    .line 205
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 2

    .line 206
    invoke-direct {p0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->lost()V

    return-void
.end method
