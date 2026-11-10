.class Lcom/hozonauto/adas/IntelligenceDrivingManager$1;
.super Ljava/lang/Object;
.source "IntelligenceDrivingManager.java"

# interfaces
.implements Lcom/hozonauto/adas/AdasToSysUIDispatcher$ISystemUIConnectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/adas/IntelligenceDrivingManager;->initSplit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;


# direct methods
.method constructor <init>(Lcom/hozonauto/adas/IntelligenceDrivingManager;)V
    .registers 2

    .line 138
    iput-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnectCallback(Z)V
    .registers 3

    if-eqz p1, :cond_8

    .line 142
    iget-object p1, p0, Lcom/hozonauto/adas/IntelligenceDrivingManager$1;->this$0:Lcom/hozonauto/adas/IntelligenceDrivingManager;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/hozonauto/adas/IntelligenceDrivingManager;->mapFullScreenOperation(Z)V

    :cond_8
    return-void
.end method
