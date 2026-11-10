.class Lcom/hozonauto/commonbase/event/SingleLiveEvent$1;
.super Ljava/lang/Object;
.source "SingleLiveEvent.java"

# interfaces
.implements Landroidx/lifecycle/Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/hozonauto/commonbase/event/SingleLiveEvent;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/Observer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

.field final synthetic val$observer:Landroidx/lifecycle/Observer;


# direct methods
.method constructor <init>(Lcom/hozonauto/commonbase/event/SingleLiveEvent;Landroidx/lifecycle/Observer;)V
    .registers 3

    .line 55
    iput-object p1, p0, Lcom/hozonauto/commonbase/event/SingleLiveEvent$1;->this$0:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    iput-object p2, p0, Lcom/hozonauto/commonbase/event/SingleLiveEvent$1;->val$observer:Landroidx/lifecycle/Observer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged(Ljava/lang/Object;)V
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/hozonauto/commonbase/event/SingleLiveEvent$1;->this$0:Lcom/hozonauto/commonbase/event/SingleLiveEvent;

    invoke-static {v0}, Lcom/hozonauto/commonbase/event/SingleLiveEvent;->access$000(Lcom/hozonauto/commonbase/event/SingleLiveEvent;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/hozonauto/commonbase/event/SingleLiveEvent$1;->val$observer:Landroidx/lifecycle/Observer;

    if-eqz v0, :cond_15

    .line 59
    invoke-interface {v0, p1}, Landroidx/lifecycle/Observer;->onChanged(Ljava/lang/Object;)V

    :cond_15
    return-void
.end method
