.class Lcom/hozonauto/libs/carmanager/CarServiceHelper$2;
.super Ljava/lang/Object;
.source "CarServiceHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/libs/carmanager/CarServiceHelper;->checkCarPropertyManager()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;


# direct methods
.method constructor <init>(Lcom/hozonauto/libs/carmanager/CarServiceHelper;)V
    .registers 2

    .line 190
    iput-object p1, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$2;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/hozonauto/libs/carmanager/CarServiceHelper$2;->this$0:Lcom/hozonauto/libs/carmanager/CarServiceHelper;

    invoke-virtual {v0}, Lcom/hozonauto/libs/carmanager/CarServiceHelper;->checkCarPropertyManager()V

    return-void
.end method
