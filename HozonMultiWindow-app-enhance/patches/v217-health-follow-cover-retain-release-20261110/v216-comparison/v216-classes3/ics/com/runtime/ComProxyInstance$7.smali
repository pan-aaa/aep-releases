.class Lics/com/runtime/ComProxyInstance$7;
.super Ljava/lang/Object;
.source "ComProxyInstance.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lics/com/runtime/ComProxyInstance;->onFieldSubscribedStateChanged(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lics/com/runtime/ComProxyInstance;

.field final synthetic val$index:I

.field final synthetic val$state:I


# direct methods
.method constructor <init>(Lics/com/runtime/ComProxyInstance;II)V
    .registers 4

    .line 679
    iput-object p1, p0, Lics/com/runtime/ComProxyInstance$7;->this$0:Lics/com/runtime/ComProxyInstance;

    iput p2, p0, Lics/com/runtime/ComProxyInstance$7;->val$index:I

    iput p3, p0, Lics/com/runtime/ComProxyInstance$7;->val$state:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 682
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$7;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$800(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComProxyInstance$7;->val$index:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_1b

    .line 683
    iget-object v0, p0, Lics/com/runtime/ComProxyInstance$7;->this$0:Lics/com/runtime/ComProxyInstance;

    invoke-static {v0}, Lics/com/runtime/ComProxyInstance;->access$800(Lics/com/runtime/ComProxyInstance;)[Lics/com/runtime/ComProxySubscribedStateChangedCallback;

    move-result-object v0

    iget v1, p0, Lics/com/runtime/ComProxyInstance$7;->val$index:I

    aget-object v0, v0, v1

    iget v1, p0, Lics/com/runtime/ComProxyInstance$7;->val$state:I

    invoke-interface {v0, v1}, Lics/com/runtime/ComProxySubscribedStateChangedCallback;->onStateChanged(I)V

    :cond_1b
    return-void
.end method
