.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->refresh(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;->val$activity:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;->val$activity:Landroid/content/Context;

    if-eqz v0, :cond_18

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1300()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_18

    .line 108
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;->val$activity:Landroid/content/Context;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1302(Landroid/content/Context;)Landroid/content/Context;

    .line 109
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$5;->val$activity:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1402(Landroid/content/Context;)Landroid/content/Context;

    .line 111
    :cond_18
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$100()V

    .line 112
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    if-eqz v0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1500()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$300()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1600(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 113
    :cond_36
    return-void
.end method
