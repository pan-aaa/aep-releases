.class final Lara/com/hwservice/HwServiceBase$HwServiceHandler;
.super Landroid/os/Handler;
.source "HwServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lara/com/hwservice/HwServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HwServiceHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lara/com/hwservice/HwServiceBase;


# direct methods
.method public constructor <init>(Lara/com/hwservice/HwServiceBase;Landroid/os/Looper;)V
    .locals 1

    .line 223
    iput-object p1, p0, Lara/com/hwservice/HwServiceBase$HwServiceHandler;->this$0:Lara/com/hwservice/HwServiceBase;

    const/4 p1, 0x0

    const/4 v0, 0x1

    .line 224
    invoke-direct {p0, p2, p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;Z)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 229
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 232
    :cond_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lara/com/hwservice/HwServiceBase$HwBinderService;

    .line 233
    iget-object v0, p0, Lara/com/hwservice/HwServiceBase$HwServiceHandler;->this$0:Lara/com/hwservice/HwServiceBase;

    invoke-static {v0, p1}, Lara/com/hwservice/HwServiceBase;->access$000(Lara/com/hwservice/HwServiceBase;Lara/com/hwservice/HwServiceBase$HwBinderService;)V

    :goto_0
    return-void
.end method
