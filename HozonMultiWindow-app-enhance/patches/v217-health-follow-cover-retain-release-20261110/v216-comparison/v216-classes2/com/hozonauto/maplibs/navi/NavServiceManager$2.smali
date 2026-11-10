.class Lcom/hozonauto/maplibs/navi/NavServiceManager$2;
.super Ljava/lang/Object;
.source "NavServiceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/hozonauto/maplibs/navi/NavServiceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/maplibs/navi/NavServiceManager;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "retry connect "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v1

    invoke-virtual {v1}, Lcom/hozonauto/maplibs/navi/Navi;->isConnected()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NavServiceManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->isConnected()Z

    move-result v0

    if-nez v0, :cond_4f

    .line 100
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->resetState()V

    .line 101
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$400(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Lcom/hozonauto/maplibs/navi/Navi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hozonauto/maplibs/navi/Navi;->connect()V

    .line 102
    iget-object v0, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v0}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$300(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/maplibs/navi/NavServiceManager$2;->this$0:Lcom/hozonauto/maplibs/navi/NavServiceManager;

    invoke-static {v1}, Lcom/hozonauto/maplibs/navi/NavServiceManager;->access$200(Lcom/hozonauto/maplibs/navi/NavServiceManager;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4f
    return-void
.end method
