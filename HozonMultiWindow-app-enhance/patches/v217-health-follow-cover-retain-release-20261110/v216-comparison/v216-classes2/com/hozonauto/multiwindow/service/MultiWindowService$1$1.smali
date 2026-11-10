.class Lcom/hozonauto/multiwindow/service/MultiWindowService$1$1;
.super Ljava/lang/Object;
.source "MultiWindowService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/multiwindow/service/MultiWindowService$1;->sendMsgToUnity(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$info:Ljava/lang/String;

.field final synthetic val$source:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/hozonauto/multiwindow/service/MultiWindowService$1;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 36
    iput-object p2, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService$1$1;->val$source:Ljava/lang/String;

    iput-object p3, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService$1$1;->val$info:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 39
    invoke-static {}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->getInstance()Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;

    move-result-object v0

    iget-object v1, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService$1$1;->val$source:Ljava/lang/String;

    iget-object v2, p0, Lcom/hozonauto/multiwindow/service/MultiWindowService$1$1;->val$info:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/bridge/bean/manager/MultiWindowDataManager;->sendData2Unity(Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method
