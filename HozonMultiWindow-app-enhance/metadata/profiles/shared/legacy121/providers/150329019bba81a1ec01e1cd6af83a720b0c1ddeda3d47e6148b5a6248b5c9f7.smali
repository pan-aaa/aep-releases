.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field remaining:I

.field final synthetic this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;)V
    .registers 2

    .line 170
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    const/4 p1, 0x2

    iput p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->remaining:I

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 173
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, v1, :cond_3c

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_19

    goto :goto_3c

    .line 174
    :cond_19
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 175
    iget v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->remaining:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->remaining:I

    if-lez v0, :cond_3b

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1$1;->this$1:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link$1;->this$0:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, v1, :cond_3b

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1600()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2ee

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 176
    :cond_3b
    return-void

    .line 173
    :cond_3c
    :goto_3c
    return-void
.end method
