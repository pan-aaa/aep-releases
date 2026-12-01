.class Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;
.super Ljava/lang/Object;
.source "LegacySrUiConnection.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->capture(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 278
    iget-object v0, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-static {v0}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2100(Ljava/lang/String;)I

    move-result v0

    .line 279
    if-ltz v0, :cond_7f

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$500()[Z

    move-result-object v1

    aget-boolean v1, v1, v0

    if-nez v1, :cond_13

    goto :goto_7f

    .line 280
    :cond_13
    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    iget v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_32

    if-nez v0, :cond_25

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v1

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-nez v1, :cond_32

    :cond_25
    const/4 v1, 0x3

    if-ne v0, v1, :cond_31

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$800()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-nez v0, :cond_32

    :cond_31
    return-void

    .line 281
    :cond_32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    iget-object v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    iget v1, v1, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;->op:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 282
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$400()Ljava/util/LinkedHashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1200()Z

    move-result v0

    if-eqz v0, :cond_7e

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    if-eqz v0, :cond_7e

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v0, v0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;->remote:Landroid/os/IBinder;

    if-eqz v0, :cond_7e

    invoke-static {}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$1100()Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$10;->val$request:Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;

    invoke-static {v0, v1}, Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection;->access$2300(Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Link;Lcom/hozonauto/multiwindow/roadtest/LegacySrUiConnection$Request;)Z

    .line 285
    :cond_7e
    return-void

    .line 279
    :cond_7f
    :goto_7f
    return-void
.end method
