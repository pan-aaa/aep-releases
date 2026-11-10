.class Lics/com/runtime/ComProxyInstance$5;
.super Ljava/lang/Object;
.source "ComProxyInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/ComProxyInstance;->onFieldNotify(I[BLics/com/runtime/ComTransportSession;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/ComProxyInstance;

.field final synthetic val$index:I

.field final synthetic val$payload:[B


# direct methods
.method constructor <init>(Lics/com/runtime/ComProxyInstance;I[B)V
    .registers 4

    .line 648
    iput-object p1, p0, Lics/com/runtime/ComProxyInstance$5;->this$0:Lics/com/runtime/ComProxyInstance;

    iput p2, p0, Lics/com/runtime/ComProxyInstance$5;->val$index:I

    iput-object p3, p0, Lics/com/runtime/ComProxyInstance$5;->val$payload:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v0, "onFieldNotify"

    .line 651
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 652
    iget-object v1, p0, Lics/com/runtime/ComProxyInstance$5;->this$0:Lics/com/runtime/ComProxyInstance;

    iget-object v1, v1, Lics/com/runtime/ComProxyInstance;->field_notify_runner_count:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->decrementAndGet()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->setCounter(Ljava/lang/String;J)V

    .line 653
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$5;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$600(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyNotifyCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComProxyInstance$5;->val$index:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_2b

    .line 654
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$5;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$600(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxyNotifyCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComProxyInstance$5;->val$index:I

    aget-object v0, v0, v1

    iget-object v1, p0, Lics/com/runtime/ComProxyInstance$5;->val$payload:[B

    invoke-interface {v0, v1}, Lics/com/runtime/ComProxyNotifyCallback;->onCall([B)V

    .line 656
    :cond_2b
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void
.end method
