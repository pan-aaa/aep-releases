.class Lcom/hozonauto/sr/unity/data/EnvironmentData$2;
.super Ljava/lang/Object;
.source "EnvironmentData.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLog(ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

.field final synthetic val$envLogFilter:Z

.field final synthetic val$envLogType:Z


# direct methods
.method constructor <init>(Lcom/hozonauto/sr/unity/data/EnvironmentData;ZZ)V
    .registers 4

    .line 315
    iput-object p1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iput-boolean p2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogType:Z

    iput-boolean p3, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogFilter:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 318
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iget-boolean v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogType:Z

    iget-boolean v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogFilter:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printLanes(ZZ)V

    .line 319
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iget-boolean v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogType:Z

    iget-boolean v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogFilter:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printDynamicObjs(ZZ)V

    .line 320
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iget-boolean v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogType:Z

    iget-boolean v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogFilter:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printStaticObjs(ZZ)V

    .line 321
    iget-object v0, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->this$0:Lcom/hozonauto/sr/unity/data/EnvironmentData;

    iget-boolean v1, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogType:Z

    iget-boolean v2, p0, Lcom/hozonauto/sr/unity/data/EnvironmentData$2;->val$envLogFilter:Z

    invoke-virtual {v0, v1, v2}, Lcom/hozonauto/sr/unity/data/EnvironmentData;->printSRLineObjs(ZZ)V

    return-void
.end method
