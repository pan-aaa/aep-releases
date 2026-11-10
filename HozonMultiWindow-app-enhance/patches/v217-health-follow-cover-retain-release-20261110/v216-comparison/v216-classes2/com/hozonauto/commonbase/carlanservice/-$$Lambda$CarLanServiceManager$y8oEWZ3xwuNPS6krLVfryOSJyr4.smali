.class public final synthetic Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

.field private final synthetic f$1:Lhozonauto/carlan/CommonMessage;


# direct methods
.method public synthetic constructor <init>(Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;Lhozonauto/carlan/CommonMessage;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;->f$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iput-object p2, p0, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;->f$1:Lhozonauto/carlan/CommonMessage;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;->f$0:Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;

    iget-object v1, p0, Lcom/hozonauto/commonbase/carlanservice/-$$Lambda$CarLanServiceManager$y8oEWZ3xwuNPS6krLVfryOSJyr4;->f$1:Lhozonauto/carlan/CommonMessage;

    invoke-virtual {v0, v1}, Lcom/hozonauto/commonbase/carlanservice/CarLanServiceManager;->lambda$sendMessage$0$CarLanServiceManager(Lhozonauto/carlan/CommonMessage;)V

    return-void
.end method
