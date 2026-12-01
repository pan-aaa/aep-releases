.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->sync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$next:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;->val$next:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 110
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;->val$next:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;->val$next:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$6;->val$next:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1400(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;)V

    .line 111
    :cond_13
    return-void
.end method
